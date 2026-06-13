# Проект Gross-21-K-AS1

## Описание
REST сервис на FastAPI, упакованный в Docker, развернутый в Minikube и Yandex Cloud.

## Автор
**Gross** | Группа: 21-K-AS1

## Быстрый старт

### 1. Локальный запуск
```powershell
cd app
pip install -r requirements.txt
uvicorn main:app --reload
docker build -t gross-fastapi ./app
docker run -p 8000:8000 gross-fastapi
minikube start
kubectl apply -f k8s/namespace.yaml
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml
minikube service fastapi-svc -n gross-lab
curl http://localhost:8000
curl http://localhost:8000/health
curl http://localhost:8000/info
