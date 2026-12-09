#!/bin/sh
# Si un paso falla, el contenedor se detiene en lugar de seguir a medias
set -e

python manage.py migrate --noinput

# exec: gunicorn pasa a ser el proceso principal y recibe las señales de apagado
exec gunicorn core.wsgi:application --bind 0.0.0.0:8000 --workers 2
