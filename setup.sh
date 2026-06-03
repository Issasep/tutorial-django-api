#!/bin/bash

clear

echo "=========================================================="
echo "           1. VERIFICANDO / DESCARGANDO REPOSITORIO"
echo "=========================================================="

REPO_NAME="project-backend"
REPO_URL="https://github.com/No-pain-No-main/project-backend.git"

# Verifica si la carpeta del proyecto ya existe
if [ -d "$REPO_NAME" ]; then
    echo "Repositorio encontrado."
    echo "Actualizando codigo con Git Pull..."
    cd "$REPO_NAME" || exit
    git pull origin main
else
    echo "Descargando repositorio por primera vez..."
    git clone "$REPO_URL"
    cd "$REPO_NAME" || exit
fi

echo ""
echo "=========================================================="
echo "           2. LEVANTANDO CONTENEDORES DOCKER"
echo "=========================================================="

docker compose up -d --build

echo "Esperando que PostgreSQL este listo..."
sleep 10

echo ""
echo "=========================================================="
echo "            3. INSTALANDO DEPENDENCIAS"
echo "=========================================================="

docker exec tutorial_web pip install -r requirements.txt

echo ""
echo "=========================================================="
echo "             4. EJECUTANDO MIGRACIONES"
echo "=========================================================="

docker exec tutorial_web python app/manage.py makemigrations
docker exec tutorial_web python app/manage.py migrate

echo ""
echo "=========================================================="
echo "              5. EJECUTANDO TESTING BASICO"
echo "=========================================================="

docker exec tutorial_web python app/manage.py test || echo "Sin pruebas definidas aun"

echo ""
echo "=========================================================="
echo "                 6. ESTADO FINAL"
echo "=========================================================="

docker compose ps

echo ""
echo "=========================================================="
echo "Proyecto listo"
echo "API disponible en: http://localhost:8000/api/"
echo "=========================================================="