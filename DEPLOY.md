# VPS Deployment Guide

This repo deploys a Vite SPA to Nginx. Use the scripts below for repeatable updates.

## One-time setup on the VPS

1) Create `.env.local` (do not commit):

```
VITE_SUPABASE_URL=...
VITE_SUPABASE_ANON_KEY=...
VITE_TURN_URLS=turn:turn.nexuschat.live:3478?transport=udp,turn:turn.nexuschat.live:3478?transport=tcp
VITE_TURN_USERNAME=...
VITE_TURN_CREDENTIAL=...
VITE_FORCE_RELAY=false
```

2) Ensure the web root exists and Nginx serves it:

```
/var/www/nexuschat
```

## Deploy

```
cd /path/to/repo
chmod +x scripts/deploy.sh scripts/health-check.sh
./scripts/deploy.sh
```

## Health Check

```
./scripts/health-check.sh
```

## Overrides (optional)

```
ENV_FILE=/path/to/.env.local WEB_ROOT=/var/www/nexuschat ./scripts/deploy.sh
DOMAIN=https://nexuschat.live ./scripts/health-check.sh
```
