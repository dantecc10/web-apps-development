z

# REPORTE — Consultas SQL con ADO y MySQL

## 1. Datos de la actividad

- Materia: Desarrollo de Aplicaciones Web
- Actividad: Práctica 7 — Consultas SQL desde ASP Clásico con ADO y MySQL
- Alumno: Dante Castelán Carpinteyro
- Fecha: 19 de junio de 2026

## 2. Objetivo

Implementar los seis ejemplos de las diapositivas 312–392 sustituyendo el nombre de tabla por sentencias SQL completas en las operaciones CRUD, incluyendo selecciones con `WHERE`, `INNER JOIN`, inserciones, actualizaciones y borrados mediante `Connection.Execute`.

## 3. Entorno

- Lenguaje: VBScript (ASP Clásico)
- Base de datos: MySQL
- Conectividad: ODBC (MySQL ODBC Connector)

## 4. Implementación

### 4.1 Preparación de la base de datos

Se agregaron las tablas `Asignaturas` y `Asignaturas_Alumno` necesarias para el ejemplo de `JOIN`:

```sql
USE Alumnos;

CREATE TABLE IF NOT EXISTS Asignaturas (
    Cod_Asignatura INT AUTO_INCREMENT PRIMARY KEY,
    Asignatura VARCHAR(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS Asignaturas_Alumno (
    id INT AUTO_INCREMENT PRIMARY KEY,
    DNI VARCHAR(20) NOT NULL,
    Cod_Asignatura INT NOT NULL,
    FOREIGN KEY (Cod_Asignatura) REFERENCES Asignaturas(Cod_Asignatura)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT IGNORE INTO Asignaturas (Cod_Asignatura, Asignatura) VALUES
    (1, 'Desarrollo de Aplicaciones Web'),
    (2, 'Bases de Datos'),
    (3, 'Redes de Computadoras'),
    (4, 'Inteligencia Artificial'),
    (5, 'Sistemas Operativos');

INSERT IGNORE INTO Asignaturas_Alumno (DNI, Cod_Asignatura) VALUES
    ('12345678A', 1), ('12345678A', 2), ('12345678A', 4),
    ('23456789B', 1), ('23456789B', 3), ('23456789B', 5),
    ('34567890C', 2), ('34567890C', 4),
    ('45678901D', 1), ('45678901D', 5),
    ('56789012E', 3), ('56789012E', 4);
```

### 4.2 Ejemplo 7 — Listado con `SELECT *`

Es el mismo listado del activity-6 pero usando una variable `SQL` con la cadena `"SELECT * FROM Datos_Alumnos"` en lugar de pasar el nombre de tabla directamente.

```asp
<%@ Language="VBScript" %>
<% Option Explicit %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejemplo BD 7 - Listado con SQL</title>
</head>
<body>
    <h3>Listado de "Datos_Alumnos" con SQL</h3>
    <%
    Dim Obj_Conn, Obj_RS, sConn, sSQL

    sConn = "Driver={MySQL ODBC 9.7 Unicode Driver};Server=localhost;Database=Alumnos;User=aspuser;Password=asp2026;Option=3;"
    SET Obj_Conn = Server.CreateObject("ADODB.Connection")
    Obj_Conn.ConnectionString = sConn
    Obj_Conn.Open

    sSQL = "SELECT * FROM Datos_Alumnos"
    SET Obj_RS = Server.CreateObject("ADODB.Recordset")
    Obj_RS.Open sSQL, Obj_Conn, 3, 3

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

**Evidencia:**

![Ejemplo 7 - Listado con SQL](assets/img/exec1.png)

### 4.3 Ejemplo 8 — Búsqueda con `WHERE`

Formulario autoprocesado que construye dinámicamente: `SELECT * FROM Datos_Alumnos WHERE Nombre='...'`.

```asp
<%@ Language="VBScript" %>
<% Option Explicit %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejemplo BD 8 - Búsqueda con SQL WHERE</title>
</head>
<body>
    <%
    If Request.Form.Count = 0 Then
    %>
    <h3>Búsqueda de alumnos por nombre (SQL)</h3>
    <form method="post" action="example-8.asp">
        Nombre del alumno:
        <input type="text" name="Nombre">
        <input type="submit" value="Enviar">
    </form>
    <%
    Else
        Dim Obj_Conn, Obj_RS, sConn, sSQL

        sConn = "Driver={MySQL ODBC 9.7 Unicode Driver};Server=localhost;Database=Alumnos;User=aspuser;Password=asp2026;Option=3;"
        SET Obj_Conn = Server.CreateObject("ADODB.Connection")
        Obj_Conn.ConnectionString = sConn
        Obj_Conn.Open

        sSQL = "SELECT * FROM Datos_Alumnos WHERE Nombre='" & Request.Form("Nombre") & "'"
        SET Obj_RS = Server.CreateObject("ADODB.Recordset")
        Obj_RS.Open sSQL, Obj_Conn, 3, 3

        If Obj_RS.EOF Then
            Response.Write "<h3>NO EXISTEN REGISTROS PARA ESE NOMBRE</h3>"
        Else
    %>
    <h3>Resultados para: "<%= Request.Form("Nombre") %>"</h3>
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

