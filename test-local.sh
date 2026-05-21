#!/bin/bash

echo "Testando Cofre Digital..."

docker build -f docker/Dockerfile -t cofre-digital-local .

docker run -d --name cofre-test \
  -p 5000:5000 \
  -e ENVIRONMENT=test \
  -e DB_HOST=test-db.local \
  -e DB_USER=test_user \
  -e DB_PASSWORD=test_password_123 \
  -e EXTERNAL_API_KEY=test_key_abcd1234 \
  cofre-digital-local

sleep 5

curl -s http://localhost:5000/
curl -s http://localhost:5000/database
curl -s http://localhost:5000/api-key

docker logs cofre-test

docker stop cofre-test
docker rm cofre-test

echo "Teste realizado"