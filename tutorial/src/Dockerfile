
FROM python:3.11-slim

WORKDIR /app

# Copiar e instalar dependencias primero 
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copiar el resto del proyecto
COPY . .

EXPOSE 8000

CMD ["python", "app/manage.py", "runserver", "0.0.0.0:8000"]

