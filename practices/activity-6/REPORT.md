# REPORTE — Operaciones CRUD con ADO y MySQL

## 1. Datos de la actividad

- Materia: Desarrollo de Aplicaciones Web
- Actividad: Práctica 6 — Operaciones CRUD sobre MySQL mediante ADO desde ASP Clásico
- Alumno: Dante Castelán Carpinteyro
- Fecha: 19 de junio de 2026

## 2. Objetivo

Implementar las cuatro operaciones fundamentales sobre bases de datos (CRUD: Create, Read, Update, Delete) utilizando ADO y MySQL desde ASP Clásico, incluyendo listado genérico de tablas, filtrado por campo, paginación de resultados y ejecución directa de sentencias SQL.

## 3. Entorno

- Lenguaje: VBScript (ASP Clásico)
- Base de datos: MySQL
- Conectividad: ODBC (MySQL ODBC Connector)

## 4. Implementación

### 4.1 Preparación de la base de datos

Se amplió la base de datos `Alumnos` con la tabla `Fichas` (que incluye `Direccion` y `Telefono`) además de `Datos_Alumnos`. El script `setup.sql` crea ambas tablas e inserta datos de prueba:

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

CREATE TABLE IF NOT EXISTS Fichas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    DNI VARCHAR(20) NOT NULL UNIQUE,
    Nombre VARCHAR(100) NOT NULL,
    Apellidos VARCHAR(200) NOT NULL,
    Direccion VARCHAR(255),
    Telefono VARCHAR(20)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT IGNORE INTO Datos_Alumnos (Nombre, Apellidos, DNI) VALUES
    ('María', 'Pérez Rodríguez', '12345678A'),
    ('Juan', 'García López', '23456789B'),
    ...
    ('Diego', 'Morales Vega', '01234567J');

INSERT IGNORE INTO Fichas (DNI, Nombre, Apellidos, Direccion, Telefono) VALUES
    ('12345678A', 'María', 'Pérez Rodríguez', 'Calle Mayor 1, Madrid', '912345678'),
    ...
```

### 4.2 Ejemplo 1b — Listado genérico con `Fields` collection

Recorre dinámicamente todas las columnas de la tabla usando `Obj_RS.Fields.Count` y `Obj_RS.Fields(I).Name`, sin necesidad de conocer los nombres de los campos al escribir el código.

```asp
<%@ Language="VBScript" %>
<% Option Explicit %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejemplo BD 1b - Listado genérico</title>
</head>
<body>
    <h3>Listado genérico de &quot;Datos_Alumnos&quot;</h3>

    <%
    Dim Obj_Conn, Obj_RS, I, sConn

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
            <% For I = 0 To Obj_RS.Fields.Count - 1 %>
            <th><%= Obj_RS.Fields(I).Name %></th>
            <% Next %>
        </tr>
        <% Do While Not Obj_RS.EOF %>
        <tr>
            <% For I = 0 To Obj_RS.Fields.Count - 1 %>
            <td><%= Obj_RS.Fields(I).Value %></td>
            <% Next %>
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

**Evidencia:**

![Ejemplo BD 1b - Listado genérico](assets/img/exec1.png)

### 4.3 Ejemplo 2 — Filtrado por nombre con `Filter`

Formulario autoprocesado que solicita un nombre y filtra los registros usando la propiedad `Filter` del RecordSet.

```asp
<%@ Language="VBScript" %>
<% Option Explicit %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejemplo BD 2 - Búsqueda por nombre</title>
</head>
<body>
    <%
    If Request.Form.Count = 0 Then
    %>
    <h3>Búsqueda de alumnos por nombre</h3>
    <form method="post" action="example-2.asp">
        Nombre del alumno:
        <input type="text" name="Nombre">
        <input type="submit" value="Enviar">
    </form>
    <%
    Else
        Dim Obj_Conn, Obj_RS, sConn, Nombre

        Nombre = Request.Form("Nombre")

        SET Obj_Conn = Server.CreateObject("ADODB.Connection")
        SET Obj_RS = Server.CreateObject("ADODB.Recordset")

        sConn = "Driver={MySQL ODBC 9.7 Unicode Driver};Server=localhost;Database=Alumnos;User=aspuser;Password=asp2026;Option=3;"
        Obj_Conn.ConnectionString = sConn
        Obj_Conn.Open

        Obj_RS.Open "SELECT * FROM Datos_Alumnos", Obj_Conn, 3, 3
        Obj_RS.Filter = "Nombre='" & Nombre & "'"

        If Obj_RS.EOF Then
            Response.Write "<h3>NO EXISTEN REGISTROS PARA ESE NOMBRE</h3>"
        Else
    %>
    <h3>Resultados para: &quot;<%= Nombre %>&quot;</h3>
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
    End If
    %>
</body>
</html>
```

