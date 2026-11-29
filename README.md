# DRF-проект: Курсы и Уроки

## Описание проекта
Учебный проект на Django REST Framework (DRF). 
Включает в себя:
- Управление курсами и уроками (CRUD).
- Подписку на обновления курсов.
- Валидацию ссылок на YouTube.
- Интеграцию с платежной системой Stripe.
- Фоновые задачи и периодические рассылки на Celery.

## Технологии
- Python 3.11+
- Django 6.1+
- Django REST Framework
- PostgreSQL (для Docker)
- Redis (как брокер сообщений для Celery)
- Celery, Celery Beat
- Docker, Docker Compose

## 🚀 Запуск проекта через Docker (Рекомендуемый способ)

Для запуска всего проекта (Django, PostgreSQL, Redis, Celery) одной командой выполните следующие шаги:

1. **Установите Docker Desktop** (если он еще не установлен).
2. **Создайте файл `.env`** в корне проекта (рядом с `manage.py`) и заполните его по примеру:
   ```env
   SECRET_KEY=ваш_секретный_ключ_django
   DEBUG=True
   
   DB_NAME=drf_project_db
   DB_USER=postgres
   DB_PASSWORD=postgres
   DB_HOST=db
   DB_PORT=5432
   
   CELERY_BROKER_URL=redis://redis:6379/0
   CELERY_RESULT_BACKEND=redis://redis:6379/0
   
## 🖥️ Развертывание на сервере (Ubuntu)

Инструкция по развертыванию проекта на удаленном сервере (VPS) под управлением Ubuntu с использованием Gunicorn и Nginx.

### 1. Подготовка сервера
Подключитесь к серверу по SSH (замените `путь_к_ключу` и `IP_СЕРВЕРА` на свои данные):
```bash
ssh -i путь_к_ключу yc-user@IP_СЕРВЕРА
```
### 1. Обновите систему и установите необходимые пакеты

Подключитесь к серверу по SSH и выполните обновление системы, а также установку всех необходимых пакетов (Python, Nginx, Git, PostgreSQL и Redis):

```bash
sudo apt update && sudo apt upgrade -y
sudo apt install python3-pip python3-venv nginx git postgresql redis-server -y
```
### 2. Настройка базы данных PostgreSQL

Зайдите в консоль PostgreSQL:
```bash
sudo -u postgres psql
```
Создайте базу данных и пользователя (замените `ваш_пароль` на надежный пароль):

```sql
CREATE DATABASE drf_db;
CREATE USER drf_user WITH PASSWORD 'ваш_пароль';
ALTER ROLE drf_user SET client_encoding TO 'utf8';
ALTER ROLE drf_user SET default_transaction_isolation TO 'read committed';
ALTER ROLE drf_user SET timezone TO 'UTC';
GRANT ALL PRIVILEGES ON DATABASE drf_db TO drf_user;
\q
```
### 3. Клонирование проекта и настройка окружения

Клонируйте репозиторий и перейдите в папку проекта:

```bash
cd ~
git clone https://github.com/ВашНик/ВашРепозиторий.git drf-project
cd drf-project
```
Создайте файл `.env` на сервере (используйте `.env.example` как шаблон).

В поле `DB_HOST` укажите `localhost`.
В поле `DB_NAME` — `drf_db`, `DB_USER` — `drf_user`, `DB_PASSWORD` — ваш пароль.

Выполните миграции и соберите статику:

```bash
poetry run python manage.py migrate
poetry run python manage.py collectstatic --noinput
```
### 4. Настройка Gunicorn

Создайте файл сервиса:

```bash
sudo nano /etc/systemd/system/gunicorn.service
```
Вставьте следующий код (замените `yc-user` и пути, если используете другого пользователя):

```ini
[Unit]
Description=gunicorn daemon for drf-project
After=network.target

[Service]
User=yc-user
Group=www-data
WorkingDirectory=/home/yc-user/drf-project
ExecStart=/home/yc-user/drf-project/.venv/bin/gunicorn --access-logfile - --workers 3 --bind unix:/home/yc-user/drf-project/drf-project.sock config.wsgi:application

[Install]
WantedBy=multi-user.target
```
Запустите и включите автозапуск Gunicorn:

```bash
sudo systemctl start gunicorn
sudo systemctl enable gunicorn
```
### 5. Настройка Nginx

Создайте конфигурацию сайта:

```bash
sudo nano /etc/nginx/sites-available/drf-project
```
Вставьте следующий код (замените `ВАШ_IP_АДРЕС` на IP вашего сервера):

```nginx
server {
    listen 80;
    server_name ВАШ_IP_АДРЕС;

    location = /favicon.ico { access_log off; log_not_found off; }
    
    location /static/ {
        root /home/yc-user/drf-project;
    }

    location / {
        include proxy_params;
        proxy_pass http://unix:/home/yc-user/drf-project/drf-project.sock;
    }
}
```
Активируйте конфиг и перезапустите Nginx:

```
sudo ln -s /etc/nginx/sites-available/drf-project /etc/nginx/sites-enabled/
sudo systemctl restart nginx
```
### 6. Автоматический деплой (CI/CD)

Для автоматического деплоя при пуше в ветку `develop` используется GitHub Actions (файл `.github/workflows/deploy.yml`).

В настройках репозитория (**Settings -> Secrets and variables -> Actions**) должны быть добавлены следующие секреты:

- `SSH_PRIVATE_KEY` — приватный SSH-ключ сервера.
- `SERVER_IP` — IP-адрес сервера.
- `SERVER_USER` — `yc-user`.
