import type { FastifyPluginAsync } from "fastify";
import { verifyJWT } from "../lib/auth.js";
import { checkRateLimit, incrementUsage } from "../lib/rateLimit.js";
import { callOpenRouter } from "../lib/openrouter.js";
import { loadPrompt } from "../lib/prompts.js";
import type { InterpretBody } from "../types.js";

const VALID_FRAMEWORKS = new Set(["freud", "jung", "gestalt"]);

function selectModel(tier: string): string {
  switch (tier) {
    case "deep":
      return "anthropic/claude-opus-4-7";
    case "premium":
      return "anthropic/claude-sonnet-4-6";
    default:
      return "anthropic/claude-sonnet-4-6";
  }
}

function extractSymbols(
  text: string
): Array<{ symbol: string; meaning: string }> {
  const regex = /\*\*\[\[(.+?):(.+?)\]\]\*\*/g;
  const out: Array<{ symbol: string; meaning: string }> = [];
  let m: RegExpExecArray | null;
  while ((m = regex.exec(text)) !== null) {
    out.push({ symbol: m[1].trim(), meaning: m[2].trim() });
  }
  return out;
}

function extractPullQuote(text: string): string | null {
  const m = text.match(/QUOTE:\s*(.+?)\s*$/m);
  return m ? m[1].trim() : null;
}

const route: FastifyPluginAsync = async (app) => {
  app.post<{ Body: InterpretBody }>("/interpret", async (req, reply) => {
    const token = req.headers.authorization?.replace("Bearer ", "");
    if (!token) return reply.code(401).send({ error: "missing_token" });

    const user = await verifyJWT(token);
    if (!user) return reply.code(401).send({ error: "invalid_token" });

    const { dream_text, framework, tier = "free", symbol_context } = req.body;

    if (!dream_text || dream_text.length < 10) {
      return reply.code(400).send({ error: "dream_too_short" });
    }
    if (dream_text.length > 8000) {
      return reply.code(400).send({ error: "dream_too_long" });
    }
    if (!VALID_FRAMEWORKS.has(framework)) {
      return reply.code(400).send({ error: "invalid_framework" });
    }

    const limit = await checkRateLimit(user.sub, tier ?? "free");
    if (!limit.allowed) {
      return reply.code(429).send({
        error: "rate_limit",
        upgrade: tier === "free",
        resetAt: limit.resetAt,
      });
    }

    const model = selectModel(tier ?? "free");
    const basePrompt = await loadPrompt(framework);
    const systemPrompt = symbol_context
      ? `${basePrompt}\n\n${symbol_context}`
      : basePrompt;

    try {
      const result = await callOpenRouter({
        model,
        systemPrompt,
        userMessage: dream_text,
        maxTokens: 1500,
      });

      await incrementUsage(user.sub, tier ?? "free");

      return {
        interpretation: result.text,
        symbols: extractSymbols(result.text),
        pull_quote: extractPullQuote(result.text),
        model_used: model,
      };
    } catch (err) {
      app.log.error({ err, userId: user.sub }, "openrouter_call_failed");
      return reply.code(503).send({ error: "interpretation_failed" });
    }
  });
};

export default route;
