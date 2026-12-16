BASE DE DATOS
1. Abre MySQL Workbench o la consola de MySQL.
2. Ejecuta schema.sql.
3. Comprueba que existe la BD `inventario` y las 15 tablas.
4. Importa los datos de los Excel/ODS en las tablas correspondientes.
5. La aplicación consulta las 15 tablas como un inventario conjunto.

IMPORTANTE:
- Este proyecto no importa automáticamente los Excel/ODS. El esquema recibido solo crea las tablas.
- La columna `unidades` se conserva como VARCHAR porque así está definida en el esquema de origen.
- Comprueba recuentos por departamento y una muestra de filas contra los archivos originales antes de dar los datos por buenos.
