job "hello-world" {
  datacenters = ["dc1"]
  type = "service"

  group "web" {
    count = 1

    task "hello" {
      driver = "docker"

      config {
        image = "hashicorp/http-echo"
        args  = [
          "-text=Hello, Nomad!"
        ]
        port_map {
          http = 5678
        }
      }

      resources {
        network {
          port "http" {
            static = 5678
          }
        }
      }
    }

    service {
      name = "hello-world"
      port = "http"
      tags = ["urlprefix-/"]
    }
  }
}