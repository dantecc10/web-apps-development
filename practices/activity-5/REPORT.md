# REPORTE — Acceso a bases de datos con ADO y MySQL

## 1. Datos de la actividad

- Materia: Desarrollo de Aplicaciones Web
- Actividad: Práctica 5 — Conexión a MySQL mediante ADO desde ASP Clásico
- Alumno: Dante Castelán Carpinteyro
- Fecha: 19 de junio de 2026

## 2. Objetivo

Implementar una página ASP Clásico que se conecte a una base de datos MySQL utilizando el objeto `ADODB.Connection` y recorra una tabla con `ADODB.Recordset`, mostrando su contenido en una tabla HTML.

## 3. Entorno

- Lenguaje: VBScript (ASP Clásico)
- Base de datos: MySQL
- Conectividad: ODBC (MySQL ODBC Connector)

## 4. Implementación

### 4.1 Preparación de la base de datos

Se creó la base de datos `Alumnos` con la tabla `Datos_Alumnos` mediante el script `setup.sql`:

```sql
CREATE DATABASE IF NOT EXISTS Alumnos
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE Alumnos;

CREATE TABLE IF NOT EXISTS Datos_Alumnos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL,
    Apellidos VARCHAR(200) NOT NULL,
    DNI VARCHAR(20) NOT NULL UNIQUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO Datos_Alumnos (Nombre, Apellidos, DNI) VALUES
    ('María', 'Pérez Rodríguez', '12345678A'),
    ('Juan', 'García López', '23456789B'),
    ('Ana', 'Martínez Sánchez', '34567890C'),
    ('Carlos', 'Hernández Gómez', '45678901D'),
    ('Laura', 'Díaz Fernández', '56789012E');
```

### 4.2 Código ASP — `example-1.asp`

El archivo ASP sigue la estructura del ejemplo de la diapositiva 217, adaptado para MySQL en lugar de Access. Las diferencias principales respecto al código original son:

- **Conexión mediante DSN-less**: se usa una cadena `ConnectionString` con el driver ODBC de MySQL en lugar de un DSN de Access.
- **Corrección de errores**: el original contenía `"ADODB.Conecction"` (mal escrito); se corrigió a `"ADODB.Connection"`.
- **Cierre de objetos**: se mantienen las buenas prácticas de cerrar el RecordSet y la conexión, y liberar los objetos con `Set obj = Nothing`.

```asp
<%@ Language="VBScript" %>
<% Option Explicit %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejemplo BD 1 - Listado de tabla</title>
</head>
<body>
    <h3>Listado de la tabla &quot;Datos_Alumnos&quot;</h3>
    <h4>Base de datos: Alumnos (MySQL)</h4>

    <%
    Dim Obj_Conn, Obj_RS, sConn

    SET Obj_Conn = Server.CreateObject("ADODB.Connection")
    SET Obj_RS = Server.CreateObject("ADODB.Recordset")

    sConn = "Driver={MySQL ODBC 9.7 Unicode Driver};Server=localhost;Database=Alumnos;User=aspuser;Password=asp2026;Option=3;"
    Obj_Conn.ConnectionString = sConn
    Obj_Conn.Open

    Obj_RS.Open "SELECT * FROM Datos_Alumnos", Obj_Conn, 3, 3

    If Obj_RS.EOF Then
        Response.Write "<p>NO EXISTEN REGISTROS</p>"
    Else
    %>
    <table border="1" align="center">
        <tr>
            <th>Nombre</th>
            <th>Apellidos</th>
            <th>DNI</th>
        </tr>
        <% Do While Not Obj_RS.EOF %>
        <tr>
            <td><%= Obj_RS("Nombre") %></td>
            <td><%= Obj_RS("Apellidos") %></td>
            <td><%= Obj_RS("DNI") %></td>
        </tr>
        <% Obj_RS.MoveNext
        Loop %>
    </table>
    <%
    End If

    Obj_RS.Close
    Obj_Conn.Close
    SET Obj_RS = Nothing
    SET Obj_Conn = Nothing
    %>
</body>
</html>
```

### 4.3 Explicación del flujo

1. **Declaración de objetos** — se crean instancias de `ADODB.Connection` y `ADODB.Recordset`.
2. **Apertura de la conexión** — se asigna la cadena de conexión con los parámetros del driver ODBC, servidor, base de datos, usuario y contraseña.
3. **Ejecución de la consulta** — se abre el RecordSet con una sentencia `SELECT *` sobre la tabla `Datos_Alumnos`.
4. **Verificación de datos** — si el RecordSet está vacío (`EOF = True`), se muestra un mensaje; de lo contrario, se recorre con un bucle `Do While Not Obj_RS.EOF`.
5. **Renderizado** — cada registro se imprime en una fila de la tabla HTML accediendo a los campos por nombre: `Obj_RS("Nombre")`, `Obj_RS("Apellidos")`, `Obj_RS("DNI")`.
6. **Limpieza** — se cierran el RecordSet y la conexión, y se liberan las referencias a los objetos.

### 4.4 Evidencia

![Ejemplo BD 1 - Listado de tabla](assets/img/exec1.png)

## 5. Conclusión

Se implementó una página ASP Clásico que accede a una base de datos MySQL mediante ADO y ODBC, listando el contenido de una tabla en una tabla HTML. El ejemplo demuestra el uso de los objetos `Connection` y `Recordset` de la librería `ADODB`, así como el recorrido de registros con `Do While` y la detección de conjunto vacío mediante la propiedad `EOF`.
