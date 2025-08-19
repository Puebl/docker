# Nginx Static Site (Docker)

Простой проект: Nginx отдаёт статический контент из каталога `site/`.

## Запуск

### Вариант 1: docker-compose
```bash
docker compose up -d
# открыть http://localhost:8080
```

### Вариант 2: docker run
```bash
docker run --name nginx-static -p 8080:80 -v "${PWD}/site:/usr/share/nginx/html:ro" -d nginx:alpine
```

## Остановка и очистка
```bash
docker compose down
# или
# docker stop nginx-static && docker rm nginx-static
```

## Структура
- `site/` — статические файлы (уже есть `index.html`)
- `Dockerfile` — сборка образа со статикой (опционально; можно не собирать, использовать volume)
- `docker-compose.yml` — локальный запуск
- `.dockerignore`, `.gitignore` — игноры

## Публикация в GitHub
```bash
git init
git add .
git commit -m "Nginx static site with Docker"
git branch -M main
git remote add origin https://github.com/<your-username>/<your-repo>.git
git push -u origin main
```
