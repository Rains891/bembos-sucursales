# Bembos · Gestión de sucursales

Evaluación de Laboratorio N.º 2 del curso **Lenguaje de Programación I** (CIBERTEC, sección T3YT, 2026).

Aplicación web en Java para registrar y listar las sucursales de Bembos a nivel nacional. Las vistas están hechas con **JSP** y Bootstrap 5, el controlador es un **Servlet**, el acceso a datos sigue el **patrón DAO** y los datos se guardan en una base **H2** en disco.

## Funcionalidad

| Ítem | Qué hace | Dónde está |
|------|----------|------------|
| 01 · Diseño con Bootstrap | Formulario «Nueva sucursal» en dos columnas en pantallas amplias (`col-md-6`) y en una columna en celulares. Cada campo tiene su etiqueta. Si hay errores, el formulario marca el campo (`is-invalid`) y conserva lo escrito. | [`formulario.jsp`](src/main/webapp/WEB-INF/formulario.jsp) |
| 02 · Registrar | `POST /sucursales` quita los espacios de los extremos y valida los campos obligatorios. El DNI debe tener 8 dígitos y se guarda como texto para conservar los ceros iniciales. El estado acepta `true` (abierta) o `false` (cerrada). Después de guardar, el servlet redirige al listado (patrón PRG). | [`SucursalesServlet.java`](src/main/java/pe/bembos/SucursalesServlet.java) |
| 03 · Listar | `GET /sucursales` muestra todas las sucursales, de la más reciente a la más antigua. Si no hay registros, lo indica y ofrece el botón «Nueva sucursal». | [`lista.jsp`](src/main/webapp/WEB-INF/lista.jsp) |
| 04 · Patrón DAO | La interfaz `SucursalDao` define `registrar(Sucursal)` y `listar()`. `JdbcSucursalDao` las implementa con JDBC, `PreparedStatement` y try-with-resources. | [`SucursalDao.java`](src/main/java/pe/bembos/SucursalDao.java), [`JdbcSucursalDao.java`](src/main/java/pe/bembos/JdbcSucursalDao.java) |

### Campos validados

| Campo | Regla |
|-------|-------|
| Nombre de la sucursal | Requerido, máximo 100 caracteres |
| Región | Requerido, máximo 80 caracteres |
| Provincia | Requerido, máximo 80 caracteres |
| Distrito | Requerido, máximo 80 caracteres |
| Dirección | Requerido, máximo 180 caracteres |
| Fecha de registro | La asigna el sistema (`CURRENT_DATE`). Si se envía una fecha en la solicitud, se ignora. |
| Gerente asignado | Requerido, máximo 100 caracteres |
| DNI del gerente | Requerido, exactamente 8 dígitos |
| Estado | `true` = abierta, `false` = cerrada |

## Script de la base de datos

El script está en [`src/main/resources/sucursales.sql`](src/main/resources/sucursales.sql). Al iniciar la aplicación, H2 abre o crea la base en disco y ejecuta el script.

```sql
CREATE TABLE IF NOT EXISTS sucursal (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL CHECK (TRIM(nombre) <> ''),
    region VARCHAR(80) NOT NULL CHECK (TRIM(region) <> ''),
    provincia VARCHAR(80) NOT NULL CHECK (TRIM(provincia) <> ''),
    distrito VARCHAR(80) NOT NULL CHECK (TRIM(distrito) <> ''),
    direccion VARCHAR(180) NOT NULL CHECK (TRIM(direccion) <> ''),
    fecha_registro DATE DEFAULT CURRENT_DATE NOT NULL,
    gerente VARCHAR(100) NOT NULL CHECK (TRIM(gerente) <> ''),
    dni CHAR(8) NOT NULL CHECK (REGEXP_LIKE(dni, '^[0-9]{8}$')),
    abierta BOOLEAN NOT NULL
);
```

Consultas que usa el DAO:

```sql
INSERT INTO sucursal (nombre, region, provincia, distrito, direccion, gerente, dni, abierta)
VALUES (?, ?, ?, ?, ?, ?, ?, ?);

SELECT id, nombre, region, provincia, distrito, direccion,
       fecha_registro, gerente, dni, abierta
FROM sucursal ORDER BY id DESC;
```

## Estructura

```
pom.xml
src/main/java/pe/bembos/
  Sucursal.java            modelo (record con getters JavaBeans para las JSP)
  SucursalDao.java         interfaz DAO
  JdbcSucursalDao.java     implementación JDBC del DAO
  SucursalesServlet.java   controlador /sucursales (GET listar, POST registrar)
src/main/resources/
  sucursales.sql           script de la base de datos
src/main/webapp/
  css/bootstrap.min.css    Bootstrap 5.3.3
  WEB-INF/formulario.jsp   vista «Nueva sucursal»
  WEB-INF/lista.jsp        vista «Listado de sucursales»
  WEB-INF/web.xml
```

## Cómo ejecutar

Requisitos: Java 17 o posterior, Apache Tomcat 9 y Maven (solo para compilar).

1. Compila el proyecto en la carpeta que contiene `pom.xml`:
   ```
   mvn package
   ```
   Maven genera `target/bembos.war`. También puedes descargar `bembos.war` desde la sección **Releases** del repositorio.
2. Copia `bembos.war` a la carpeta `webapps` de Tomcat e inicia el servidor.
3. Abre <http://localhost:8080/bembos/sucursales> y selecciona «Nueva sucursal».

La base se crea en `data/bembos` dentro del directorio de la instancia de Tomcat (`catalina.base`).

## Pruebas realizadas

Las pruebas se hicieron en Tomcat 9 con una base H2 de prueba y datos ficticios.

| Prueba | Resultado observado |
|--------|---------------------|
| Listado inicial | La página mostró «Aún no hay sucursales registradas». |
| Ocho campos obligatorios | Se envió un espacio en cada campo por separado. Las ocho solicitudes se rechazaron (HTTP 400) y el listado siguió vacío. |
| Formato y longitud | Se rechazaron un DNI de siete dígitos, un DNI con una letra, un estado fuera de las opciones y un nombre de 101 caracteres. |
| Registro de Miraflores | Se guardó Bembos Miraflores, en Lima, con dirección Av. Ejemplo 120, gerente Ana Torres, DNI 01234567 y estado Abierta. El listado conservó el cero inicial. |
| Fecha del sistema | Se envió 1900-01-01 como fecha. El listado mostró la fecha del sistema. |
| Segunda sucursal | Bembos San Miguel, con estado Cerrada, apareció antes de Bembos Miraflores. |
