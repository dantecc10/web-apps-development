<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejemplo simple 6</title>
</head>
<body>
    <% mes = month(date)
    if (mes = 7) OR (mes = 8) then
    Texto = "Aquí en México, donde está " & " el servidor, hace mucho calor" & " en verano"
    else
    Texto = "¡Qué importa el calor cuando " & "tenemos vacaciones!"
    end if
    %>
    <p><%=Texto%></p>
</body>
</html>