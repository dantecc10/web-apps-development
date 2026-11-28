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

        Obj_Conn.Close
        SET Obj_Conn = Nothing
    %>
    <h3>DATOS ACTUALIZADOS CORRECTAMENTE</h3>
    <p>DNI: <%= Request.Form("DNI") %></p>
    <p>Nuevo nombre: <%= Request.Form("Nombre") %></p>
    <p>Nuevos apellidos: <%= Request.Form("Apellidos") %></p>
    <p><a href="example-5.asp">Modificar otro alumno</a></p>
    <%
    End If
    %>
</body>
</html>
