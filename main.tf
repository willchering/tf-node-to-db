terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 2.16"
    }
  }
}

provider "docker" {}

# Create a Docker network for containers to communicate
resource "docker_network" "app_network" {
  name = "app_network"
}

# Postgres container
resource "docker_image" "postgres_image" {
  name = "postgres:15"
}

resource "docker_container" "postgres" {
  name  = "sample_postgres"
  image = docker_image.postgres_image.latest

  env = [
    "POSTGRES_USER=myuser",
    "POSTGRES_PASSWORD=mypass",
    "POSTGRES_DB=mydb"
  ]

  ports {
    internal = 5432
    external = 5432
  }

  volumes {
    host_path      = abspath("init.sql")
    container_path = "/docker-entrypoint-initdb.d/init.sql"
  }

  networks_advanced {
    name = docker_network.app_network.name
  }
}

# Node app container
resource "docker_image" "node_app_image" {
  name         = "node:18"
  keep_locally = true
}

resource "docker_container" "node_app" {
  name  = "sample_node_app"
  image = docker_image.node_app_image.latest

  # Mount local app folder
  volumes {
    host_path      = abspath(".")
    container_path = "/usr/src/app"
  }

  working_dir = "/usr/src/app"

  ports {
    internal = 3000
    external = 3000
  }

  env = [
    "PGHOST=sample_postgres",
    "PGUSER=myuser",
    "PGPASSWORD=mypass",
    "PGDATABASE=mydb",
    "PGPORT=5432"
  ]

  depends_on = [
    docker_container.postgres
  ]

  networks_advanced {
    name = docker_network.app_network.name
  }

  # Command to install dependencies and run app
  command = [
    "sh", "-c", "npm install && node app.js"
  ]
}
