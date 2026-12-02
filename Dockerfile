FROM python:3.12-slim
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1
WORKDIR /tmp
COPY LogShield.zip /tmp/LogShield.zip
RUN python -c "from zipfile import ZipFile; ZipFile('/tmp/LogShield.zip').extractall('/app')" && rm /tmp/LogShield.zip
WORKDIR /app/LogShield/backend
RUN pip install --no-cache-dir -r requirements.txt
EXPOSE 10000
CMD ["sh", "-c", "gunicorn app:app --bind 0.0.0.0:${PORT:-10000}"]
