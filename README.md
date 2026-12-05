# Fullstack Todo App — DevOps & Containerization Pipeline

A full-stack Todo application built with React (Vite) and Node.js (Express), containerized with Docker and automated end-to-end using GitHub Actions, Kubernetes, and Terraform.

## Architecture Overview

* **Frontend (`client/`):** React single-page application built with Vite. In production, static assets (`HTML`, `CSS`, `JS`) are compiled and served directly by the Express backend.
* **Backend (`backend/`):** RESTful Node.js/Express API with a persistence layer supporting both SQLite (local/dev) and MySQL (production).
* **Containerization (`compose.yml`):** Multi-stage Dockerfiles for optimized production images and a local Docker Compose stack for development and testing.
* **Orchestration & IaC (`k8s/`, `terraform/`):** Kubernetes manifests for cluster deployment and Terraform configurations for provisioning cloud infrastructure.
* **CI/CD (`.github/`):** Automated workflows to lint, test, build Docker images, push to a container registry, and deploy.

---

## Project Structure

```text
├── .github/                # GitHub Actions CI/CD workflows
├── backend/                # Node.js/Express API
│   └── src/
│       └── persistence/    # Database layer (SQLite & MySQL)
├── client/                 # React frontend (Vite)
├── k8s/                    # Kubernetes deployment & service manifests
├── terraform/              # Infrastructure-as-Code configurations
├── compose.yml             # Multi-container Docker Compose setup
└── todoArchitecture.png    # System architecture diagram
