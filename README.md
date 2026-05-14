# DevOpsGPT — Production Setup

**VM:** Ubuntu 24.04 LTS | Docker-based deployment

## Quick Start (Fresh VM)

### 1. Clone this repo
```bash
git clone https://github.com/Kh-Rabbi-Ahmed/devopsgpt.git
cd devopsgpt
```

### 2. Create env.yaml from template
```bash
cp env.yaml.template env.yaml
nano env.yaml
```

### 3. Build custom image
```bash
docker build -t devopsgpt-patched .
```

### 4. Create required directories
```bash
mkdir -p workspace db
```

### 5. Run
```bash
docker run -d   --name devopsgpt   --restart unless-stopped   -v $(pwd)/workspace:/app/workspace   -v $(pwd)/env.yaml:/app/env.yaml   -v $(pwd)/db:/app/db   -p 8080:8080   -p 8081:8081   devopsgpt-patched:latest
```

### 6. Access
- UI: http://YOUR_SERVER_IP:8080
- Login: admin / your_password

---

## File Structure
```
devopsgpt/
├── Dockerfile              # Custom image with permanent coder.js patch
├── env.yaml.template       # Config template (fill in your keys)
├── env.yaml                # Your actual config (git-ignored)
├── workspace/              # Generated code (git-ignored)
├── db/                     # SQLite database (git-ignored)
└── README.md
```

---

## Known Issues & Fixes

| Issue | Fix |
|---|---|
| GPT_KEYS format | Must be multiline YAML JSON block |
| Missing fields crash container | All fields required even if unused |
| coder.js hardcoded 127.0.0.1 | Fixed permanently in Dockerfile |
| Deprecated default model | Use gpt-4o-mini or deepseek-coder-v2:16b |
| Historical task recovery broken | Open-source limitation, start new task each time |
| Database lost on container recreate | Mount /app/db as volume |

---

## LLM Options

| Provider | Model | API Base |
|---|---|---|
| Ollama (local) | deepseek-coder-v2:16b | http://YOUR_OLLAMA_IP/api/v1 |
| Groq (free) | llama-3.3-70b-versatile | https://api.groq.com/openai/v1 |
| OpenAI | gpt-4o-mini | https://api.openai.com/v1 |

---

## New Task Workflow
Since historical task recovery is broken in open-source:
1. Always start a NEW task
2. Save your requirement text before submitting
3. Check workspace/ for generated code after task completes
4. Commit generated code to your project repo manually
