variable "docker_host" {
  type = string
}

variable "image" {
  type = string
}

variable "replicas" {
  type    = number
  default = 2
}

variable "edge_network" {
  type    = string
  default = "catshop-edge"
}

variable "log_level" {
  type = string
}

variable "cat_greeting" {
  type = string
}

variable "db_password" {
  type      = string
  sensitive = true
}

variable "app_secret" {
  type      = string
  sensitive = true
}

variable "registry_user" {
  type = string
}

variable "registry_token" {
  type      = string
  sensitive = true
}
