# Inventario del centro — Spring Boot + MySQL

Aplicación web para consultar conjuntamente las 15 tablas del esquema MySQL proporcionado. El backend usa Spring Boot + `JdbcTemplate`; el frontend se sirve desde el propio Spring Boot, por lo que no hace falta configurar CORS ni levantar otro servidor web.

## 1. Crear el proyecto en IntelliJ IDEA

En **New Project → Spring Boot** (o en https://start.spring.io) selecciona:

- Project: Maven
- Language: Java
- Spring Boot: 4.2.0
- JDK: 25
- Group: `es.salvador.gadea`
- Artifact: `inventario`
- Packaging: Jar

Añade estas dependencias (son las del `pom.xml` incluido):
1. **Spring Web** — endpoints REST y servidor web.
2. **JDBC API** — consultas SQL con `JdbcTemplate`.
3. **MySQL Driver** — conexión con MySQL.
4. **Validation** — validaciones para futuras ampliaciones.

No necesitas Spring Data JPA: el servicio consulta las tablas con SQL directo, que encaja mejor con este esquema de 15 tablas heterogéneas.

## 2. Abrir y ejecutar

La forma más sencilla: descomprime el ZIP y abre la carpeta `inventario-springboot` en IntelliJ como proyecto Maven. Deja que Maven descargue dependencias.

1. Inicia MySQL.
2. Ejecuta `database` en MySQL Workbench.
3. Importa los datos de los Excel/ODS en las tablas. El SQL crea estructura, no contiene los registros.
4. Configura conexión:
   - Usuario por defecto: `root`
   - Contraseña por defecto: vacía
   - Base de datos: `inventario`

   Mejor configura variables de entorno en la configuración Run de IntelliJ:
   - `DB_URL=jdbc:mysql://localhost:33006/inventario?useSSL=false&serverTimezone=Europe/Madrid&allowPublicKeyRetrieval=true`
   - `DB_USER=root`
   - `DB_PASSWORD=dbrootpass`

5. Ejecuta `InventarioApplication`.
6. Abre `http://localhost:8080`.

## 3. Qué incluye

- Búsqueda por descripción, número de serie/ISBN, observaciones, departamento y nombre de archivo.
- Filtros combinables de departamento, procedencia y ubicación, cargados desde MySQL.
- Paginación de resultados.
- Estadísticas por departamento y procedencia.
- Exportación CSV de los resultados filtrados.
- Interfaz responsive HTML/CSS/JavaScript.

## 4. Endpoints

- `GET /api/inventario?q=&departamento=&procedencia=&ubicacion=&page=0&size=25`
- `GET /api/inventario/filtros`
- `GET /api/inventario/estadisticas`
- `GET /api/inventario/exportar?q=&departamento=&procedencia=&ubicacion=`

## 5. Estructura

```text
src/main/java/es/salvadorgadea/inventario/
  InventarioApplication.java
  controller/InventarioController.java
  service/InventarioService.java
src/main/resources/
  application.properties
  static/index.html
  static/css/styles.css
  static/js/app.js
database/
  schema.sql
```

## 6. Comprobaciones y límites importantes

- El esquema mantiene una tabla por fichero, como el SQL que facilitaste. El servicio hace un `UNION ALL` de esas tablas para mostrarlas como un único inventario.
- Se han normalizado en la consulta las columnas opcionales `hoja_origen` y `columna_extra_8/9`. Las columnas especiales `readme_*` del primer fichero se conservan en MySQL, aunque no se muestran en la tabla web.
- `UNION ALL` no elimina duplicados: esto evita borrar materiales que puedan aparecer legítimamente en más de un inventario. La detección y corrección de duplicados debe hacerse durante la validación/importación.
- El esquema declara `unidades` como texto (`VARCHAR(120)`). Por eso esta versión lo muestra, pero no calcula sumas fiables de unidades. Para estadísticas de unidades habría que limpiar y convertir esos valores a un tipo numérico.
- No se incluye importador automático de Excel/ODS, login ni edición/borrado de materiales. El reto exige centralizar y consultar; el importador es un bloque adicional que debe probarse con los ficheros originales.
- Revisa que el nombre de cada tabla en MySQL coincide exactamente con los 15 nombres definidos en `InventarioService`.
- La primera consulta puede tardar algo más si las tablas tienen muchos registros. Para una versión de producción, añade índices en departamento, procedencia, ubicación y num_serie_isbn, y considera una tabla consolidada.

## 7. Prueba rápida

Con la aplicación iniciada, abre `http://localhost:8080/api/inventario/estadisticas`. Si devuelve JSON, Spring Boot ha conectado con MySQL. Después abre la página principal.

Si aparece `Table ... doesn't exist`, falta crear/importar alguna de las 15 tablas o el nombre no coincide. Si aparece `Access denied`, revisa usuario y contraseña.
