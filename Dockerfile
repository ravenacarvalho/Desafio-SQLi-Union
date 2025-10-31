FROM python:3.10-slim

ENV PYTHONUNBUFFERED=1             FLASK_APP=app.py             MYSQL_HOST=mysql             MYSQL_USER=root             MYSQL_PASSWORD=rootpassword             MYSQL_DATABASE=testdb             USER_FLAG="SD{FLAG_ADMIN_12345}"             GUEST_FLAG="SD{FLAG_GUEST_00000}"

RUN apt-get update && apt-get install -y             default-mysql-client             && apt-get clean             && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY requirements.txt /app/
RUN pip install --no-cache-dir -r requirements.txt

COPY . /app

EXPOSE 80

CMD ["waitress-serve", "--host=0.0.0.0", "--port=80", "app:app"]
