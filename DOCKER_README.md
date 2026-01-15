# Django Microservices Docker Setup

This project contains two Django microservices with separate Docker configurations and an Nginx reverse proxy.

## Project Structure

```
MicroDjagnoAuth/
├── auth_service/           # Auth Service (Port 8000)
│   ├── Dockerfile
│   └── .dockerignore
├── blog_service/           # Blog Service (Port 8001)
│   ├── Dockerfile
│   └── .dockerignore
├── nginx/                  # Nginx Reverse Proxy (Port 80)
│   ├── Dockerfile
│   └── nginx.conf
└── DOCKER_README.md
```

## Setup Commands

### 1. Create Docker Network
```bash
docker network create microservices-network
```

### 2. Build Images
```bash
cd auth_service
docker build -t auth-service .

cd ../blog_service
docker build -t blog-service .

cd ../nginx
docker build -t nginx-gateway .
```

### 3. Run Containers on Same Network
```bash
docker run -d --name auth-service --network microservices-network -p 8000:8000 auth-service

docker run -d --name blog-service --network microservices-network -p 8001:8001 blog-service

docker run -d --name nginx-gateway --network microservices-network -p 80:80 nginx-gateway
```

## API Endpoints

Through Nginx (port 80):
- **Auth API**: `http://localhost/api/auth/`
- **Blog API**: `http://localhost/api/blog/`

Direct access:
- **Auth Service**: `http://localhost:8000/api/`
- **Blog Service**: `http://localhost:8001/api/`

## Stop & Remove Containers
```bash
docker stop auth-service blog-service nginx-gateway
docker rm auth-service blog-service nginx-gateway
```

## Remove Network
```bash
docker network rm microservices-network
```
