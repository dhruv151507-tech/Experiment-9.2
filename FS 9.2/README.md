# CI/CD Pipeline Template (GitHub Actions)

This template provides a **medium-complexity** CI/CD setup using GitHub Actions:
- Runs tests on pull requests and pushes (Node.js example).
- Builds and pushes a Docker image to Docker Hub (requires secrets).
- Optional SSH deployment to a remote server on push to `main` (requires secrets).

## Included files
- `.github/workflows/ci-cd.yml` — GitHub Actions workflow (test, build+push, deploy).
- `Dockerfile` — simple Dockerfile for a Node.js app.
- `scripts/deploy.sh` — example remote deploy script (called via SSH).
- `.gitignore` — ignores node modules and build artifacts.

## How to use
1. Place this repo at the root of your project (or adapt the workflow paths).
2. Set repository secrets (Settings → Secrets & variables → Actions):
   - `DOCKER_USERNAME` and `DOCKER_PASSWORD` — for Docker Hub push.
   - `SSH_HOST`, `SSH_USER`, `SSH_PRIVATE_KEY` — for SSH deploy (optional).
   - `REMOTE_APP_DIR` — remote path to deploy into (optional).
3. Update `image` name in the workflow or use `${{ secrets.DOCKER_USERNAME }}/your-repo-name`.
4. Customize test/build steps to match your project's commands.

## Notes
- The workflow uses a Node.js example; adapt `setup-node` and `npm` commands for other languages.
- The deploy job demonstrates a simple SSH-based deploy — replace with your cloud provider's deployment steps if needed.