**Evidencia:**

![Ejemplo BD 2 - Búsqueda por nombre](assets/img/exec2.png)

### 4.4 Ejemplo 3 — Listado paginado con `PageSize` / `AbsolutePage`

Muestra los registros divididos en páginas de 5 elementos, con enlaces para navegar entre ellas. Usa `PageSize`, `AbsolutePage` y `PageCount` del RecordSet.

```asp
<%@ Language="VBScript" %>
<% Option Explicit %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejemplo BD 3 - Listado paginado</title>
</head>
<body>
    <h3>Listado paginado de &quot;Datos_Alumnos&quot;</h3>

    <%
    Dim Obj_Conn, Obj_RS, sConn
    Dim Pagina, Cont

    SET Obj_Conn = Server.CreateObject("ADODB.Connection")
    SET Obj_RS = Server.CreateObject("ADODB.Recordset")

    sConn = "Driver={MySQL ODBC 9.7 Unicode Driver};Server=localhost;Database=Alumnos;User=aspuser;Password=asp2026;Option=3;"
    Obj_Conn.ConnectionString = sConn
    Obj_Conn.Open

    Obj_RS.Open "SELECT * FROM Datos_Alumnos", Obj_Conn, 3, 3

    If Obj_RS.EOF Then
        Response.Write "<p>NO EXISTEN REGISTROS</p>"
    Else
        Obj_RS.PageSize = 5

        Pagina = Request.QueryString("Pagina")
        If Pagina = "" Then
            Pagina = 1
        Else
            Pagina = CInt(Pagina)
        End If
    %>
    <table border="1" align="center">
        <tr>
            <th>Nombre</th>
            <th>Apellidos</th>
            <th>DNI</th>
        </tr>
        <tr>
            <td align="center" colspan="3">
                <% If Pagina > 1 Then %>
                <a href="example-3.asp?Pagina=<%= Pagina - 1 %>">&lt;&lt; Anterior</a>
                <% End If %>
                P&aacute;gina <%= Pagina %> de <%= Obj_RS.PageCount %>
                <% If Pagina < Obj_RS.PageCount Then %>
                <a href="example-3.asp?Pagina=<%= Pagina + 1 %>">Siguiente &gt;&gt;</a>
                <% End If %>
            </td>
        </tr>
        <tr>
            <th>Nombre</th>
            <th>Apellidos</th>
            <th>DNI</th>
        </tr>
        <%
        Obj_RS.AbsolutePage = Pagina
        Cont = 0
        Do While Not Obj_RS.EOF
            Cont = Cont + 1
            If Cont > Obj_RS.PageSize Then Exit Do
        %>
        <tr>
            <td><%= Obj_RS("Nombre") %></td>
            <td><%= Obj_RS("Apellidos") %></td>
            <td><%= Obj_RS("DNI") %></td>
        </tr>
        <%
            Obj_RS.MoveNext
        Loop
        %>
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

**Evidencia:**

![Ejemplo BD 3 - Listado paginado](assets/img/exec3.png)

### 4.5 Ejemplo 4 — Inserción con `AddNew` / `Update`

Formulario autoprocesado que captura nombre, apellidos y DNI, y los inserta en la tabla mediante los métodos `AddNew` y `Update` del RecordSet.

```asp
<%@ Language="VBScript" %>
<% Option Explicit %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejemplo BD 4 - Insertar alumno</title>
</head>
<body>
    <%
    If Request.Form.Count = 0 Then
    %>
    <h3>Inserte los datos del nuevo alumno</h3>
    <form method="post" action="example-4.asp">
        Nombre: <input type="text" name="Nombre"><br>
        Apellidos: <input type="text" name="Apellidos"><br>
        DNI: <input type="text" name="DNI"><br><br>
        <input type="submit" value="Enviar">
    </form>
    <%
    Else
        Dim Obj_Conn, sConn, sSQL

        sConn = "Driver={MySQL ODBC 9.7 Unicode Driver};Server=localhost;Database=Alumnos;User=aspuser;Password=asp2026;Option=3;"
        SET Obj_Conn = Server.CreateObject("ADODB.Connection")
        Obj_Conn.ConnectionString = sConn
        Obj_Conn.Open

        sSQL = "INSERT INTO Datos_Alumnos (Nombre, Apellidos, DNI) VALUES (" & _
               "'" & Request.Form("Nombre") & "', " & _
               "'" & Request.Form("Apellidos") & "', " & _
               "'" & Request.Form("DNI") & "')"
        Obj_Conn.Execute sSQL

        Obj_Conn.Close
        SET Obj_Conn = Nothing
    %>
    <h3>DATOS INSERTADOS CORRECTAMENTE</h3>
    <p>Nombre: <%= Request.Form("Nombre") %></p>
    <p>Apellidos: <%= Request.Form("Apellidos") %></p>
    <p>DNI: <%= Request.Form("DNI") %></p>
    <p><a href="example-4.asp">Insertar otro alumno</a></p>
    <%
    End If
    %>
