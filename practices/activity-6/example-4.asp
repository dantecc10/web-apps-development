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
