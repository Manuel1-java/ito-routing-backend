# Base de Datos - ITO Routing

## Contenido
* `ito_routing_dump.sql`: Respaldo completo con la estructura de tablas (usuarios, roles, nodos, aristas, edificios y aulas) y registros iniciales del campus.

## Restauración del Dump

### PostgreSQL
    createdb -U postgres ito_routing
    psql -U postgres -d ito_routing -f ito_routing_dump.sql

### MySQL / MariaDB
    mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS ito_routing;"
    mysql -u root -p ito_routing < ito_routing_dump.sql
