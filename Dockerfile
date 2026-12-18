FROM python:3.12.7-slim

WORKDIR /app

RUN pip install --no-cache-dir mlflow==2.19.0 "sqlalchemy<2.1"
RUN mkdir -p /app/mlruns /app/mlartifacts

EXPOSE 10000

CMD ["sh", "-c", "mlflow server --host 0.0.0.0 --port ${PORT:-10000} --backend-store-uri sqlite:////app/mlruns/mlflow.db --serve-artifacts --artifacts-destination /app/mlartifacts"]
