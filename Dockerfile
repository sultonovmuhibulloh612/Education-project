FROM python:3.12.0-slim


ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Установить системные зависимости
RUN apt-get update && apt-get install -y \
    build-essential \
    libpq-dev \
    netcat-openbsd \
    && rm -rf /var/lib/apt/lists/*

# Задать рабочий каталог
WORKDIR /code

RUN pip install --upgrade pip


COPY requirements.txt /code/
RUN pip install -r requirements.txt


COPY . /code/


COPY docker/django/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]