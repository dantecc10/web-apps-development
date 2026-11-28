<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejemplo sencillo 9 (formulario)</title>
</head>
<body>
    <% If Request.Form.Count = 0 Then %>
    <h3>Elección de salarios</h3>
    <form action="example-9.asp" method="post">
        <table>
            <tr>
                <td>Nombre</td>
                <td><input type="text" name="name" id="name"></td>
            </tr>
            <tr>
                <td>Apellido</td>
                <td><input type="text" name="lastname" id="lastname"></td>
            </tr>
            <tr>
                <td>Matrícula</td>
                <td><input type="text" name="matricula" id="matricula"></td>
            </tr>
            <tr>
                <td>Email</td>
                <td><input type="text" name="email" id="email"></td>
            </tr>
        </table>
        <p>Seminarios elegidos:</p>
        <label for="seminars">Seminario 1:</label>
        <input type="text" name="seminars" id="seminars1"><br>
        <label for="seminars">Seminario 2:</label>
        <input type="text" name="seminars" id="seminars2"><br>
        <label for="seminars">Seminario 3:</label>
        <input type="text" name="seminars" id="seminars3"><br>
        <label for="seminars">Seminario 4:</label>
        <input type="text" name="seminars" id="seminars4"><br>

        <input type="submit" value="Enviar">
        <input type="reset" value="Borrar">
    </form>
    <% Else %>
    <h1>Datos introducidos por el usuario:</h1>
    <p>Nombre: <%= Request.Form("name") %></p>
    <p>Apellido: <%= Request.Form("lastname") %></p>
    <p>Matrícula: <%= Request.Form("matricula") %></p>
    <p>Email: <%= Request.Form("email") %></p>
    <p>Seminarios elegidos:</p>
    <ul>
        <li><%= Request.Form("seminars")(1) %></li>
        <li><%= Request.Form("seminars")(2) %></li>
        <li><%= Request.Form("seminars")(3) %></li>
        <li><%= Request.Form("seminars")(4) %></li>
    </ul>
    <% End If %>
</body>
</html>