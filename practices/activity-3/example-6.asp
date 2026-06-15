<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejemplo simple 6</title>
</head>
<body>
    <% 
    ' 1. Declaramos las variables explícitamente para evitar que el servidor muera
    Dim m, texto_clima
    
    ' 2. Usamos Now para leer el reloj del sistema de Pop!_OS de forma segura
    m = Month(Now)
    
    ' 3. Evaluamos la condición
    If (m = 7) Or (m = 8) Then
        texto_clima = "Aquí en México, donde está el servidor, hace mucho calor en verano"
    Else
        texto_clima = "¡Qué importa el calor cuando tenemos vacaciones!"
    End If
    %>
    
    <p><%= texto_clima %></p>
</body>
</html>