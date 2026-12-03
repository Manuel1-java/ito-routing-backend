# Documentación y Pruebas de la API - ITO Routing

## Documentación Interactiva (Swagger / OpenAPI)
Con el servidor backend en ejecución, la especificación interactiva de endpoints está disponible en:
* `http://localhost:3000/api-docs`

## Colección de Pruebas en Postman
* `ito-routing.postman_collection.json`: Colección v2.1 con los endpoints de salud, autenticación (`/api/auth`), sincronización del campus (`/api/campus/sync`), reportes y eventos (`/api/eventos`), incluyendo scripts de aserción (`pm.test`).
* `ito-routing-local.postman_environment.json`: Entorno local con las variables `base_url` y `token`.

### Cómo ejecutar las pruebas
1. Abre Postman y haz clic en **Import**.
2. Selecciona ambos archivos `.json` de esta carpeta.
3. Activa el entorno **ITO Routing - Local** en la esquina superior derecha.
4. Ejecuta **3. Auth - Iniciar Sesión (Login)**; el script guardará automáticamente el `token` JWT en el entorno para autenticar las rutas protegidas.
5. Para correr toda la batería de pruebas, abre el menú de la colección y selecciona **Run collection**.
