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

        Obj_Conn.Close
        SET Obj_Conn = Nothing
    %>
    <h3>REGISTRO(S) ELIMINADOS CORRECTAMENTE</h3>
    <p>DNI eliminado: <%= Request.Form("DNI") %></p>
    <p><a href="example-6.asp">Borrar otro alumno</a></p>
    <%
    End If
    %>
</body>
</html>
