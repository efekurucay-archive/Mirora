import Redis from "ioredis";

const redis = new Redis.default(process.env.REDIS_URL ?? "redis://localhost:6379", {
  maxRetriesPerRequest: 3,
  lazyConnect: true,
});

redis.connect().catch((err: Error) => {
  console.error("Redis connection failed:", err.message);
});

const LIMITS: Record<string, number> = {
  free: 5,
  premium: 200,
  deep: 10,
};

function monthKey(userId: string, tier: string): string {
  const now = new Date();
  const month = `${now.getUTCFullYear()}-${String(now.getUTCMonth() + 1).padStart(2, "0")}`;
  return `usage:${tier}:${userId}:${month}`;
}

export async function checkRateLimit(
  userId: string,
  tier: string
): Promise<{ allowed: boolean; resetAt: string }> {
  const key = monthKey(userId, tier);
  const current = parseInt((await redis.get(key)) ?? "0");
  const limit = LIMITS[tier] ?? 5;

  const now = new Date();
  const nextMonth = new Date(
    now.getUTCFullYear(),
    now.getUTCMonth() + 1,
    1
  );

  return {
    allowed: current < limit,
    resetAt: nextMonth.toISOString(),
  };
}

export async function incrementUsage(
  userId: string,
  tier: string
): Promise<void> {
  const key = monthKey(userId, tier);
  await redis.incr(key);
  await redis.expire(key, 35 * 24 * 60 * 60);
}
