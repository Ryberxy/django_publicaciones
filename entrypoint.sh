#!/bin/bash
set -e

echo "Starting Django Publicaciones"

# Migraciones
python3 manage.py migrate --noinput

# Crear superusuario (no falla si ya existe)
python3 manage.py createsuperuser --noinput || true

# Servidor de desarrollo
exec python3 manage.py runserver 0.0.0.0:8000

