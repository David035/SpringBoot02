# 🚀 CRUD con Spring Boot - Guía de Instalación y Uso

## ⚠️ REQUISITO IMPORTANTE: Actualizar Java

**Tu sistema tiene Java 6 instalado**, que es muy antiguo y **NO es compatible** con Spring Boot. Necesitas descargar e instalar una versión más reciente.

### Opción 1: Descargar Eclipse Temurin (Recomendado)
1. Ve a: https://adoptium.net/
2. Descarga **Java 17 LTS** (o mínimo Java 11)
3. Sigue las instrucciones de instalación
4. Verifica que esté correctamente instalado:
```bash
java -version
```

### Opción 2: Descargar Oracle JDK
1. Ve a: https://www.oracle.com/java/technologies/downloads/
2. Descarga Java 17 o 21
3. Instala siguiendo las instrucciones

---

## 📦 Estructura del Proyecto Generado

Se han creado los siguientes archivos y carpetas:

### Archivos de Configuración
- **build.gradle** - Configuración del proyecto Gradle con todas las dependencias
- **application.properties** - Configuración por defecto con H2
- **application-dev.properties** - Configuración con MySQL para el perfil `dev`
- **database.sql** - Script SQL para crear la base de datos y tablas

### Clases Java Creadas
#### Entidades (Model)
- `model/Usuario.java` - Entidad JPA que representa un usuario

#### Repositorio (Data Access)
- `repository/UsuarioRepository.java` - Interfaz JpaRepository para acceder a la base de datos

#### Servicio (Lógica de Negocio)
- `service/UsuarioService.java` - Lógica de negocio del CRUD

#### Controladores (API REST)
- `controller/UsuarioController.java` - API REST con 7 endpoints
- `controller/HomeController.java` - Controlador para servir la página HTML

#### Excepciones
- `exception/UsuarioNotFoundException.java` - Excepción personalizada
- `exception/GlobalExceptionHandler.java` - Manejador global de excepciones

#### Configuración
- `config/CorsConfig.java` - Configuración de CORS

#### DTOs
- `dto/UsuarioDTO.java` - Objeto de transferencia de datos

#### Vistas
- `templates/index.html` - Página HTML con interfaz gráfica para probar la API

---

## 🔧 Pasos para Ejecutar

### 1. Instalar/Actualizar Java
```bash
# Descarga desde: https://adoptium.net/
# O desde: https://www.oracle.com/java/technologies/downloads/
```

### 2. Ejecutar sin MySQL (modo por defecto)
No necesitas crear ninguna base de datos: la aplicación arranca con H2 por defecto.

### 3. Usar MySQL con el perfil `dev`
Si quieres usar MySQL, crea la base de datos con:
```bash
mysql -u root -p < database.sql
```

Y arranca la aplicación con el perfil `dev`:
```bash
cd D:\SpringBoot\DAM02Exercici02
.\gradlew bootRun --args="--spring.profiles.active=dev"
```

Si hace falta, ajusta las credenciales en `src/main/resources/application-dev.properties`:
```properties
spring.datasource.url=jdbc:mysql://localhost:3306/dam02_crud
spring.datasource.username=root
spring.datasource.password=  # Escribe tu contraseña si tienes
```

### 4. Compilar el Proyecto
```bash
cd D:\SpringBoot\DAM02Exercici02
.\gradlew clean build
```

### 5. Ejecutar la Aplicación
```bash
.\gradlew bootRun
```

La aplicación estará disponible en:
- **URL Base**: http://localhost:8081
- **Interfaz Gráfica**: http://localhost:8081/
- **API REST**: http://localhost:8081/api/usuarios

---

## 📡 Endpoints de la API REST

### Base URL
```
http://localhost:8081/api/usuarios
```

| Método | Endpoint | Descripción |
|--------|----------|-------------|
| **POST** | `/api/usuarios` | Crear un nuevo usuario |
| **GET** | `/api/usuarios` | Obtener todos los usuarios |
| **GET** | `/api/usuarios/{id}` | Obtener usuario por ID |
| **GET** | `/api/usuarios/email/{email}` | Obtener usuario por email |
| **PUT** | `/api/usuarios/{id}` | Actualizar un usuario |
| **DELETE** | `/api/usuarios/{id}` | Eliminar un usuario |
| **DELETE** | `/api/usuarios` | Eliminar todos los usuarios |

