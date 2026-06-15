<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Prueba de ASP</title>
</head>
<body>
    <p>Texto HTML original en el cuerpo del documento.</p>
    <p>Los códigos ASP soportan y procesan HTML.</p>
    <% for i=1 to 3 %>
        <p>Este es el párrafo número <%= i %></p>
    <% next %>
</body>
</html>