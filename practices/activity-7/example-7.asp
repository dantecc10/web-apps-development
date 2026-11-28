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
    <h3>Listado de &quot;Datos_Alumnos&quot; con SQL</h3>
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
