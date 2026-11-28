<%@ Language="VBScript" %>
<% Option Explicit %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejemplo BD 3 - Listado paginado</title>
</head>
<body>
    <h3>Listado paginado de &quot;Datos_Alumnos&quot;</h3>

    <%
    Dim Obj_Conn, Obj_RS, sConn
    Dim Pagina, Cont

    SET Obj_Conn = Server.CreateObject("ADODB.Connection")
    SET Obj_RS = Server.CreateObject("ADODB.Recordset")

    sConn = "Driver={MySQL ODBC 9.7 Unicode Driver};Server=localhost;Database=Alumnos;User=aspuser;Password=asp2026;Option=3;"
    Obj_Conn.ConnectionString = sConn
    Obj_Conn.Open

    Obj_RS.Open "SELECT * FROM Datos_Alumnos", Obj_Conn, 3, 3

    If Obj_RS.EOF Then
        Response.Write "<p>NO EXISTEN REGISTROS</p>"
    Else
        Obj_RS.PageSize = 5

        Pagina = Request.QueryString("Pagina")
        If Pagina = "" Then
            Pagina = 1
        Else
            Pagina = CInt(Pagina)
        End If
    %>
    <table border="1" align="center">
        <tr>
            <th>Nombre</th>
            <th>Apellidos</th>
            <th>DNI</th>
        </tr>
        <tr>
            <td align="center" colspan="3">
                <% If Pagina > 1 Then %>
                <a href="example-3.asp?Pagina=<%= Pagina - 1 %>">&lt;&lt; Anterior</a>
                <% End If %>
                P&aacute;gina <%= Pagina %> de <%= Obj_RS.PageCount %>
                <% If Pagina < Obj_RS.PageCount Then %>
                <a href="example-3.asp?Pagina=<%= Pagina + 1 %>">Siguiente &gt;&gt;</a>
                <% End If %>
            </td>
        </tr>
        <tr>
            <th>Nombre</th>
            <th>Apellidos</th>
            <th>DNI</th>
        </tr>
        <%
        Obj_RS.AbsolutePage = Pagina
        Cont = 0
        Do While Not Obj_RS.EOF
            Cont = Cont + 1
            If Cont > Obj_RS.PageSize Then Exit Do
        %>
        <tr>
            <td><%= Obj_RS("Nombre") %></td>
            <td><%= Obj_RS("Apellidos") %></td>
            <td><%= Obj_RS("DNI") %></td>
        </tr>
        <%
            Obj_RS.MoveNext
        Loop
        %>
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
