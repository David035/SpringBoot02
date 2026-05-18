# CRUD con Spring Boot y API REST

Este proyecto implementa un CRUD completo (Create, Read, Update, Delete) utilizando Spring Boot, Spring Data JPA y una base H2 por defecto. El perfil `dev` usa MySQL.

## Requisitos Previos

- Java 17 o superior
- MySQL 8.0 o superior (solo si quieres usar el perfil `dev`)
- Gradle 8.0 o superior
- IDE (IntelliJ IDEA, Eclipse, VS Code)

## Configuración de la Base de Datos

1. Para arrancar sin depender de MySQL, no hace falta crear ninguna base: por defecto se usa H2.

2. Si quieres usar MySQL, abre MySQL y ejecuta el script SQL:
```bash
mysql -u root -p < database.sql
```

O ejecutar manualmente las sentencias SQL del archivo `database.sql`.

3. Para usar MySQL, activa el perfil `dev` y, si hace falta, ajusta las credenciales en `src/main/resources/application-dev.properties`:
```properties
spring.datasource.username=root
spring.datasource.password=tuContrasenya
```

## Compilación y Ejecución

1. Compilar el proyecto:
```bash
./gradlew clean build
```

2. Ejecutar la aplicación:
```bash
./gradlew bootRun
```

La aplicación se ejecutará en `http://localhost:8081`

Para usar MySQL en lugar de H2:
```bash
./gradlew bootRun --args="--spring.profiles.active=dev"
```

## Endpoints de la API REST

### Base URL
```
http://localhost:8081/api/usuarios
```

### 1. Crear un nuevo usuario (POST)
```http
POST /api/usuarios
Content-Type: application/json

{
  "nombre": "Nombre del usuario",
  "email": "email@example.com",
  "telefono": "123456789",
  "direccion": "Calle Principal 123",
  "activo": true
}

Response: 201 Created
{
  "id": 1,
  "nombre": "Nombre del usuario",
  "email": "email@example.com",
  "telefono": "123456789",
  "direccion": "Calle Principal 123",
  "activo": true
}
```

### 2. Obtener todos los usuarios (GET)
```http
GET /api/usuarios

Response: 200 OK
[
  {
    "id": 1,
    "nombre": "Juan García",
    "email": "juan@example.com",
    "telefono": "123456789",
    "direccion": "Calle Principal 123",
    "activo": true
  },
  {
    "id": 2,
    "nombre": "María López",
    "email": "maria@example.com",
    "telefono": "987654321",
    "direccion": "Avenida Secundaria 456",
    "activo": true
  }
]
```

### 3. Obtener usuario por ID (GET)
```http
GET /api/usuarios/{id}

Example: GET /api/usuarios/1

Response: 200 OK
{
  "id": 1,
  "nombre": "Juan García",
  "email": "juan@example.com",
  "telefono": "123456789",
  "direccion": "Calle Principal 123",
  "activo": true
}
```

### 4. Obtener usuario por Email (GET)
```http
GET /api/usuarios/email/{email}

Example: GET /api/usuarios/email/juan@example.com

Response: 200 OK
{
  "id": 1,
  "nombre": "Juan García",
  "email": "juan@example.com",
  "telefono": "123456789",
  "direccion": "Calle Principal 123",
  "activo": true
}
```

### 5. Actualizar un usuario (PUT)
```http
PUT /api/usuarios/{id}
Content-Type: application/json

Example: PUT /api/usuarios/1

{
  "nombre": "Juan García Actualizado",
  "email": "juan.nuevo@example.com",
  "telefono": "111222333",
  "direccion": "Nueva dirección 999",
  "activo": true
}

Response: 200 OK
{
  "id": 1,
  "nombre": "Juan García Actualizado",
  "email": "juan.nuevo@example.com",
  "telefono": "111222333",
  "direccion": "Nueva dirección 999",
  "activo": true
}
```

### 6. Eliminar un usuario (DELETE)
```http
DELETE /api/usuarios/{id}

Example: DELETE /api/usuarios/1

Response: 200 OK
"Usuario eliminado correctamente"
```

### 7. Eliminar todos los usuarios (DELETE)
```http
DELETE /api/usuarios

Response: 200 OK
"Todos los usuarios han sido eliminados"
```

## Códigos de Respuesta HTTP

- **200 OK**: La solicitud fue exitosa
- **201 Created**: El recurso fue creado exitosamente
- **404 Not Found**: El recurso no fue encontrado
- **500 Internal Server Error**: Error del servidor

## Estructura del Proyecto

```
src/
├── main/
│   ├── java/
│   │   └── com/
│   │       └── example/
│   │           └── dam02exercici02/
│   │               ├── controller/
│   │               │   └── UsuarioController.java
│   │               ├── model/
│   │               │   └── Usuario.java
│   │               ├── repository/
│   │               │   └── UsuarioRepository.java
│   │               ├── service/
│   │               │   └── UsuarioService.java
│   │               └── Dam02Exercici02Application.java
│   └── resources/
│       └── application.properties
└── test/
```

## Ejemplo de Uso con cURL

```bash
# Crear un nuevo usuario
curl -X POST http://localhost:8081/api/usuarios \
  -H "Content-Type: application/json" \
  -d '{"nombre":"Test User","email":"test@example.com","telefono":"999888777","direccion":"Calle Test","activo":true}'

# Obtener todos los usuarios
curl -X GET http://localhost:8081/api/usuarios

# Obtener usuario por ID
curl -X GET http://localhost:8081/api/usuarios/1

# Actualizar usuario
curl -X PUT http://localhost:8081/api/usuarios/1 \
  -H "Content-Type: application/json" \
  -d '{"nombre":"Updated User","email":"updated@example.com"}'

# Eliminar usuario
curl -X DELETE http://localhost:8081/api/usuarios/1
```

## Ejemplo de Uso con Postman

1. Instala Postman desde https://www.postman.com/downloads/
2. Crea una nueva colección
3. Configura los endpoints según las especificaciones anteriores
4. Prueba cada endpoint

## Dependencias

- Spring Boot 4.0.6
- Spring Data JPA
- MySQL Connector
- Lombok
- JUnit para testing

## Notas Importantes

- El email debe ser único para cada usuario
- El campo 'nombre' es obligatorio
- El campo 'activo' por defecto es true
- La contraseña de MySQL en `application.properties` actualmente está vacía (usuario root sin contraseña)
- Cambiar la contraseña según tu configuración de MySQL

## Posibles Mejoras Futuras

- Agregar validaciones de entrada más robustas
- Implementar paginación
- Agregar autenticación y autorización
- Implementar excepciones personalizadas
- Agregar logging
- Crear tests unitarios e integración
- Agregar documentación con Swagger/OpenAPI
- Implementar caché

