import type { OpenRouterResponse } from "../types.js";

interface CallParams {
  model: string;
  systemPrompt: string;
  userMessage: string;
  maxTokens?: number;
}

export async function callOpenRouter(
  params: CallParams
): Promise<{ text: string }> {
  const res = await fetch("https://openrouter.ai/api/v1/chat/completions", {
    method: "POST",
    headers: {
      Authorization: `Bearer ${process.env.OPENROUTER_API_KEY}`,
      "Content-Type": "application/json",
      "HTTP-Referer": "https://mirora.app",
      "X-Title": "Mirora",
    },
    body: JSON.stringify({
      model: params.model,
      max_tokens: params.maxTokens ?? 1500,
      messages: [
        { role: "system", content: params.systemPrompt },
        { role: "user", content: params.userMessage },
      ],
    }),
    signal: AbortSignal.timeout(30_000),
  });

  if (!res.ok) {
    const errorBody = await res.text();
    throw new Error(`OpenRouter ${res.status}: ${errorBody}`);
  }

  const data = (await res.json()) as OpenRouterResponse;
  const text = data.choices?.[0]?.message?.content;
  if (!text) throw new Error("OpenRouter empty response");

  return { text };
}
