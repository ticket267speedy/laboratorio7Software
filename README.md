# Sistema distribuido con Spring Boot, PostgreSQL y Nginx

## Comando para correr el balanceador con Docker Compose (PowerShell)
```
docker-compose up --build
```

## Requisitos
- Docker y Docker Compose instalados
- Puertos disponibles: `5432`, `7000`

## Servicios
- `postgres-db`: Base de datos PostgreSQL, inicializada con `init.sql`
- `app01`: Aplicación Clientes (Spring Boot) puerto interno `5001`
- `app02`: Aplicación Productos (Spring Boot) puerto interno `6001`
- `app03`: Aplicación Proveedores (Spring Boot) puerto interno `7001`
- `nginx-lb`: Gateway/Load Balancer en `7000`

## Estructura
- `app-clientes/`, `app-productos/`, `app-proveedores/`: código de las apps y Dockerfiles
- `balanceador-nginx/nginx.conf`: configuración de Nginx
- `init.sql`: creación de tablas y carga de datos iniciales
- `docker-compose.yml`: orquestación de servicios

## Ejecución
1. Construir y levantar todo:
   ```
   docker-compose up --build
   ```
2. Acceso por gateway:
   - `http://localhost:7000/clientes`
   - `http://localhost:7000/productos`
   - `http://localhost:7000/proveedores`

## Notas
- Las apps están configuradas para conectarse a `postgres-db:5432/sistema_distribuido`.
- Nginx reescribe los prefijos `/clientes`, `/productos`, `/proveedores` hacia las rutas raíz de cada app.
- Para detener:
  ```
  docker-compose down
  ```