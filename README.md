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