variable "image_tag" {
  type        = string
  description = "GHCR image tag for the NGINX application"
  default     = "latest"
}

job "nginx-app" {
  datacenters = ["dc1"]
  type        = "service"

  update {
    max_parallel     = 1
    min_healthy_time = "10s"
    healthy_deadline = "2m"
    auto_revert      = true
    canary           = 0
  }

  group "web" {
    count = 1

    shutdown_delay = "15s"

    network {
      port "http" {
        to = 8080
      }
    }

    restart {
      attempts = 3
      interval = "5m"
      delay    = "15s"
      mode     = "fail"
    }

    reschedule {
      attempts       = 3
      interval       = "1h"
      delay          = "10s"
      delay_function = "exponential"
      max_delay      = "1m"
      unlimited      = false
    }

    service {
      name     = "nginx-app"
      provider = "consul"
      port     = "http"

      check {
        type     = "http"
        path     = "/healthz"
        port     = "http"
        interval = "10s"
        timeout  = "2s"
      }
    }

    task "nginx" {
      driver = "docker"

      config {
        image = "ghcr.io/mahedimrifat/devops-intern-final:${var.image_tag}"
        ports = ["http"]
      }

      resources {
        cpu    = 100
        memory = 64
      }
    }
  }
}
