terraform {
  required_providers {
    docker = {
      source = "kreuzwerker/docker"
    }
  }
}

locals {
  database_url = "postgresql://catshop:${var.db_password}@db-${var.env}:5432/catshop"
  digest       = element(split("@", var.image), 1)
}

resource "docker_network" "env" {
  name = "catshop-${var.env}"
}

resource "docker_volume" "db" {
  name = "catshop-${var.env}-db"
}

resource "docker_image" "postgres" {
  name         = "postgres:16-alpine"
  keep_locally = true
}

resource "docker_image" "nginx" {
  name         = "nginx:1.27-alpine"
  keep_locally = true
}

resource "docker_image" "release" {
  name         = var.image
  keep_locally = true
}

resource "docker_container" "db" {
  name  = "db-${var.env}"
  image = docker_image.postgres.image_id

  env = [
    "POSTGRES_USER=catshop",
    "POSTGRES_PASSWORD=${var.db_password}",
    "POSTGRES_DB=catshop",
  ]

  volumes {
    volume_name    = docker_volume.db.name
    container_path = "/var/lib/postgresql/data"
  }

  networks_advanced {
    name = docker_network.env.name
  }
}

resource "docker_container" "app" {
  count    = var.replicas
  name     = "app-${var.env}-${count.index}"
  hostname = "app-${var.env}-${count.index}"
  image    = docker_image.release.image_id

  env = [
    "APP_ENV=${var.env}",
    "INSTANCE_ID=${var.env}-${count.index}",
    "LOG_LEVEL=${var.log_level}",
    "CAT_GREETING=${var.cat_greeting}",
    "APP_SECRET=${var.app_secret}",
    "DATABASE_URL=${local.database_url}",
    "IMAGE_DIGEST=${local.digest}",
  ]

  networks_advanced {
    name = docker_network.env.name
  }

  depends_on = [docker_container.db]
}

resource "docker_container" "proxy" {
  name  = "proxy-${var.env}"
  image = docker_image.nginx.image_id

  networks_advanced {
    name = docker_network.env.name
  }

  networks_advanced {
    name = var.edge_network
  }

  upload {
    file    = "/etc/nginx/conf.d/default.conf"
    content = templatefile("${path.module}/nginx.conf.tftpl", { names = docker_container.app[*].name })
  }
}
