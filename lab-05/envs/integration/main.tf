terraform {
  required_version = ">= 1.7"
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "3.9.0"
    }
  }
}

provider "docker" {
  host = var.docker_host

  registry_auth {
    address  = "ghcr.io"
    username = var.registry_user
    password = var.registry_token
  }
}

module "stack" {
  source = "../../modules/stack"

  env          = "integration"
  image        = var.image
  replicas     = var.replicas
  edge_network = var.edge_network
  log_level    = var.log_level
  cat_greeting = var.cat_greeting
  db_password  = var.db_password
  app_secret   = var.app_secret
}

removed {
  from = module.stack.docker_image.app

  lifecycle {
    destroy = false
  }
}
