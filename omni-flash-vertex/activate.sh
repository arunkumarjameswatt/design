#!/bin/bash
# Activates the Vertex service account from env vars. Never prints the key or a token.
set -euo pipefail
if [ -z "${GCP_SA_KEY_B64:-}" ]; then
  echo "ERROR: GCP_SA_KEY_B64 is not set. Add it to the Claude environment variables." >&2; exit 1
fi
if [ -z "${GOOGLE_CLOUD_PROJECT:-}" ]; then
  echo "ERROR: GOOGLE_CLOUD_PROJECT is not set. Add it to the Claude environment variables." >&2; exit 1
fi
umask 077
printf '%s' "$GCP_SA_KEY_B64" | base64 -d > /tmp/gcp-sa.json
chmod 600 /tmp/gcp-sa.json
gcloud auth activate-service-account --key-file=/tmp/gcp-sa.json >/dev/null 2>&1 \
  || { echo "ERROR: gcloud auth activate-service-account failed (check the key)." >&2; exit 1; }
gcloud config set project "$GOOGLE_CLOUD_PROJECT" >/dev/null 2>&1
echo "Active account: $(gcloud config get account 2>/dev/null)"
echo "Project:        $(gcloud config get project 2>/dev/null)"
