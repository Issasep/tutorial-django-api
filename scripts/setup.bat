@echo off

echo ====================================
echo Preparando proyecto ParCheck
echo ====================================

echo Levantando Docker...
docker compose up -d --build

echo Esperando base de datos...
timeout /t 10 /nobreak

echo Instalando dependencias...
docker exec tutorial_web pip install -r requirements.txt

echo Creando migraciones...
docker exec tutorial_web python app/manage.py makemigrations

echo Aplicando migraciones...
docker exec tutorial_web python app/manage.py migrate

echo Ejecutando pruebas...
docker exec tutorial_web python app/manage.py test

echo Estado de contenedores...
docker compose ps

echo ====================================
echo Proyecto listo
echo API: http://localhost:8000/api/
echo ====================================

pause