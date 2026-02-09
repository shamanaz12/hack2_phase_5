# Deployment Pipeline Documentation

This project uses GitHub Actions to automatically build, test, and push Docker images to Docker Hub.

## 🚀 Quick Setup

### 1. Docker Hub Configuration

1. Create a Docker Hub account at https://hub.docker.com
2. Create an access token:
   - Go to Account Settings → Security → Access Tokens
   - Click "New Access Token"
   - Give it a name (e.g., "github-actions")
   - Copy the token (you won't see it again!)

### 2. GitHub Secrets Configuration

Add these secrets to your GitHub repository:
- Go to Settings → Secrets and variables → Actions → New repository secret

Required secrets:
- `DOCKER_HUB_USERNAME`: Your Docker Hub username
- `DOCKER_HUB_TOKEN`: The access token you created

### 3. Update Docker Hub Username

Edit `.github/workflows/docker-build-push.yml` and `.github/workflows/manual-deploy.yml`:
```yaml
env:
  DOCKER_HUB_USERNAME: your-dockerhub-username  # Change this
```

Or use the environment variable from secrets (recommended):
```yaml
env:
  DOCKER_HUB_USERNAME: ${{ secrets.DOCKER_HUB_USERNAME }}
```

## 📦 Pipeline Overview

### Automatic Pipeline (`docker-build-push.yml`)

**Triggers:**
- Push to `main`, `master`, or `develop` branches
- Pull requests to `main` or `master`
- Manual trigger via GitHub Actions UI

**Jobs:**
1. **test-backend**: Runs Python tests and linting
2. **test-frontend**: Runs npm lint and build
3. **build-and-push-backend**: Builds and pushes backend Docker image
4. **build-and-push-frontend**: Builds and pushes frontend Docker image
5. **deploy-notification**: Shows deployment summary

**Images Created:**
- `your-username/taskflow-backend:latest`
- `your-username/taskflow-backend:main-<sha>`
- `your-username/taskflow-frontend:latest`
- `your-username/taskflow-frontend:main-<sha>`

### Manual Pipeline (`manual-deploy.yml`)

**Purpose:** Deploy specific versions to different environments

**Usage:**
1. Go to Actions → Manual Docker Deploy → Run workflow
2. Select environment: development, staging, or production
3. Enter tag name (e.g., `v1.0.0`, `hotfix-123`)

**Images Created:**
- `your-username/taskflow-backend:<tag>`
- `your-username/taskflow-backend:<environment>`
- `your-username/taskflow-frontend:<tag>`
- `your-username/taskflow-frontend:<environment>`

## 🔧 Local Testing

### Test the pipeline locally:

```bash
# Build images locally
docker build -t taskflow-backend:test .
docker build -t taskflow-frontend:test ./frontend

# Test with docker-compose
docker-compose up
```

## 🌐 Production Deployment

### Option 1: Pull from Docker Hub

```bash
# Set your Docker Hub username
export DOCKER_HUB_USERNAME=your-username

# Pull images
docker pull $DOCKER_HUB_USERNAME/taskflow-backend:latest
docker pull $DOCKER_HUB_USERNAME/taskflow-frontend:latest

# Run with production compose file
cp .env.production.example .env.production
# Edit .env.production with your values
docker-compose -f docker-compose.prod.yml --env-file .env.production up -d
```

### Option 2: Use with Docker Swarm

```bash
# Initialize swarm (if not already done)
docker swarm init

# Deploy stack
docker stack deploy -c docker-compose.prod.yml taskflow
```

### Option 3: Use with any cloud provider

The images are publicly available on Docker Hub and can be deployed to:
- AWS ECS/Fargate
- Google Cloud Run
- Azure Container Instances
- DigitalOcean App Platform
- Heroku Container Registry
- Any VPS with Docker

## 📊 Monitoring Deployments

### Check pipeline status:
- Go to Actions tab in GitHub
- View workflow runs
- Check job logs and summaries

### Verify images on Docker Hub:
- Visit https://hub.docker.com/u/your-username
- Check image tags and push timestamps

### Pull and verify locally:
```bash
docker pull your-username/taskflow-backend:latest
docker images | grep taskflow
docker run --rm your-username/taskflow-backend:latest python --version
```

## 🔄 Workflow Examples

### Standard Development Flow:
1. Developer pushes to `develop` branch
2. Pipeline runs tests
3. On success, builds and pushes images tagged with `develop` and commit SHA
4. Deploy to development environment

### Release Flow:
1. Merge `develop` to `main`
2. Pipeline builds and pushes `:latest` tag
3. Use manual pipeline to tag as `v1.0.0`
4. Deploy to production

### Hotfix Flow:
1. Create hotfix branch
2. Fix issue and push
3. Use manual pipeline with tag `hotfix-issue-123`
4. Deploy specific tag to production

## 🛠️ Customization

### Change image names:
Edit the workflow files:
```yaml
env:
  BACKEND_IMAGE_NAME: my-custom-backend
  FRONTEND_IMAGE_NAME: my-custom-frontend
```

### Add more environments:
Edit `manual-deploy.yml` options:
```yaml
options:
  - development
  - staging
  - production
  - qa
  - demo
```

### Add deployment to cloud:
Add a new job in the workflow:
```yaml
deploy-to-cloud:
  needs: [build-and-push-backend, build-and-push-frontend]
  runs-on: ubuntu-latest
  steps:
    - name: Deploy to AWS ECS
      # Add your deployment steps
```

## 🔒 Security Best Practices

1. **Never commit secrets** - Use GitHub Secrets
2. **Use specific tags** - Don't rely only on `:latest` in production
3. **Scan images** - Add security scanning to pipeline
4. **Minimal base images** - Use Alpine or slim variants
5. **Non-root user** - Already configured in Dockerfiles

## 📝 Troubleshooting

### Pipeline fails on login:
- Verify `DOCKER_HUB_USERNAME` and `DOCKER_HUB_TOKEN` secrets
- Check if Docker Hub token is still valid
- Ensure token has write permissions

### Image push fails:
- Check Docker Hub storage limits
- Verify repository name matches your username
- Ensure repository exists or is set to auto-create

### Tests fail:
- Run tests locally first
- Check if all dependencies are in requirements.txt / package.json
- Review test logs in GitHub Actions

### Frontend build fails:
- Check if `next.config.js` has output: 'standalone'
- Verify all environment variables are set
- Review Node.js version compatibility

## 📚 Additional Resources

- [GitHub Actions Documentation](https://docs.github.com/en/actions)
- [Docker Hub Quickstart](https://docs.docker.com/docker-hub/)
- [Docker Compose Documentation](https://docs.docker.com/compose/)
- [Next.js Deployment](https://nextjs.org/docs/deployment)
- [FastAPI Deployment](https://fastapi.tiangolo.com/deployment/)
