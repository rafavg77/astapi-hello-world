# astapi-hello-world

Minimal FastAPI hello-world app, deployed on Proxmox LXC 104 with Docker Compose.

## Run locally

```bash
docker compose up --build
```

App will be available at `http://127.0.0.1:8000` locally.

## Endpoints

- `GET /` → `{ "message": "Hello, world!" }`
- `GET /health` → `{ "status": "ok" }`

## Deployment

- Production target: Proxmox LXC 104 (`fastapi-hello-world`, LAN-only)
- Runtime: Docker Engine + Docker Compose plugin
- GitHub Actions:
  - On every PR: builds the Docker image on `ubuntu-latest`
  - On every push to `main`: the self-hosted runner inside CT 104 checks out the repo and runs `docker compose up -d --build --remove-orphans`
- Public inbound access is not required. The app binds only to `192.168.71.104:8000` inside the LAN.
