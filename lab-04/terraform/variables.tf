variable "docker_host" {
  description = "where the docker engine is, the workflow sets TF_VAR_docker_host"
  type        = string
}

variable "port" {
  description = "the host port the proxy publishes on"
  type        = number
  default     = 8080
}

variable "bind_ip" {
  description = "the host address the proxy binds to"
  type        = string
  default     = "127.0.0.1"
}

variable "public_url" {
  description = "the public address of this place, the workflow sets TF_VAR_public_url"
  type        = string
  default     = ""
}

variable "web_count" {
  description = "how many copies of the web server"
  type        = number
  default     = 3
}
