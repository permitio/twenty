# Twenty on Vercel

`vercel.json` at the repo root runs the whole stack on Vercel:

- `web` service: the server + frontend image on the Container Runtime, serving every path.
- `worker` daemon: the same image running `yarn worker:prod`. It also runs DB migrations and registers cron jobs on start, so the web containers can skip them on cold starts.

## Project environment variables

| Variable | Value |
| --- | --- |
| `PORT` | `3000` (the port Twenty listens on) |
| `SERVER_URL` | `https://crm.permit.io` |
| `PG_DATABASE_URL` | Postgres connection string (Neon from the Vercel Marketplace) |
| `REDIS_URL` | Redis connection string (`rediss://...`) |
| `APP_SECRET`, `ENCRYPTION_KEY` | `openssl rand -base64 32` each; losing `ENCRYPTION_KEY` loses stored secrets |
| `DISABLE_DB_MIGRATIONS`, `DISABLE_CRON_JOBS_REGISTRATION` | `true` (the worker overrides both) |
| `STORAGE_TYPE` + `STORAGE_S3_*` | S3-compatible bucket for attachments; container disks are ephemeral |

Daemons run only in production, so preview deployments have no worker.

After merging upstream, run `sync-dockerfile.sh` to refresh `Dockerfile`.
