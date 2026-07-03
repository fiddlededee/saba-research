FROM ubuntu:24.04

# 1. Установка Java, утилит и ЛОКАЛЕЙ (для поддержки кириллицы и эмодзи)
RUN apt-get update && \
    apt-get install -y curl unzip zip openjdk-21-jdk locales && \
    locale-gen en_US.UTF-8 && \
    rm -rf /var/lib/apt/lists/*

# 2. Настройка переменных окружения для UTF-8
ENV LANG=en_US.UTF-8
ENV LANGUAGE=en_US:en
ENV LC_ALL=en_US.UTF-8

# Установка SDKMAN
RUN curl -s "https://get.sdkman.io" | bash
ENV SDKMAN_DIR="/root/.sdkman"

# Инициализация SDKMAN для всех будущих bash-сессий
RUN echo 'source "/root/.sdkman/bin/sdkman-init.sh"' >> /root/.bashrc

# Установка нужной версии Kotlin
RUN bash -c "source $SDKMAN_DIR/bin/sdkman-init.sh && sdk install kotlin 2.3.21"

WORKDIR /app

# Контейнер живет вечно
CMD ["tail", "-f", "/dev/null"]
