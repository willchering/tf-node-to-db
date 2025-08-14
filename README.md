# Node.js + PostgreSQL + Terraform (Docker IAC)

This project demonstrates how to build and run a simple **Node.js application** that communicates with a **PostgreSQL database**, with the entire infrastructure managed using **Terraform** and the Docker provider.

## 📜 Overview

- **Node.js App** — Runs in a Docker container, connects to a Postgres database.
- **PostgreSQL** — Runs in its own Docker container, initialized with an SQL script.
- **Terraform** — Infrastructure-as-Code (IaC) tool used to define and provision both containers and the Docker network.

## ⚙️ Prerequisites

Make sure you have the following installed:

- [Docker](https://docs.docker.com/get-docker/)
- [Terraform](https://developer.hashicorp.com/terraform/downloads)
- [Node.js](https://nodejs.org/) (optional for local dev, not needed if running only in Docker)

## 🚀 Setup & Run

1. **Initialize Terraform**
   ```bash
   terraform init
2. **Provision the Infrastructure**
    ```bash
    terraform apply
3. **Access the Node App**
    ```bash
    http://localhost:3000/users