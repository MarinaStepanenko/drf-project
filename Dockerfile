FROM python:3.12-slim

# Устанавливаем системные зависимости для PostgreSQL (на всякий случай)
RUN apt-get update && apt-get install -y libpq-dev gcc && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Устанавливаем Poetry
RUN pip install poetry

# Копируем только файлы зависимостей
COPY pyproject.toml poetry.lock ./

# Устанавливаем зависимости (без создания виртуального окружения)
RUN poetry config virtualenvs.create false && poetry install --no-interaction --no-ansi --no-root

# Копируем весь проект
COPY . .

EXPOSE 8000

CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]