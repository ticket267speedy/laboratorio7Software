docker build -t app-productos .
docker run -d -p 6001:6001 --name app02 app-productos