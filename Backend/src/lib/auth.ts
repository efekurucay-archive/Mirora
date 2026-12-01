import * as jose from "jose";
import type { JWTPayload } from "../types.js";

const secret = new TextEncoder().encode(process.env.JWT_SECRET ?? "");

export async function verifyJWT(
  token: string
): Promise<JWTPayload | null> {
  try {
    const { payload } = await jose.jwtVerify(token, secret, {
      algorithms: ["HS256"],
    });
    return payload as unknown as JWTPayload;
  } catch {
    return null;
  }
}

export async function signJWT(payload: Omit<JWTPayload, "iat" | "exp">): Promise<string> {
  return new jose.SignJWT(payload as unknown as jose.JWTPayload)
    .setProtectedHeader({ alg: "HS256" })
    .setIssuedAt()
    .setExpirationTime("30d")
    .sign(secret);
}
