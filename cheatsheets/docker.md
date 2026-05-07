# Docker Cheatsheet

## Containers

```bash
docker run <image>                    # Run a container
docker run -it <image> bash           # Interactive shell
docker run -d <image>                 # Run in background (detached)
docker run -p 8080:80 <image>         # Map host:container port
docker run -v /host:/container <image># Mount a volume
docker run --rm <image>               # Remove container when it stops
docker run --name myapp <image>       # Assign a name
docker run --env-file .env <image>    # Load environment from file

docker ps                             # List running containers
docker ps -a                          # List all containers
docker stop <name/id>                 # Graceful stop
docker kill <name/id>                 # Force stop
docker start <name/id>                # Start a stopped container
docker restart <name/id>              # Restart a container
docker rm <name/id>                   # Remove a stopped container
docker rm -f <name/id>                # Force remove (even if running)
docker logs <name/id>                 # View logs
docker logs -f <name/id>              # Follow logs
docker logs --tail 100 <name/id>      # Last 100 lines
docker exec -it <name/id> bash        # Open shell in running container
docker cp <name/id>:/path ./local     # Copy file from container
docker inspect <name/id>              # Full container details (JSON)
docker stats                          # Live CPU/mem usage
```

---

## Images

```bash
docker images                         # List local images
docker pull <image>                   # Pull from registry
docker pull <image>:<tag>             # Pull specific tag
docker push <image>                   # Push to registry
docker rmi <image>                    # Remove image
docker rmi -f <image>                 # Force remove
docker tag <image> <newname>:<tag>    # Tag an image
docker history <image>                # Show layers
docker inspect <image>                # Image details
docker save <image> | gzip > img.tar.gz # Export image to file
docker load < img.tar.gz              # Import image from file
```

---

## Building

```bash
docker build .                        # Build from Dockerfile in .
docker build -t myapp:1.0 .           # Build with tag
docker build -f Dockerfile.prod .     # Specify Dockerfile
docker build --no-cache .             # Ignore layer cache
docker build --build-arg KEY=val .    # Pass build argument
docker buildx build --platform linux/amd64,linux/arm64 . # Multi-platform
```

---

## Volumes

```bash
docker volume ls                      # List volumes
docker volume create <name>           # Create a named volume
docker volume inspect <name>          # Volume details
docker volume rm <name>               # Remove volume
docker volume prune                   # Remove unused volumes
```

---

## Networks

```bash
docker network ls                     # List networks
docker network create <name>          # Create a network
docker network inspect <name>         # Network details
docker network connect <net> <container>
docker network disconnect <net> <container>
docker network rm <name>              # Remove network
docker network prune                  # Remove unused networks
```

---

## Docker Compose

```bash
docker compose up                     # Start all services
docker compose up -d                  # Start in background
docker compose up --build             # Rebuild before starting
docker compose down                   # Stop and remove containers
docker compose down -v                # Also remove volumes
docker compose ps                     # List service containers
docker compose logs -f                # Follow logs
docker compose logs -f <service>      # Follow one service's logs
docker compose exec <svc> bash        # Shell into a service
docker compose run <svc> <cmd>        # Run one-off command
docker compose build                  # Build images
docker compose pull                   # Pull latest images
docker compose restart <svc>          # Restart a service
docker compose config                 # Validate and show config
```

---

## Cleanup

```bash
docker system df                      # Show disk usage
docker system prune                   # Remove stopped containers, unused networks, dangling images
docker system prune -a                # Also remove unused images
docker system prune -a --volumes      # Also remove volumes
docker container prune                # Remove stopped containers
docker image prune                    # Remove dangling images
docker image prune -a                 # Remove all unused images
docker volume prune                   # Remove unused volumes
docker builder prune                  # Clear build cache
```

---

## Dockerfile best practices

```dockerfile
# Use explicit version tags
FROM node:20-alpine

# Set working directory
WORKDIR /app

# Copy dependency files first (layer caching)
COPY package*.json ./
RUN npm ci --only=production

# Copy app files after dependencies
COPY . .

# Create non-root user for security
RUN addgroup -S appgroup && adduser -S appuser -G appgroup
USER appuser

# Document the port
EXPOSE 3000

# Health check
HEALTHCHECK --interval=30s --timeout=3s \
  CMD wget -qO- http://localhost:3000/health || exit 1

CMD ["node", "server.js"]
```

### Multi-stage build (smaller final image)

```dockerfile
# Stage 1: build
FROM node:20-alpine AS builder
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
RUN npm run build

# Stage 2: production
FROM node:20-alpine AS production
WORKDIR /app
COPY --from=builder /app/dist ./dist
COPY --from=builder /app/node_modules ./node_modules
EXPOSE 3000
CMD ["node", "dist/server.js"]
```
