
# Flask Application Containerization with Docker

## Project Overview

This project demonstrates how to containerize a Python Flask web application using Docker. It addresses the "it works on my machine" problem by packaging the application, runtime and dependencies into a portable container image.

The project covers Docker image creation, container deployment, port mapping, lifecycle management, troubleshooting, image optimization and container security.

## Project Objectives

- Understand Docker images and containers.
- Create a declarative Dockerfile.
- Manage application dependencies in isolation.
- Build and deploy containerized applications.
- Configure Docker port mapping.
- Manage the container lifecycle.
- Optimize Docker image size and build efficiency.
- Improve container security using a non-root user.

## Technologies Used

| Technology | Version |
|---|---|
| Python | 3.12 |
| Flask | 3.1.2 |
| Docker | 29.9.3 |
| Git | 2.43.0 |
| Operating System | Ubuntu / WSL |
| Version Control | Git and GitHub |

## Application Architecture

```text
Web Browser
     |
localhost:8082
     |
Docker Port Mapping
     |
Flask Container (Port 5000)
     |
Python Flask Application
```

The Flask application listens on port 5000 inside the container. Docker maps this internal port to a host port, allowing the application to be accessed through a web browser.

## Project Structure

```text
flask-docker-project/
├── app.py
├── requirements.txt
├── Dockerfile
├── Dockerfile.v1
├── .dockerignore
├── .gitignore
├── README.md
└── screenshots/
```

## Prerequisites

- Docker installed and running
- Git installed
- A web browser
- Available host ports 8081 and 8082

Python does not need to be installed on the host machine to run the Dockerized application.

## Building the Original Docker Image

The original Dockerfile uses the full Python base image.

```bash
docker build -f Dockerfile.v1 -t flask-docker-app:1.0 .
```

Run the original container:

```bash
docker run -d -p 127.0.0.1:8081:5000 --name flask-container flask-docker-app:1.0
```

Access the application at:

http://localhost:8081

### Original Application

![Original Flask Application](screenshots/01-flask-running.png)

## Building the Optimized Docker Image

The optimized Dockerfile uses a lightweight Python slim base image and implements additional security and efficiency improvements.

```bash
docker build -t flask-docker-app:2.0 .
```

Run the optimized container:

```bash
docker run -d -p 127.0.0.1:8082:5000 --name flask-container-v2 flask-docker-app:2.0
```

Access the optimized application at:

http://localhost:8082

### Optimized Application

![Optimized Flask Application](screenshots/02-flask-optimized-running.png)

## Container Lifecycle Management

The following Docker commands were used to manage and monitor containers.

| Command | Purpose |
|---|---|
| docker ps | List running containers |
| docker ps -a | List all containers |
| docker stop | Stop a container |
| docker start | Start an existing container |
| docker restart | Restart a container |
| docker rm | Remove a stopped container |
| docker logs | View container logs |
| docker inspect | Inspect container configuration |
| docker exec | Execute commands inside a container |
| docker images | List Docker images |
| docker history | View image build history |

Example lifecycle operations:

```bash
docker stop flask-container
docker start flask-container
docker restart flask-container
```

Container removal:

```bash
docker stop flask-container
docker rm flask-container
```

The container can be recreated from the existing image without rebuilding it.

![Container Lifecycle](screenshots/12-container-removal-recreation.png)

## Docker Image Optimization

The following improvements were implemented:

- Replaced python:3.12 with python:3.12-slim.
- Disabled pip download caching.
- Configured a .dockerignore file.
- Disabled Python bytecode cache writing.
- Enabled unbuffered Python output.
- Created a non-root application user.
- Retained dependency-first Docker layer ordering.

### Optimization Results

| Metric | Original V1 | Optimized V2 |
|---|---:|---:|
| Disk usage | 1.63 GB | 185 MB |
| Content size | 418 MB | 44.9 MB |
| Dependency installation layer | 16.8 MB | 5.67 MB |
| Runtime user | root | appuser |
| Base image | python:3.12 | python:3.12-slim |

