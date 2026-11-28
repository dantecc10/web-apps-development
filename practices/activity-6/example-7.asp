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