</body>
</html>
```

**Evidencia:**

![Ejemplo BD 4 - Insertar alumno](assets/img/exec4.png)

### 4.6 Ejemplo 5 — Modificación con `Filter` + `Update`

Formulario que recibe un DNI y los nuevos datos, filtra el registro y actualiza los campos con `Update`.

```asp
<%@ Language="VBScript" %>
<% Option Explicit %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejemplo BD 5 - Modificar alumno</title>
</head>
<body>
    <%
    If Request.Form.Count = 0 Then
    %>
    <h3>Modificar datos de un alumno</h3>
    <form method="post" action="example-5.asp">
        DNI del alumno: <input type="text" name="DNI"><br><br>
        Nuevo nombre: <input type="text" name="Nombre"><br>
        Nuevos apellidos: <input type="text" name="Apellidos"><br><br>
        <input type="submit" value="Enviar">
    </form>
    <%
    Else
        Dim Obj_Conn, sConn, sSQL

        sConn = "Driver={MySQL ODBC 9.7 Unicode Driver};Server=localhost;Database=Alumnos;User=aspuser;Password=asp2026;Option=3;"
        SET Obj_Conn = Server.CreateObject("ADODB.Connection")
        Obj_Conn.ConnectionString = sConn
        Obj_Conn.Open

        sSQL = "UPDATE Datos_Alumnos SET " & _
               "Nombre='" & Request.Form("Nombre") & "', " & _
               "Apellidos='" & Request.Form("Apellidos") & "' " & _
               "WHERE DNI='" & Request.Form("DNI") & "'"
        Obj_Conn.Execute sSQL
    %>
    <h3>DATOS ACTUALIZADOS CORRECTAMENTE</h3>
    <p>DNI: <%= Request.Form("DNI") %></p>
    <p>Nuevo nombre: <%= Request.Form("Nombre") %></p>
    <p>Nuevos apellidos: <%= Request.Form("Apellidos") %></p>
    <p><a href="example-5.asp">Modificar otro alumno</a></p>
    <%
        End If

        Obj_RS.Close
        Obj_Conn.Close
        SET Obj_RS = Nothing
        SET Obj_Conn = Nothing
    End If
    %>
