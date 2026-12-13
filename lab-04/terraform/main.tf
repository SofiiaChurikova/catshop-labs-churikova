terraform {
  required_version = ">= 1.6"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "3.9.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "3.7.2"
    }
  }
}

provider "docker" {
  host = var.docker_host
}

resource "docker_network" "net" {
  name = "catshop"
}

resource "docker_volume" "db" {
  name = "catshop-db"
}

resource "docker_image" "postgres" {
  name         = "postgres:16-alpine"
  keep_locally = true
}

resource "docker_image" "nginx" {
  name         = "nginx:1.27-alpine"
  keep_locally = true
}

resource "random_password" "db" {
  length  = 24
  special = false
}

resource "docker_container" "db" {
  name  = "db"
  image = docker_image.postgres.image_id

  env = [
    "POSTGRES_DB=catshop",
    "POSTGRES_USER=catshop",
    "POSTGRES_PASSWORD=${random_password.db.result}",
  ]

  volumes {
    volume_name    = docker_volume.db.name
    container_path = "/var/lib/postgresql/data"
  }

  networks_advanced {
    name = docker_network.net.name
  }
}

resource "docker_container" "web" {
  count    = var.web_count
  name     = "web-${count.index}"
  hostname = "web-${count.index}"
  image    = docker_image.nginx.image_id

  upload {
    file    = "/etc/nginx/nginx.conf"
    content = file("${path.module}/web.conf")
  }

  networks_advanced {
    name = docker_network.net.name
  }
}

resource "docker_container" "proxy" {
  name  = "proxy"
  image = docker_image.nginx.image_id

  upload {
    file    = "/etc/nginx/nginx.conf"
    content = templatefile("${path.module}/nginx.conf.tftpl", { names = docker_container.web[*].name })
  }

  ports {
    internal = 80
    external = var.port
    ip       = var.bind_ip
  }

  networks_advanced {
    name = docker_network.net.name
  }
}