![Ejemplo 8 - Búsqueda con WHERE](assets/img/exec2.png)

### 4.4 Ejemplo 9 — Consulta con `INNER JOIN`

Recibe un DNI por formulario y ejecuta un `JOIN` entre `Asignaturas` y `Asignaturas_Alumno` para listar las asignaturas del alumno.

```asp
<%@ Language="VBScript" %>
<% Option Explicit %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejemplo BD 9 - JOIN con SQL</title>
</head>
<body>
    <%
    If Request.Form.Count = 0 Then
    %>
    <h3>Asignaturas de un alumno</h3>
    <form method="post" action="example-9.asp">
        DNI del alumno:
        <input type="text" name="DNI"><br><br>
        <input type="submit" value="Enviar">
    </form>
    <%
    Else
        Dim Obj_Conn, Obj_RS, sConn, sSQL, DNI

        DNI = Request.Form("DNI")

        sConn = "Driver={MySQL ODBC 9.7 Unicode Driver};Server=localhost;Database=Alumnos;User=aspuser;Password=asp2026;Option=3;"
        SET Obj_Conn = Server.CreateObject("ADODB.Connection")
        Obj_Conn.ConnectionString = sConn
        Obj_Conn.Open

        sSQL = "SELECT Asignaturas.Asignatura FROM Asignaturas " & _
               "INNER JOIN Asignaturas_Alumno " & _
               "ON Asignaturas.Cod_Asignatura = Asignaturas_Alumno.Cod_Asignatura " & _
               "WHERE Asignaturas_Alumno.DNI='" & DNI & "'"

        SET Obj_RS = Server.CreateObject("ADODB.Recordset")
        Obj_RS.Open sSQL, Obj_Conn, 3, 3

        If Obj_RS.EOF Then
            Response.Write "<h3>NO EXISTEN REGISTROS PARA EL DNI: " & DNI & "</h3>"
        Else
    %>
    <h3>Asignaturas del alumno con DNI: <%= DNI %></h3>
    <table border="1" align="center">
        <tr>
            <th>Asignaturas</th>
        </tr>
        <% Do While Not Obj_RS.EOF %>
        <tr>
            <td><%= Obj_RS("Asignatura") %></td>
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

![Ejemplo 9 - INNER JOIN](assets/img/exec3.png)

### 4.5 Ejemplo 10 — Inserción con `INSERT INTO`

Usa `Conn.Execute` para ejecutar `INSERT INTO Datos_Alumnos (Nombre, Apellidos, DNI) VALUES (...)`.

```asp
<%@ Language="VBScript" %>
<% Option Explicit %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejemplo BD 10 - Insertar con SQL</title>
</head>
<body>
    <%
    If Request.Form.Count = 0 Then
    %>
    <h3>Insertar nuevo alumno (SQL)</h3>
    <form method="post" action="example-10.asp">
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
    <h3>DATOS INSERTADOS</h3>
    <p>Nombre: <%= Request.Form("Nombre") %></p>
    <p>Apellidos: <%= Request.Form("Apellidos") %></p>
    <p>DNI: <%= Request.Form("DNI") %></p>
    <p><a href="example-10.asp">Insertar otro alumno</a></p>
    <%
    End If
    %>