### Percentage Reduction

- Reported image disk usage reduction: 88.65%
- Image content size reduction: 89.26%
- Dependency installation layer reduction: 66.25%

These measurements are approximate because Docker displays rounded values.

![Image Size Comparison](screenshots/03-image-comparison.png)

## Docker Layer Caching

The Dockerfile copies requirements.txt and installs dependencies before copying the application source code.

This allows Docker to reuse the dependency installation layer when only the application code changes.

The initial original image build took 482.8 seconds, including the base image download. A subsequent cached build of the optimized image completed in 1.4 seconds.

These build durations were recorded under different caching and download conditions and are not a controlled performance comparison.

![Docker Layer Caching](screenshots/04-docker-layer-cache.png)

## Container Security

The original container runs as root, while the optimized container runs as a dedicated non-root user named appuser.

The runtime user was verified using:

```bash
docker exec flask-container whoami
docker exec flask-container-v2 whoami
docker exec flask-container-v2 id
```

Observed results:

- Original user: root
- Optimized user: appuser
- Optimized UID: 999
- Optimized GID: 999

This implements the principle of least privilege by reducing unnecessary application permissions.

The published ports are also restricted to localhost for local development.

![Container Security](screenshots/05-container-security.png)

## Running Containers

Both versions of the Flask application were deployed simultaneously using different host ports.

| Application | Host Port | Container Port |
|---|---:|---:|
| Existing Nginx | 8080 | 80 |
| Original Flask | 8081 | 5000 |
| Optimized Flask | 8082 | 5000 |

![Running Containers](screenshots/06-docker-running.png)

## Application Monitoring

Container logs were inspected using:

```bash
docker logs flask-container-v2
```

Successful HTTP 200 responses confirmed that the Flask application was serving browser requests.

![Application Logs](screenshots/07-docker-logs.png)

## Troubleshooting

### Port Conflict

During deployment, host port 8080 was already occupied by an existing Nginx container.

The issue was resolved by assigning port 8081 to the original Flask container and port 8082 to the optimized container.

### Container Name Conflict

A failed container creation attempt reserved the name flask-container.

The issue was resolved by inspecting all containers using docker ps -a, removing the failed container and recreating it with an available host port.

### Favicon Error

The application logs displayed an HTTP 404 response for favicon.ico because no website icon was configured.

This did not affect the functionality of the Flask application.

## Additional Project Evidence

- [Container Inspection](screenshots/08-docker-inspect.png)
- [Container Lifecycle Operations](screenshots/09-container-lifecycle.png)
- [Optimized Dockerfile](screenshots/10-dockerfile.png)
- [Docker Image History](screenshots/11-image-history.png)
- [Container Removal and Recreation](screenshots/12-container-removal-recreation.png)
- [Optimized Browser Verification](screenshots/13-flask-optimized-browser.png)
- [Initial Project Structure](screenshots/14-project-structure.png)

## Lessons Learned

- Docker images are reusable blueprints for containers.
- Containers can be removed and recreated without rebuilding their images.
- Port mapping enables access to isolated applications.
- Lightweight base images significantly reduce image size.
- Docker layer caching improves repeated build efficiency.
- Non-root users reduce unnecessary container privileges.
- Docker logs and inspection commands are valuable troubleshooting tools.
- Documentation is essential for reproducibility.

## Future Improvements

- Replace the Flask development server with Gunicorn.
- Implement Docker health checks.
- Introduce Docker Compose.
- Automate builds and tests using GitHub Actions.
- Implement automated container vulnerability scanning.
- Publish the optimized image to a container registry.

## Conclusion

This project successfully demonstrates the fundamentals of Docker containerization and practical DevOps best practices.

The Flask application was containerized, deployed, monitored and optimized, achieving an approximately 89% reduction in image size while preserving application functionality.

The optimized container also runs as a non-root user, and a repeated cached build completed in 1.4 seconds.

This project is intended for learning and local development rather than production deployment.

## Author

Faith

DevOps Learning Project