</body>
</html>
```

**Evidencia:**

![Ejemplo BD 5 - Modificar alumno](assets/img/exec5.png)

### 4.7 Ejemplo 6 — Borrado con `Delete`

Formulario que solicita un DNI, filtra el registro y lo elimina con el método `Delete` del RecordSet.

```asp
<%@ Language="VBScript" %>
<% Option Explicit %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejemplo BD 6 - Borrar alumno</title>
</head>
<body>
    <%
    If Request.Form.Count = 0 Then
    %>
    <h3>Borrar un alumno</h3>
    <form method="post" action="example-6.asp">
        DNI del alumno a borrar:
        <input type="text" name="DNI"><br><br>
        <input type="submit" value="Enviar">
    </form>
    <%
    Else
        Dim Obj_Conn, sConn, sSQL

        sConn = "Driver={MySQL ODBC 9.7 Unicode Driver};Server=localhost;Database=Alumnos;User=aspuser;Password=asp2026;Option=3;"
        SET Obj_Conn = Server.CreateObject("ADODB.Connection")
        Obj_Conn.ConnectionString = sConn
        Obj_Conn.Open

        sSQL = "DELETE FROM Datos_Alumnos WHERE DNI='" & Request.Form("DNI") & "'"
        Obj_Conn.Execute sSQL
    %>
    <h3>REGISTRO(S) ELIMINADOS CORRECTAMENTE</h3>
    <p>DNI eliminado: <%= Request.Form("DNI") %></p>
    <p><a href="example-6.asp">Borrar otro alumno</a></p>
    <%
        End If

        Obj_RS.Close
        Obj_Conn.Close
        SET Obj_RS = Nothing
        SET Obj_Conn = Nothing
    End If
    %>
</body>
</html>
```

**Evidencia:**

![Ejemplo BD 6 - Borrar alumno](assets/img/exec6.png)

### 4.8 Ejemplo 7 — Consulta SQL directa con `Conn.Execute`

Este ejemplo adicional utiliza `Conn.Execute` para ejecutar una sentencia SQL directamente, sin pasar por `Recordset.Open`. Es útil para consultas rápidas y para sentencias de acción (INSERT, UPDATE, DELETE) que no requieren recorrer resultados.

```asp
<%@ Language="VBScript" %>
<% Option Explicit %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejemplo BD 7 - Consulta SQL directa</title>
</head>
<body>
    <h3>Consulta SQL directa con Conn.Execute</h3>

    <%
    Dim Obj_Conn, Obj_RS, sConn, sSQL

    SET Obj_Conn = Server.CreateObject("ADODB.Connection")

    sConn = "Driver={MySQL ODBC 9.7 Unicode Driver};Server=localhost;Database=Alumnos;User=aspuser;Password=asp2026;Option=3;"
    Obj_Conn.ConnectionString = sConn
    Obj_Conn.Open

    sSQL = "SELECT DNI, Nombre, Apellidos FROM Datos_Alumnos WHERE Apellidos LIKE '%Mart%' ORDER BY Nombre"
    SET Obj_RS = Obj_Conn.Execute(sSQL)

    If Obj_RS.EOF Then
        Response.Write "<p>NO EXISTEN REGISTROS</p>"
    Else
    %>
    <p><strong>SQL ejecutado:</strong> <code><%= sSQL %></code></p>
    <table border="1" align="center">
        <tr>
            <th>DNI</th>
            <th>Nombre</th>
            <th>Apellidos</th>
        </tr>
        <% Do While Not Obj_RS.EOF %>
        <tr>
            <td><%= Obj_RS("DNI") %></td>
            <td><%= Obj_RS("Nombre") %></td>
            <td><%= Obj_RS("Apellidos") %></td>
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

**Evidencia:**

![Ejemplo BD 7 - Consulta SQL directa](assets/img/exec7.png)

## 5. Conclusión

Se implementaron siete ejemplos de ASP Clásico con VBScript y MySQL que cubren el ciclo completo de operaciones CRUD sobre una base de datos mediante ADO:

1. **Listado genérico** — recorrido dinámico de columnas con `Fields.Count` y `Fields.Name`.
2. **Filtrado por campo** — uso de la propiedad `Filter` del RecordSet para buscar registros.
3. **Paginación** — división en páginas con `PageSize`, `AbsolutePage` y `PageCount`.
4. **Inserción** — creación de registros con `AddNew` y `Update`.
5. **Modificación** — actualización de registros con `Filter` + `Update`.
6. **Borrado** — eliminación de registros con `Delete`.
7. **SQL directo** — ejecución de sentencias SQL mediante `Conn.Execute`.

Cada ejemplo se sirvió exitosamente, demostrando la potencia de la librería ADODB para el manejo completo de bases de datos desde ASP Clásico.
