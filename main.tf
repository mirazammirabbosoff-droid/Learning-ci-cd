terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.0"
    }
  }
}

provider "docker" {}

resource "docker_image" "python_image" {
  name         = "python:3.10-slim"
  keep_locally = false
}

resource "docker_container" "python_container" {
  image = docker_image.python_image.image_id
  name  = "my_python_server"

  # Пробрасываем порты: 8080 на Windows -> 8000 в контейнер
  ports {
    internal = 8000
    external = 8080
  }

  # Запускаем питоновский веб-сервер
  command = [
    "python3",
    "-u",
    "-m",
    "http.server",
    "8000"
  ]
}
