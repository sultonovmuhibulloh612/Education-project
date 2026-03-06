#!/bin/sh

echo "Waiting for postgres..."

while ! nc -z $POSTGRES_HOST 5432; do
  sleep 1
done

echo "PostgreSQL started"
set -e

# Функция очистки
cleanup_socket() {
    echo "Очистка сокета..."
    rm -f /code/educa/daphne.sock
    rm -f /code/educa/daphne.sock.lock
    rm -f /code/educa/uwsgi_app.sock
}

# Регистрируем очистку при выходе
trap cleanup_socket EXIT SIGTERM SIGINT SIGQUIT SIGHUP

# Удаляем старый сокет при запуске
cleanup_socket


python manage.py migrate --noinput
python manage.py collectstatic --noinput
exec "$@"