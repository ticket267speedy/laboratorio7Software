docker build -t app-clientes .
docker run -d -p 5001:5001 --name app01 app-clientes