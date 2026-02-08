---
name: secrets-hardening
description: "Protect API keys from agent access using Linux user isolation. Agent can use APIs but cannot see credentials."
metadata:
  openclaw:
    emoji: "🔐"
    author: "jmkritt"
    version: "1.0.0"
    requires:
      bins: ["sudo", "curl"]
---

# Secrets Hardening Skill

Protect your API credentials from being exposed by your OpenClaw agent.

## The Problem

Your agent has filesystem access. Even with rules saying "don't read .env", an agent can accidentally expose your API keys in chat. This skill provides a real technical solution.

## How It Works

1. Create a separate Linux user (`secretsuser`) that owns your secrets
2. Create wrapper scripts that make API calls using those secrets
3. Give your agent limited sudo access to run only those scripts
4. Agent can USE your APIs but cannot SEE your credentials

## Quick Setup

### 1. Create the secrets user

```bash
sudo useradd -m -s /bin/bash secretsuser
sudo chmod 700 /home/secretsuser
sudo -u secretsuser mkdir -p /home/secretsuser/scripts
```

### 2. Create your secrets file

```bash
sudo -u secretsuser nano /home/secretsuser/.env
```

Add your keys (example):
```
API_KEY=your_key_here
API_SECRET=your_secret_here
```

Lock it down:
```bash
sudo -u secretsuser chmod 600 /home/secretsuser/.env
```

### 3. Create a wrapper script

See `scripts/template-api.sh` for a generic template. Copy and customize:

```bash
sudo -u secretsuser nano /home/secretsuser/scripts/myapi.sh
# Paste your customized script
sudo -u secretsuser chmod 700 /home/secretsuser/scripts/myapi.sh
```

### 4. Configure sudo access

```bash
echo 'youruser ALL=(secretsuser) NOPASSWD: /home/secretsuser/scripts/myapi.sh' | sudo tee -a /etc/sudoers.d/openclaw-secrets
```

### 5. Test

```bash
# Should work:
sudo -u secretsuser /home/secretsuser/scripts/myapi.sh GET "endpoint"

# Should fail:
cat /home/secretsuser/.env
```

## Verification

After setup, your agent should:
- ✅ Successfully call APIs via the wrapper scripts
- ❌ Get "Permission denied" when trying to read `.env` or script files

## Script Templates

See the `scripts/` directory for templates:
- `template-api.sh` — Generic REST API (GET/POST/PUT/DELETE)
- `template-basic-auth.sh` — APIs using Basic Auth
- `template-bearer.sh` — APIs using Bearer tokens

## Security Notes

- Scripts must be carefully written to avoid leaking secrets in errors
- Always quote variables and validate inputs
- Never use `eval` or unquoted variable expansion
- Only echo sanitized output, not raw API responses

## Why Not Just Use Rules?

Rules rely on agent "discipline" — the agent choosing to follow them. This fails because:
1. Agents may accidentally display keys while debugging
2. Prompt injection attacks can trick agents into revealing secrets
3. Rules can be bypassed; Linux permissions cannot

## More Info

Full guide: See `../docs/SECURITY-GUIDE.md`

Feature request for native OpenClaw support: [#10659](https://github.com/openclaw/openclaw/issues/10659)
