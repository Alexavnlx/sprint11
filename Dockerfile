# 1. Используем официальный Go образ на Alpine
FROM golang:1.22-alpine

# 2. Устанавливаем рабочую директорию
WORKDIR /app

# 3. Устанавливаем зависимости системы для SQLite
RUN apk add --no-cache bash git

# 4. Копируем файлы модуля для загрузки зависимостей
COPY go.mod go.sum ./

# 5. Загружаем зависимости
RUN go mod download

# 6. Копируем весь проект в контейнер
COPY . .

# 7. Сборка приложения
RUN go build -o tracker .

# 8. Открываем порт для приложения
EXPOSE 8080

# 9. Команда запуска
CMD ["./tracker"]
