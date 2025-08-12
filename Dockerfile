# syntax=docker/dockerfile:1

# 1. Вказуємо синтаксис для використання нових можливостей Dockerfile
ARG APP_BINARY

# 2. Використовуємо легкий базовий образ Alpine
#FROM alpine
#FROM quay.io/projectquay/golang
FROM alpine
#FROM quay.io/quay/golang-builder:latest

# 3. Встановлюємо робочу директорію в контейнері
WORKDIR /app

# 4. Копіюємо бінарний файл у контейнер. APP_BINARY має бути директорією.
COPY ${APP_BINARY} ./ 

# 5. Надаємо виконувані права файлу, який буде запускатись (шлях до нього має бути правильним)
RUN chmod +x ./ 

# 6. Команда, яка виконується при запуску контейнера (вказується повний шлях до виконуваного файлу)
CMD ["./bin/app-linux"]
