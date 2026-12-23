FROM python:3.15.3-alpine
ARG VERSION
ENV VERSION=$VERSION
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY app.py .
CMD ["sh", "-c", "gunicorn -w 2 -b 0.0.0.0:8000 app:app"]
