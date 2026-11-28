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
