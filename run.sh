#!/bin/bash

docker build -t kotlin-runner .

CONTAINER_NAME="kotlin-research"
IMAGE_NAME="kotlin-runner"
SCRIPT_FILE="copilot-2-research.main.kts"

# Проверяем, запущен ли контейнер
if docker ps -q -f name="$CONTAINER_NAME" | grep -q .; then
    echo "✅ Контейнер '$CONTAINER_NAME' уже запущен."
else
    echo "🚀 Контейнер не активен. Запускаем..."
    # Если контейнер существует, но остановлен → docker start. Если нет → docker run
    docker start "$CONTAINER_NAME" 2>/dev/null || \
    docker run -d --name "$CONTAINER_NAME" -v "$PWD:/app" "$IMAGE_NAME"
    sleep 1 # Даем секунду на инициализацию
fi

echo "⚙️ Выполняем Kotlin скрипт..."
docker exec "$CONTAINER_NAME" bash -c "source /root/.sdkman/bin/sdkman-init.sh && kotlin /app/$SCRIPT_FILE"
