#!/bin/bash
set -e

echo "=== Установка Portainer CE ==="

# Обновляем систему
sudo apt update && sudo apt upgrade -y

# Ставим Docker если не установлен
if ! command -v docker &> /dev/null
then
    echo "Docker не найден, устанавливаем..."
    sudo apt install -y docker.io
    sudo systemctl enable --now docker
fi

# Создаём volume для Portainer
sudo docker volume create portainer_data

# Запускаем контейнер
sudo docker run -d \
  -p 9000:9000 -p 9443:9443 \
  --name portainer \
  --restart=always \
  -v /var/run/docker.sock:/var/run/docker.sock \
  -v portainer_data:/data \
  portainer/portainer-ce:latest

echo "=== Portainer успешно запущен! ==="
echo "Открывай в браузере:"
echo "👉 http://$(hostname -I | awk '{print $1}'):9000"
echo "👉 https://$(hostname -I | awk '{print $1}'):9443"
