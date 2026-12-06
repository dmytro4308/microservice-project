# Microservice Project

Навчальний проєкт для практики DevOps CI/CD з Django, PostgreSQL, Nginx і Docker Compose.

## Стек технологій

- Python 3.11
- Django 4.2+
- PostgreSQL 15
- Nginx
- Docker і Docker Compose

## Структура проєкту

```text
microservice-project/
├── Dockerfile              # Docker-образ для Django-додатку
├── docker-compose.yml      # Запуск Django, PostgreSQL і Nginx
├── manage.py               # Управління Django-застосунком
├── requirements.txt        # Python-залежності
├── config/                 # Налаштування Django-проєкту
├── nginx/nginx.conf        # Конфігурація reverse proxy
└── README.md
```

## Архітектура

```text
Клієнт -> Nginx:80 -> Django:8000 -> PostgreSQL:5432
```

- **Django** обробляє веб-запити на порту `8000`.
- **Nginx** приймає зовнішні запити на порту `80` і перенаправляє їх до Django.
- **PostgreSQL** зберігає дані у Docker-томі `postgres_data`.

## Вимоги

Для запуску проєкту потрібно встановити:

- Docker
- Docker Compose

## Запуск

Створіть і запустіть усі контейнери:

```bash
docker compose up --build
```

Додаток буде доступний за адресою:

- веб-сайт: <http://localhost>
- панель адміністратора Django: <http://localhost/admin>

Щоб запустити контейнери у фоновому режимі:

```bash
docker compose up -d --build
```

## Ініціалізація бази даних

Застосуйте міграції Django:

```bash
docker compose exec web python manage.py migrate
```

За потреби створіть користувача адміністратора:

```bash
docker compose exec web python manage.py createsuperuser
```

## Керування контейнерами

Переглянути статус контейнерів:

```bash
docker compose ps
```

Переглянути журнали:

```bash
docker compose logs -f
```

Зупинити контейнери:

```bash
docker compose down
```

Зупинити контейнери та видалити дані PostgreSQL:

```bash
docker compose down -v
```

## Параметри бази даних

Docker Compose налаштовує PostgreSQL із такими параметрами:

- база даних: `mydb`
- користувач: `myuser`
- пароль: `mypassword`
- хост всередині Docker мережі: `db`
- порт: `5432`

> Не використовуйте наведені облікові дані у production-середовищі.