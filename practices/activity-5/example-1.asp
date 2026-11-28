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
