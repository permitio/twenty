# Twenty on Vercel

`vercel.json` at the repo root runs the whole stack on Vercel:

- `web` service: the server + frontend image on the Container Runtime, serving every path.
- `worker` daemon: the same image running `yarn worker:prod`. It also runs DB migrations and registers cron jobs on start, so web cold starts skip them. Daemons run only in production, so preview deployments have no worker.

`vercel-env.sh` maps Marketplace variables to Twenty's names at container start: Neon's `DATABASE_URL_UNPOOLED` to `PG_DATABASE_URL`, and Neon Object Storage's `AWS_*` variables to `STORAGE_S3_*`. Upstash already provides `REDIS_URL`.

## Project environment variables set by hand

| Variable | Value |
| --- | --- |
| `PORT` | `3000` |
| `SERVER_URL` | `https://crm.permit.io` |
| `APP_SECRET` | `openssl rand -base64 32`; also encrypts stored secrets, so never rotate it casually |
| `STORAGE_S3_NAME` | the Neon Object Storage bucket name |
| `DISABLE_DB_MIGRATIONS`, `DISABLE_CRON_JOBS_REGISTRATION` | `true` (the worker overrides both) |

After merging upstream, run `sync-dockerfile.sh` to regenerate `Dockerfile` (web) and `Dockerfile.worker` (server only, no frontend build).
