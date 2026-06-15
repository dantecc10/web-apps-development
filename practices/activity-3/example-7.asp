<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejemplo simple 7</title>
</head>
<body>
    <p>
        Tabla de multiplicar sin cabeceras
    </p>
    <table border="1">
        <% for i=1 to 10 %>
            <tr>
                <% for j=1 to 10 %>
                    <td><%= i * j %></td>
                <% next %>
            </tr>
        <% next %>
</body>
</html>