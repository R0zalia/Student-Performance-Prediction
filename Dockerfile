FROM python:3.11-slim

WORKDIR /app

COPY . /app

RUN pip install --default-timeout=1000 -r requirements_deploy.txt

RUN chmod +x start.sh

EXPOSE 8501
EXPOSE 8000

CMD ["./start.sh"]