# Omni Flash Vertex — Claude Code cloud-session setup

**Purpose:** Claude Code cloud sessions generate Gemini Omni Flash 1.1 clips through Vertex AI using `gcloud`.
- Do **not** use Magnific.
- Do **not** set `CLAUDE_CODE_USE_VERTEX` (that only runs Claude itself on Vertex).

## GCP side (already done)
- Project: `<your-gcp-project-id>` (account <account-email>)
- Service account: `<service-account-email>`
  with `roles/aiplatform.user` and `roles/serviceusage.serviceUsageConsumer`.
- **The key is NOT in this repo and must never be committed.**

## Claude environment (https://claude.ai/code)
1. Create a new environment named **Omni Flash Vertex**.
2. Network access: **Custom**; turn on **"Also include default list of common package managers"**; add allowed domains
   `packages.cloud.google.com` and `dl.google.com` (the trusted list already allows `*.googleapis.com`, `accounts.google.com`, `oauth2.googleapis.com`).
3. Setup script: paste the contents of [`setup.sh`](setup.sh) (installs gcloud only, no key).
4. Environment variables:
   ```
   GOOGLE_CLOUD_PROJECT=<your-gcp-project-id>
   GCP_SA_KEY_B64=<paste the one-line base64 key>
   ```
5. Keep the environment **personal** — anyone who can use it can read the variables.

## Starting a session
Pick **Omni Flash Vertex** in the environment selector *before* the first message, then send:
```
Use gcloud on Vertex only. Do not use Magnific. Do not set CLAUDE_CODE_USE_VERTEX.
Run bash omni-flash-vertex/activate.sh (or decode $GCP_SA_KEY_B64 to /tmp/gcp-sa.json mode 600, gcloud auth activate-service-account --key-file=/tmp/gcp-sa.json, gcloud config set project "$GOOGLE_CLOUD_PROJECT"), then gcloud auth print-access-token.
Show the active account and project. Then generate Omni Flash 1.1 video with model gemini-omni-1.1-flash-preview at https://aiplatform.googleapis.com/v1beta1/projects/$GOOGLE_CLOUD_PROJECT/locations/global/interactions using that access token. Wait until the interaction completes and save the mp4.
```
A successful check prints the service account email and the project id.

## From a terminal
```
claude
/remote-env      # choose Omni Flash Vertex
claude --cloud
```
