import { readFile } from "node:fs/promises";
import { join, dirname } from "node:path";
import { fileURLToPath } from "node:url";

const __dirname = dirname(fileURLToPath(import.meta.url));
const promptsDir = join(__dirname, "..", "..", "prompts");

const cache = new Map<string, string>();

export async function loadPrompt(
  framework: "freud" | "jung" | "gestalt"
): Promise<string> {
  const cached = cache.get(framework);
  if (cached) return cached;

  const content = await readFile(
    join(promptsDir, `${framework}.md`),
    "utf-8"
  );
  cache.set(framework, content);
  return content;
}
