# drf-project

Учебный API на Django REST Framework: курсы, материалы, платежи и пользователи.

## Стек

- Python 3.x
- Django + Django REST Framework
- PostgreSQL (в dev-режиме допускается SQLite)
- Poetry

## Что умеет

- REST API курсов и материалов: CRUD, права доступа
- API платежей: `PaymentViewSet` + DRF router
- Регистрация и авторизация пользователей
- Админка Django для управления данными

## Структура

```
config/      — настройки проекта и маршрутизация
materials/   — курсы и материалы (модели, сериализаторы, вьюхи)
users/       — пользователи и платежи
manage.py
```

## Запуск

```bash
git clone https://github.com/MarinaStepanenko/drf-project.git
cd drf-project
poetry install
python manage.py migrate
python manage.py runserver
```

API будет доступно по адресу `http://127.0.0.1:8000/api/`, админка — `/admin/`.
