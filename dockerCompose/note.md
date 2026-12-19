What is Docker Compose?

- Used to run multiple containers together.
- Define all containers in one file: compose.yaml.
- One command can start all containers.
- It does not create multiple Dockerfiles.
  Important keywords
  Keyword	Meaning
  services	Defines containers
  image	Image to use
  build	Build image using Dockerfile
  context	Location of Dockerfile/build files
  container_name	Custom container name
  environment	Environment variables
  ports	Host port : Container port
  volumes	Persist data
  networks	Container communication
  depends_on	Define startup dependency
  healthcheck	Checks if application is healthy
  restart: always	Restart container if it stops
  Important concepts
- depends_on – Controls startup order; with condition: service_healthy, waits for the dependency's health check.
- healthcheck – Checks whether a service is ready/healthy.
- volumes – Keeps data even if containers are removed.
- networks – Allows containers to communicate.
- version – Old Compose field; not needed in modern Compose files.
  Commands

# Start containers

docker compose up -d

# Build and start

docker compose up -d --build

# Check containers

docker compose ps

# View logs

docker compose logs -f

# Stop and remove containers

docker compose down

# Remove containers and volumes

docker compose down -v
