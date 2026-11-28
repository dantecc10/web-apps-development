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
