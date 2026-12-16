variable "env" {
  type = string
}

variable "image" {
  type = string

  validation {
    condition     = can(regex("@sha256:[0-9a-f]{64}$", var.image))
    error_message = "Pass the image by digest (name@sha256:...), not by tag."
  }
}

variable "replicas" {
  type    = number
  default = 2
}

variable "edge_network" {
  type = string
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
