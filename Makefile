.PHONY: run-local run-docker run-minikube clean test

run-local:
cd app && pip install -r requirements.txt && uvicorn main:app --reload

run-docker:
docker build -t gross-fastapi ./app
docker run -d -p 8000:8000 --name gross-app gross-fastapi

run-minikube:
minikube start --driver=docker
kubectl apply -f k8s/namespace.yaml
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml
minikube service fastapi-svc -n gross-lab

clean:
docker stop gross-app 2>/dev/null || true
docker rm gross-app 2>/dev/null || true
kubectl delete namespace gross-lab 2>/dev/null || true
minikube stop

test:
cd app && pytest test_main.py -v
