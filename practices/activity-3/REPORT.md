# REPORTE - Fundamentos de ASP Clásico (VBScript)

## 1. Datos de la actividad

- Materia: Desarrollo de Aplicaciones Web
- Actividad: Práctica 3 — Ejemplos de ASP Clásico con VBScript
- Alumno: Dante Castelán Carpinteyro
- Fecha: 15 de junio de 2026

## 2. Objetivo

Explorar los fundamentos de ASP Clásico (Active Server Pages) con VBScript mediante siete ejemplos progresivos que abarcan desde el paso de HTML puro por el servidor hasta la generación dinámica de tablas con estructuras de control anidadas, validando el procesamiento del lado del servidor a través del motor AxonASP.

## 3. Entorno y requisitos

- Sistema operativo: Linux (Pop!_OS)
- Servidor ASP: AxonASP (puerto `8801`)
- Lenguaje: VBScript (ASP Clásico)
- Ruta de trabajo: `/media/darkseid/DATA/Repos/web-apps-development/practices/activity-3`
- Script auxiliar: `fetch-asp.sh` — envía cada `.asp` al servidor AxonASP y guarda la respuesta HTML
- Servicio: `AxonASPServer.service`

Inicio del servidor (en caso de ser necesario):

```bash
sudo systemctl start AxonASPServer.service
```

Verificación de disponibilidad:

```bash
curl -I http://localhost:8801/school/activity-3/example-1.asp
```

## 4. Implementación

El desarrollo se compone de siete ejemplos independientes, cada uno documentado como un archivo `.asp`. A continuación se presenta el código fuente de cada uno junto con su explicación.

### 4.1 Ejemplo 1 — HTML puro procesado por ASP

Este ejemplo demuestra que el motor ASP procesa y sirve HTML sin modificaciones cuando no hay bloques de código del servidor.

```asp
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Prueba de HTML</title>
</head>
<body>
    <p>Los códigos ASP soportan y procesan HTML puro.</p>
</body>
</html>
```

El servidor devuelve el contenido tal cual, probando que el motor ASP no interfiere con el marcado HTML estándar.

### 4.2 Ejemplo 2 — Bucle `<% for %>` con salida `<%= %>`

Introduce el bloque de código `<% ... %>` para ejecutar VBScript del lado del servidor y la expresión `<%= expr %>` para imprimir valores dinámicos.

```asp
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
```

El bucle genera tres párrafos numerados del lado del servidor antes de enviar la respuesta al cliente.

### 4.3 Ejemplo 3 — Suma acumulativa con `for`

Implementa un acumulador que suma los primeros 100 enteros positivos utilizando un bucle `for` en VBScript.

```asp
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejemplo simple 3</title>
</head>
<body>
    <p>
        La suma de los 100 primeros números enteros es:
        <% 
            Acumulador = 0 
            for Indice = 1 to 100 
                Acumulador = Acumulador + Indice 
            next 
        %>
        <%= Acumulador %>
    </p>
</body>
</html>
```

El cálculo se realiza íntegramente en el servidor; el cliente solo recibe el resultado `5050`.

### 4.4 Ejemplo 4 — Atributos dinámicos con bucle

Genera dinámicamente el atributo `size` de la etiqueta `<font>` variando el valor en cada iteración.

```asp
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejemplo simple 4</title>
</head>
<body>
    <% for i=3 to 7 %>
        <font size="<%= i %>">Hola a todos</font>
    <% next %>
</body>
</html>
```

Se renderizan cinco líneas de texto con tamaños de fuente del 3 al 7, demostrando la interpolación de variables dentro de atributos HTML.

### 4.5 Ejemplo 5 — Fecha y hora del servidor

Emplea la expresión inline `<%= %>` con las funciones `date` y `Time` de VBScript para mostrar la fecha y hora actuales del servidor.

```asp
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejemplo 5</title>
</head>
<body>
    <%="Hola, hoy es día " & date & ", hora " & Time %>
</body>
</html>
```

La salida refleja el reloj del sistema donde corre AxonASP, proporcionando contenido dinámico que cambia en cada petición.

### 4.6 Ejemplo 6 — Variables, condicionales y funciones de fecha

Declara variables con `Dim`, utiliza `Month(Now)` para obtener el mes actual y evalúa una condición `If/Then/Else` para mostrar un mensaje climático.

