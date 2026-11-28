<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejemplo 8</title>
</head>
<body>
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
</body>
</html>