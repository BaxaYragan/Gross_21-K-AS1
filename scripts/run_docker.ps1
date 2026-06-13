# Скрипт для сборки и запуска Docker контейнера
Write-Host "Сборка Docker образа..." -ForegroundColor Cyan

# Собираем образ
docker build -t gross-fastapi ./app

# Останавливаем и удаляем старый контейнер, если есть
docker stop gross-app 2>$null
docker rm gross-app 2>$null

# Запускаем новый контейнер
docker run -d -p 8000:8000 --name gross-app gross-fastapi

Write-Host " Сервис запущен на http://localhost:8000" -ForegroundColor Green
Write-Host "Для остановки выполните: docker stop gross-app && docker rm gross-app" -ForegroundColor Yellow
