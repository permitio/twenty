#!/bin/sh
# Maps the variable names Vercel Marketplace integrations inject (Neon Postgres,
# Neon Object Storage) to Twenty's, unless they are already set.
set -e

: "${PG_DATABASE_URL:=$DATABASE_URL_UNPOOLED}"

if [ -z "$STORAGE_TYPE" ] && [ -n "$AWS_ENDPOINT_URL_S3" ]; then
  STORAGE_TYPE=S_3
fi
: "${STORAGE_S3_ENDPOINT:=$AWS_ENDPOINT_URL_S3}"
: "${STORAGE_S3_REGION:=$AWS_REGION}"
: "${STORAGE_S3_ACCESS_KEY_ID:=$AWS_ACCESS_KEY_ID}"
: "${STORAGE_S3_SECRET_ACCESS_KEY:=$AWS_SECRET_ACCESS_KEY}"

export PG_DATABASE_URL STORAGE_TYPE STORAGE_S3_ENDPOINT STORAGE_S3_REGION \
  STORAGE_S3_ACCESS_KEY_ID STORAGE_S3_SECRET_ACCESS_KEY

exec "$@"
