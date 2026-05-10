# Dockerized HTTP Service with Terraform

A small Python HTTP service packaged with Docker and prepared for cloud deployment using Terraform.

## Why this project

This project proves hands-on exposure to containers, HTTP, health checks, cloud basics, and Infrastructure as Code.

## Endpoints

- `GET /` - service metadata
- `GET /health` - health check response
- `GET /env` - selected runtime environment values

## Run locally with Python

```bash
python app.py
```

Open:

```bash
curl http://localhost:8080/health
```

## Run with Docker

```bash
docker build -t portfolio-http-service .
docker run --rm -p 8080:8080 portfolio-http-service
```

## Run with Docker Compose

```bash
docker compose up --build
```

## Smoke test

```powershell
powershell -ExecutionPolicy Bypass -File scripts/smoke_test.ps1 -BaseUrl http://localhost:8080
```

## Optional Kubernetes local deployment

Build the image and load it into Kind:

```bash
docker build -t portfolio-http-service:local .
kind load docker-image portfolio-http-service:local
kubectl apply -f k8s/
kubectl rollout status deployment/portfolio-http-service
kubectl port-forward service/portfolio-http-service 8080:8080
```

## Terraform deployment

The `terraform/` folder contains a minimal AWS EC2 example for practicing IaC.
Before using it seriously, push your Docker image to Docker Hub or ECR and pass the image name as `container_image`.

Example image build/push flow:

```bash
docker build -t YOUR_DOCKERHUB_USERNAME/portfolio-http-service:1.0.0 .
docker push YOUR_DOCKERHUB_USERNAME/portfolio-http-service:1.0.0
```

```bash
cd terraform
terraform init
terraform plan \
  -var="ami_id=YOUR_AMAZON_LINUX_2_AMI" \
  -var="container_image=YOUR_DOCKERHUB_USERNAME/portfolio-http-service:1.0.0"
terraform apply \
  -var="ami_id=YOUR_AMAZON_LINUX_2_AMI" \
  -var="container_image=YOUR_DOCKERHUB_USERNAME/portfolio-http-service:1.0.0"
```

After deployment:

```bash
curl http://PUBLIC_IP:8080
```

Clean up:

```bash
terraform destroy \
  -var="ami_id=YOUR_AMAZON_LINUX_2_AMI" \
  -var="container_image=YOUR_DOCKERHUB_USERNAME/portfolio-http-service:1.0.0"
```

## Validation checklist

- Local Python server responds on `/health`
- Docker image builds successfully
- Container exposes port `8080`
- Terraform plan creates an EC2 instance and security group
- Cloud endpoint returns HTTP response
- Resources are destroyed after testing to avoid charges

## Resume bullet

Containerized a Python HTTP service with Docker, added health-check endpoints and structured runtime config, and prepared Terraform infrastructure for cloud deployment and endpoint validation.
