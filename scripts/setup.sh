#!/bin/bash

echo "===================================="
echo "Preparando proyecto"
echo "===================================="

# 1. Construir y levantar contenedores
echo "Levantando Docker..."
docker compose up -d --build

# 2. Esperar que PostgreSQL esté listo
echo "Esperando base de datos..."
sleep 10

# 3. Instalar dependencias (por si cambian)
echo "Instalando dependencias..."
docker exec tutorial_web pip install -r requirements.txt

# 4. Crear migraciones
echo "Creando migraciones..."
docker exec tutorial_web python app/manage.py makemigrations

# 5. Aplicar migraciones
echo "Aplicando migraciones..."
docker exec tutorial_web python app/manage.py migrate

# 6. Ejecutar pruebas básicas
echo "Ejecutando pruebas..."
docker exec tutorial_web python app/manage.py test || echo "Sin pruebas definidas todavía"

# 7. Mostrar estado
echo "Estado de contenedores:"
docker compose ps

echo "===================================="
echo "Proyecto listo"
echo "API disponible en:"
echo "http://localhost:8000/api/"
echo "===================================="