---

## 📝 Ejemplo de JSON para Crear/Actualizar Usuario

### Crear (POST)
```json
{
  "nombre": "Juan García",
  "email": "juan@example.com",
  "telefono": "123456789",
  "direccion": "Calle Principal 123",
  "activo": true
}
```

### Respuesta (201 Created)
```json
{
  "id": 1,
  "nombre": "Juan García",
  "email": "juan@example.com",
  "telefono": "123456789",
  "direccion": "Calle Principal 123",
  "activo": true
}
```

---

## 🌐 Usar la Interfaz Gráfica

1. Abre el navegador
2. Ve a: http://localhost:8081/
3. Usa los formularios para:
   - ✅ Crear usuarios
   - 📋 Listar todos los usuarios
   - 🔍 Buscar por ID o email
   - ✏️ Actualizar usuarios
   - 🗑️ Eliminar usuarios

---

## 🧪 Probar con cURL

```bash
# Crear usuario
curl -X POST http://localhost:8081/api/usuarios ^
  -H "Content-Type: application/json" ^
  -d "{\"nombre\":\"Test\",\"email\":\"test@example.com\",\"telefono\":\"123456789\",\"direccion\":\"Calle Test\",\"activo\":true}"

# Obtener todos
curl http://localhost:8081/api/usuarios

# Obtener por ID
curl http://localhost:8081/api/usuarios/1

# Actualizar
curl -X PUT http://localhost:8081/api/usuarios/1 ^
  -H "Content-Type: application/json" ^
  -d "{\"nombre\":\"Updated\"}"

# Eliminar
curl -X DELETE http://localhost:8081/api/usuarios/1
```

---

## 🧩 Probar con Postman

1. Descarga [Postman](https://www.postman.com/downloads/)
2. Crea una nueva colección
3. Configura los endpoints según la tabla anterior
4. Usa el JSON de ejemplo para crear/actualizar

---

## 📚 Tecnologías Utilizadas

- **Spring Boot 3.4.6** - Framework principal
- **Spring Data JPA** - Acceso a datos
- **H2** - Base de datos por defecto
- **MySQL** - Base de datos para el perfil `dev`
- **Lombok** - Reducir código boilerplate
- **Gradle** - Build tool
- **Java** - Lenguaje de programación
- **HTML5/CSS3/JavaScript** - Interfaz gráfica

---

## 🐛 Solución de Problemas

### Error: "Cannot connect to MySQL"
- Verifica que MySQL esté ejecutándose
- Comprueba usuario y contraseña en `application-dev.properties`
- Asegúrate de que la base de datos `dam02_crud` fue creada

### Error: "Port 8081 is already in use"
Cambia el puerto en `application.properties`:
```properties
server.port=8081
```

### Error de compilación con Java
Asegúrate de tener Java 11 o superior:
```bash
java -version
```

---

## 📖 Documentación Adicional

- Spring Boot: https://spring.io/projects/spring-boot
- Spring Data JPA: https://spring.io/projects/spring-data-jpa
- MySQL: https://dev.mysql.com/doc/
- RESTful API Design: https://restfulapi.net/

---

## ✅ Checklist de Instalación

- [ ] Descargado e instalado Java 11+ (Verificado con `java -version`)
- [ ] Instalado MySQL 8.0+ si vas a usar el perfil `dev` (Verificado con `mysql --version`)
- [ ] Creada la base de datos ejecutando `database.sql` si vas a usar MySQL
- [ ] Actualizado `application-dev.properties` con credenciales MySQL si es necesario
- [ ] Compilado el proyecto con `.\gradlew clean build`
- [ ] Iniciada la aplicación con `.\gradlew bootRun`
- [ ] Accedido a http://localhost:8081/ en el navegador

---

## 🎉 ¡Listo!

Una vez que todo esté configurado, tendrás un CRUD funcional con:
- ✅ Base de datos H2 por defecto
- ✅ Base de datos MySQL con el perfil `dev`
- ✅ API REST con 7 operaciones
- ✅ Interfaz gráfica web
- ✅ Validaciones y manejo de errores
- ✅ Configuración CORS

**¡Disfruta desarrollando tu CRUD!** 🚀

