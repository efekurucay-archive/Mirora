export interface JWTPayload {
  sub: string;
  email?: string;
  tier: "free" | "premium";
  iat: number;
  exp: number;
}

export interface InterpretBody {
  dream_text: string;
  framework: "freud" | "jung" | "gestalt";
  locale: string;
  tier?: "free" | "premium" | "deep";
  symbol_context?: string;
}

export interface InterpretResponse {
  interpretation: string;
  symbols: Array<{ symbol: string; meaning: string }>;
  pull_quote: string | null;
  model_used: string;
}

export interface OpenRouterMessage {
  role: "system" | "user" | "assistant";
  content: string;
}

export interface OpenRouterRequest {
  model: string;
  max_tokens: number;
  messages: OpenRouterMessage[];
}

export interface OpenRouterChoice {
  message: { content: string };
}

export interface OpenRouterResponse {
  choices: OpenRouterChoice[];
}
