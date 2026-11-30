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
- Nginx (как reverse-proxy)
- Gunicorn (как WSGI-сервер)
- Docker, Docker Compose

## 🚀 Запуск проекта через Docker (Рекомендуемый способ)

Для запуска всего проекта (Django, PostgreSQL, Redis, Celery, Nginx) одной командой выполните следующие шаги:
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
   ```
3. **Запустите контейнеры**:
   ```bash
   docker compose up -d --build
   ```
4. **Проект будет доступен по адресу:**
- API документация (Swagger): http://localhost/api/docs/

- Админка: http://localhost/admin/
   
## 🖥️ Развертывание на сервере (Ubuntu) через CI/CD

Инструкция по настройке удаленного сервера и автоматическому деплою через GitHub Actions.

### 1. Подготовка сервера
Подключитесь к серверу по SSH:
```bash
ssh -i путь_к_ключу stepa@IP_СЕРВЕРА
```
Обновите систему и установите **Docker** и **Docker Compose** (это единственное, что нужно на сервере):

```bash
sudo apt update && sudo apt upgrade -y
sudo apt install docker.io docker-compose -y
sudo systemctl enable docker
sudo systemctl start docker
```
### 2. Клонирование проекта

Клонируйте репозиторий на сервер:

```bash
cd ~
git clone https://github.com/ВашНик/ВашРепозиторий.git drf-project
cd drf-project
```
Создайте файл `.env` на сервере (используйте `.env.example` как шаблон). Убедитесь, что в нём указаны правильные пароли для базы данных.

### 3. Настройка GitHub Actions (CI/CD)

Для автоматического деплоя при пуше в ветку `develop` используется GitHub Actions (файл `.github/workflows/deploy.yml`).

В настройках репозитория (**Settings -> Secrets and variables -> Actions**) добавьте следующие секреты:

- `SSH_PRIVATE_KEY` — приватный SSH-ключ сервера.
- `SERVER_IP` — IP-адрес сервера.
- `SERVER_USER` — `stepa`.

**Как это работает:** при каждом пуше в ветку `develop` GitHub Actions запускает тесты. Если они проходят успешно, workflow заходит на ваш сервер по SSH и выполняет команду `docker compose up -d --build`, обновляя проект.