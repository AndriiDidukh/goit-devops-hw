# Django + PostgreSQL + Nginx (Docker)

Контейнеризований Django-застосунок із PostgreSQL як базою даних та Nginx як reverse proxy.

## Запуск

```bash
cp .env.example .env
docker compose up -d --build
```

Відкрийте [http://localhost](http://localhost). Очікувана відповідь:

```json
{"status":"ok","service":"Django + PostgreSQL + Nginx"}
```

## Перевірка

```bash
docker compose ps
docker compose exec web python manage.py check --database default
docker compose logs web nginx
```

`web` запускає Django через Gunicorn, `db` — PostgreSQL 16 у volume `postgres_data`, а `nginx` доступний на порту 80 і проксіює до `web:8000`.

Для зупинки виконайте `docker compose down`. Додавання `-v` також видаляє дані PostgreSQL.
