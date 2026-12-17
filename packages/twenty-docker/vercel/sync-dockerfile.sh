#!/bin/sh
set -e
cd "$(dirname "$0")"
cut_line=$(grep -n "Target: twenty-aws" ../twenty/Dockerfile | cut -d: -f1)
{
  echo "# Generated from ../twenty/Dockerfile, cut at the \`twenty\` stage (server + frontend): Vercel builds the last stage and has no --target."
  echo "# Regenerate with packages/twenty-docker/vercel/sync-dockerfile.sh after upstream merges."
  head -n $((cut_line - 2)) ../twenty/Dockerfile
} > Dockerfile