</body>
</html>
```

**Evidencia:**

![Ejemplo 10 - INSERT](assets/img/exec4.png)

### 4.6 Ejemplo 11 — Actualización con `UPDATE`

Ejecuta `UPDATE Datos_Alumnos SET Nombre='...', Apellidos='...' WHERE DNI='...'`.

```asp
<%@ Language="VBScript" %>
<% Option Explicit %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejemplo BD 11 - Actualizar con SQL</title>
</head>
<body>
    <%
    If Request.Form.Count = 0 Then
    %>
    <h3>Actualizar datos de un alumno (SQL)</h3>
    <form method="post" action="example-11.asp">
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

        Obj_Conn.Close
        SET Obj_Conn = Nothing
    %>
    <h3>DATOS ACTUALIZADOS</h3>
    <p>DNI: <%= Request.Form("DNI") %></p>
    <p>Nuevo nombre: <%= Request.Form("Nombre") %></p>
    <p>Nuevos apellidos: <%= Request.Form("Apellidos") %></p>
    <p><a href="example-11.asp">Actualizar otro alumno</a></p>
    <%
    End If
    %>
</body>
</html>
```

**Evidencia:**

![Ejemplo 11 - UPDATE](assets/img/exec5.png)

### 4.7 Ejemplo 12 — Borrado con `DELETE`

Ejecuta `DELETE FROM Datos_Alumnos WHERE DNI='...'`.

```asp
<%@ Language="VBScript" %>
<% Option Explicit %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejemplo BD 12 - Borrar con SQL</title>
</head>
<body>
    <%
    If Request.Form.Count = 0 Then
    %>
    <h3>Borrar un alumno (SQL)</h3>
    <form method="post" action="example-12.asp">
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

        Obj_Conn.Close
        SET Obj_Conn = Nothing
    %>
    <h3>DATOS ELIMINADOS</h3>
    <p>DNI eliminado: <%= Request.Form("DNI") %></p>
    <p><a href="example-12.asp">Borrar otro alumno</a></p>
    <%
    End If
    %>
</body>
</html>
```

**Evidencia:**

![Ejemplo 12 - DELETE](assets/img/exec6.png)

## 5. Conclusión

Se implementaron seis ejemplos que migran las operaciones CRUD del activity-6 al uso explícito de sentencias SQL. Las diferencias clave frente al activity-6 son:

1. **Ejemplo 7** — El listado ahora usa `SELECT * FROM ...` en una variable SQL en lugar de pasar el nombre de tabla a `Recordset.Open`.
2. **Ejemplo 8** — El filtro se realiza con `WHERE Nombre='...'` en la sentencia SQL en lugar de usar la propiedad `Filter` del RecordSet.
3. **Ejemplo 9** — Consulta entre dos tablas mediante `INNER JOIN`, imposible de expresar solo con nombre de tabla.
4. **Ejemplo 10** — Inserción con `INSERT INTO` ejecutado directamente sobre la conexión.
5. **Ejemplo 11** — Actualización con `UPDATE ... SET ... WHERE`.
6. **Ejemplo 12** — Borrado con `DELETE FROM ... WHERE`.

El uso de SQL explícito traslada la carga del filtro y la proyección al motor de base de datos, lo que resulta más eficiente y flexible que las operaciones a nivel de RecordSet. Todos los ejemplos corrigieron ademas errores tipograficos y logicos presentes en el PDF original.