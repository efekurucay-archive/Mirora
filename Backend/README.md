# Mirora Backend

Dream interpretation API for the Mirora iOS app. Fastify + TypeScript, deployed behind Caddy with automatic HTTPS on Hetzner.

## Architecture

```
iPhone App
    |
    v
Caddy (auto TLS, gzip, security headers)
    |  :443 / :80
    v
Fastify (Node 22)     -->  OpenRouter API
    |  :3000                 (Claude Sonnet / Opus)
    v
Redis 7 (rate limit storage)
```

All three services run as Docker containers on a single Hetzner VPS via `docker compose`.

## Prerequisites

- Hetzner Cloud VPS (CX22+ recommended, Ubuntu 24.04)
- Docker Engine + docker-compose-plugin (`apt install docker-ce docker-compose-plugin`)
- Domain DNS: `api.mirora.app` A record pointing to server IP (Caddy needs this for auto-TLS)

## Quick Start

```bash
# 1. SSH into server
ssh root@YOUR_SERVER_IP

# 2. Clone
git clone https://github.com/YOUR_ORG/mirora-backend.git
cd mirora-backend

# 3. Environment
cp .env.example .env
nano .env  # gercek degerleri gir

# 4. Launch
docker compose up -d --build

# 5. Verify
curl https://api.mirora.app/health
# {"status":"ok","ts":1716825600000}
```

## Environment Variables

| Variable | Aciklama | Example |
|---|---|---|
| `OPENROUTER_API_KEY` | OpenRouter API key for LLM calls | `sk-or-v1-xxxx` |
| `JWT_SECRET` | 64+ char random string for JWT verification | `openssl rand -hex 32` |
| `REDIS_URL` | Redis connection (container-internal) | `redis://redis:6379` |
| `DOMAIN` | Caddy'nin TLS alacagi domain | `api.mirora.app` |
| `PORT` | Fastify listen port (container-internal) | `3000` |
| `NODE_ENV` | `production` or `development` | `production` |

Generate a strong JWT secret:

```bash
echo "JWT_SECRET=$(openssl rand -hex 32)" >> .env
```

## API Endpoints

### `GET /health`

Health check. No auth required.

```bash
curl https://api.mirora.app/health
```

Response: `{"status":"ok","ts":1716825600000}`

### `POST /api/interpret`

Dream interpretation. Requires Bearer token.

```bash
curl -X POST https://api.mirora.app/api/interpret \
  -H "Authorization: Bearer <jwt>" \
  -H "Content-Type: application/json" \
  -d '{
    "dream_text": "I was flying over a city made of glass...",
    "framework": "jung",
    "tier": "free"
  }'
```

**Request body:**

| Field | Type | Required | Notes |
|---|---|---|---|
| `dream_text` | string | yes | 10-8000 chars |
| `framework` | string | yes | `freud`, `jung`, or `gestalt` |
| `tier` | string | no | `free` (default), `premium`, or `deep` |

**Model selection by tier:**

| Tier | Model | Aylik Limit |
|---|---|---|
| `free` | Claude Sonnet 4.6 | 5/mo |
| `premium` | Claude Sonnet 4.6 | 200/mo |
| `deep` | Claude Opus 4.7 | 10/mo |

**Response:**

```json
{
  "interpretation": "...",
  "symbols": [
    { "symbol": "glass city", "meaning": "fragility of constructed identity" }
  ],
  "pull_quote": "The sky above was not escape, but integration.",
  "model_used": "anthropic/claude-sonnet-4-6"
}
```

**Error codes:** `401` missing/invalid token, `400` validation error, `429` rate limit exceeded, `503` OpenRouter call failed.

## Rate Limits

Tracked per user per month in Redis. Key format: `usage:{tier}:{userId}:{YYYY-MM}`. TTL 35 days (auto-cleanup).

| Tier | Monthly Limit |
|---|---|
| `free` | 5 |
| `premium` | 200 |
| `deep` | 10 |

When limit is hit, response includes `resetAt` (next month UTC) and `upgrade: true` for free users.

## Deployment Workflow

Standard git-pull deploy:

```bash
ssh root@YOUR_SERVER_IP
cd mirora-backend

# Pull latest
git pull origin main

# Rebuild & restart (zero-downtime with depends_on)
docker compose up -d --build

# Verify
curl https://api.mirora.app/health
```

Rollback:

```bash
git checkout <previous-commit>
docker compose up -d --build
```

## Monitoring

```bash
# All container logs
docker compose logs -f

# Sadece app logs
docker compose logs -f app

# Health check (cron'a eklenebilir)
curl -sf https://api.mirora.app/health || echo "BACKEND DOWN"

# Redis durumu
docker compose exec redis redis-cli ping
# PONG

# Container status
docker compose ps
```

Recommended: add a cron health check that alerts on failure:

```bash
# /etc/cron.d/mirora-health
*/5 * * * * root curl -sf https://api.mirora.app/health > /dev/null || echo "Mirora backend down" | mail -s "ALERT" you@example.com
```

## Project Structure

```
Backend/
  src/
    server.ts          # Fastify entry point
    routes/
      interpret.ts     # POST /api/interpret
    lib/
      auth.ts          # JWT verification
      rateLimit.ts     # Redis-backed rate limiting
      openrouter.ts    # OpenRouter API client
      prompts.ts       # System prompt loader
    types.ts           # TypeScript interfaces
  prompts/             # Framework-specific system prompts
  Dockerfile           # Multi-stage Node 22 Alpine build
  docker-compose.yml   # app + redis + caddy
  Caddyfile            # Reverse proxy + auto TLS
```
