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
