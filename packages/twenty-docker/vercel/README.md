# Twenty on Vercel

`vercel.json` at the repo root runs the whole stack on Vercel:

- `web` service: the server + frontend image on the Container Runtime, serving every path.
- `worker` daemon: the same image running `yarn worker:prod`. It also runs DB migrations and registers cron jobs on start, so web cold starts skip them. It also pings `/healthz` every 20s (`keep-warm.js`) because Twenty boots slower than Vercel's startup timeout, so an idle web service would fail the first request. Daemons run only in production, so preview deployments have no worker.

`vercel-env.sh` maps Marketplace variables to Twenty's names at container start: Neon's `DATABASE_URL_UNPOOLED` to `PG_DATABASE_URL`, and Neon Object Storage's `AWS_*` variables to `STORAGE_S3_*`. Upstash already provides `REDIS_URL`.

Vercel's container runtime does not pass the integration's `AWS_ACCESS_KEY_ID` / `AWS_SECRET_ACCESS_KEY` through, so S3 calls fail with `CredentialsProviderError`. Copy the store's credentials, region and endpoint into `STORAGE_S3_*` project variables instead (Production only); the script leaves set values alone.

## Project environment variables set by hand

| Variable | Value |
| --- | --- |
| `PORT` | `3000` |
| `SERVER_URL` | `https://crm.permit.io` |
| `APP_SECRET` | `openssl rand -base64 32`; also encrypts stored secrets, so never rotate it casually |
| `STORAGE_S3_NAME` | the Neon Object Storage bucket name |
| `STORAGE_S3_ACCESS_KEY_ID`, `STORAGE_S3_SECRET_ACCESS_KEY`, `STORAGE_S3_REGION`, `STORAGE_S3_ENDPOINT` | copied from the Neon store's `AWS_*` secrets (sensitive) |
| `DISABLE_DB_MIGRATIONS`, `DISABLE_CRON_JOBS_REGISTRATION` | `true` (the worker overrides both) |

After merging upstream, run `sync-dockerfile.sh` to regenerate `Dockerfile` (web) and `Dockerfile.worker` (server only, no frontend build).
