FROM ruby:3.2-alpine

# Устанавливаем необходимые пакеты
RUN apk add --no-cache \
    build-base \
    tzdata

# Создаем рабочую директорию
WORKDIR /app

# Копируем файлы зависимостей
COPY Gemfile Gemfile.lock ./

# Устанавливаем зависимости
RUN bundle install --without development test

# Копируем код приложения
COPY invite_users.rb ./

# Создаем папку для логов
RUN mkdir -p logs

# Создаем непривилегированного пользователя
RUN addgroup -g 1000 -S appuser && \
    adduser -u 1000 -S appuser -G appuser

# Меняем владельца файлов
RUN chown -R appuser:appuser /app

# Переключаемся на непривилегированного пользователя
USER appuser

# Команда по умолчанию
CMD ["ruby", "invite_users.rb"] 