```asp
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejemplo simple 6</title>
</head>
<body>
    <% 
    ' Declaramos las variables explícitamente
    Dim m, texto_clima
    
    ' Obtenemos el mes actual del sistema
    m = Month(Now)
    
    ' Evaluamos la condición
    If (m = 7) Or (m = 8) Then
        texto_clima = "Aquí en México, donde está el servidor, hace mucho calor en verano"
    Else
        texto_clima = "¡Qué importa el calor cuando tenemos vacaciones!"
    End If
    %>
    
    <p><%= texto_clima %></p>
</body>
</html>
```

Dado que la ejecución ocurre en junio (mes 6), la condición evaluó `False` y se mostró el mensaje de la rama `Else`.

### 4.7 Ejemplo 7 — Tabla de multiplicar con bucles anidados

Genera una tabla HTML de 10×10 con los productos de la tabla de multiplicar, utilizando bucles `for` anidados.

```asp
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejemplo simple 7</title>
</head>
<body>
    <p>Tabla de multiplicar sin cabeceras</p>
    <table border="1">
        <% for i=1 to 10 %>
            <tr>
                <% for j=1 to 10 %>
                    <td><%= i * j %></td>
                <% next %>
            </tr>
        <% next %>
    </table>
</body>
</html>
```

El servidor genera las 100 celdas antes de enviar la respuesta, demostrando la generación completa de HTML estructurado desde VBScript.

## 5. Ejecución

Para cada ejemplo, se utiliza el script auxiliar `fetch-asp.sh` desde la raíz del repositorio:

```bash
# Ejemplo 1
./fetch-asp.sh practices/activity-3/example-1.asp

# Ejemplo 2
./fetch-asp.sh practices/activity-3/example-2.asp

# Ejemplo 3
./fetch-asp.sh practices/activity-3/example-3.asp

# Ejemplo 4
./fetch-asp.sh practices/activity-3/example-4.asp

# Ejemplo 5
./fetch-asp.sh practices/activity-3/example-5.asp

# Ejemplo 6
./fetch-asp.sh practices/activity-3/example-6.asp

# Ejemplo 7
./fetch-asp.sh practices/activity-3/example-7.asp
```

O alternativamente, acceder directamente desde el navegador:

```
http://localhost:8801/school/activity-3/example-1.asp
http://localhost:8801/school/activity-3/example-2.asp
...
http://localhost:8801/school/activity-3/example-7.asp
```

Verificación de sintaxis de los archivos ASP (validación básica de estructura):

```bash
for f in practices/activity-3/*.asp; do
    echo "=== $f ==="
    head -1 "$f"
done
```

## 6. Evidencias de ejecución

Sección destinada a capturas del funcionamiento del programa.

### Evidencia 1 — Ejemplo 1: HTML puro procesado por ASP

![Ejemplo 1 - HTML puro](assets/img/exec1.png)

### Evidencia 2 — Ejemplo 2: Bucle for con salida de párrafos numerados

![Ejemplo 2 - Bucle for](assets/img/exec2.png)

### Evidencia 3 — Ejemplo 3: Suma acumulativa 1..100

![Ejemplo 3 - Suma acumulativa](assets/img/exec3.png)

### Evidencia 4 — Ejemplo 4: Atributos dinámicos con bucle

![Ejemplo 4 - Atributos dinámicos](assets/img/exec4.png)

### Evidencia 5 — Ejemplo 5: Fecha y hora del servidor

![Ejemplo 5 - Fecha y hora](assets/img/exec5.png)

### Evidencia 6 — Ejemplo 6: Condicional con Month(Now)

![Ejemplo 6 - Condicional](assets/img/exec6.png)

### Evidencia 7 — Ejemplo 7: Tabla de multiplicar 10×10 generada con bucles anidados

![Ejemplo 7 - Tabla de multiplicar](assets/img/exec7.png)

## 7. Conclusión

Se implementaron y validaron siete ejemplos progresivos de ASP Clásico con VBScript que cubren los fundamentos del lenguaje del lado del servidor:

1. **Paso de HTML puro** — el motor ASP no altera el marcado estándar.
2. **Bucles `<% for %>`** — generación repetitiva de contenido HTML.
3. **Operaciones aritméticas** — lógica de negocio ejecutada en el servidor.
4. **Atributos dinámicos** — interpolación de variables en atributos HTML.
5. **Funciones de sistema** — acceso a fecha/hora del servidor con `date` y `Time`.
6. **Variables y condicionales** — flujo de control con `If/Then/Else`.
7. **Bucles anidados** — generación de tablas HTML complejas desde VBScript.

Cada ejemplo se sirvió exitosamente a través del servidor AxonASP en `localhost:8801`, demostrando la capacidad del ASP Clásico para generar contenido dinámico del lado del servidor antes de entregar la respuesta al cliente.
