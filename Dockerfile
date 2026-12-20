FROM python:3.9-slim

WORKDIR /app

RUN pip install --no-cache-dir --upgrade pip setuptools wheel

COPY . .

RUN pip install --no-cache-dir -r requirements.txt || true

CMD ["python3"]