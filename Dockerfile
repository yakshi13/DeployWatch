
FROM python:3.12-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app.py .
COPY templates/ templates/

RUN mkdir -p /app/data
ENV DEPLOYWATCH_DB=/app/data/deploywatch.db

EXPOSE 5000

CMD ["python", "app.py"]
