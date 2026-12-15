output "proxy" {
  value = docker_container.proxy.name
}

output "copies" {
  value = docker_container.app[*].name
}

output "config" {
  value = nonsensitive(substr(sha256(jsonencode({
    app_secret    = var.app_secret == "" ? "unset" : substr(sha256(var.app_secret), 0, 12)
    cat_greeting  = var.cat_greeting
    cats_per_page = 3
    database      = substr(sha256(local.database_url), 0, 12)
    log_level     = var.log_level
  })), 0, 16))
}
