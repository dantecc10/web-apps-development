# REPORTE - Fundamentos de ASP Clásico (VBScript)

## 1. Datos de la actividad

- Materia: Desarrollo de Aplicaciones Web
- Actividad: Práctica 3 — Ejemplos de ASP Clásico con VBScript
- Alumno: Dante Castelán Carpinteyro
- Fecha: 15 de junio de 2026

## 2. Objetivo

Explorar los fundamentos de ASP Clásico (Active Server Pages) con VBScript mediante siete ejemplos progresivos que abarcan desde el paso de HTML puro por el servidor hasta la generación dinámica de tablas con estructuras de control anidadas, validando el procesamiento del lado del servidor a través del motor AxonASP.

## 3. Entorno

- Servidor ASP: AxonASP (puerto `8801`)
- Lenguaje: VBScript (ASP Clásico)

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

**Salida generada:**

```html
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

**Salida generada:**

```html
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
            <p>Este es el párrafo número 1</p>
            <p>Este es el párrafo número 2</p>
            <p>Este es el párrafo número 3</p>
    </body>
</html>
```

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

**Salida generada:**

```html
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
        5050    </p>

</body>

</html>
```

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

**Salida generada:**

```html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejemplo simple 4</title>
</head>
<body>
            <font size="3">Hola a todos</font>
            <font size="4">Hola a todos</font>
            <font size="5">Hola a todos</font>
            <font size="6">Hola a todos</font>
            <font size="7">Hola a todos</font>
    </body>
</html>
```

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

**Salida generada:**

```html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejemplo 5</title>
</head>
<body>
    Hola, hoy es día 6/15/2026, hora 6:45:30 PM</body>
</html>
```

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

**Salida generada:**

```html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejemplo simple 6</title>
</head>
<body>
        
    <p>¡Qué importa el calor cuando tenemos vacaciones!</p>
</body>
</html>
```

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

**Salida generada:**

```html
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
                    <tr>
                                    <td>1</td>
                                    <td>2</td>
                                    <td>3</td>
                                    <td>4</td>
                                    <td>5</td>
                                    <td>6</td>
                                    <td>7</td>
                                    <td>8</td>
                                    <td>9</td>
                                    <td>10</td>
                            </tr>
                    <tr>
                                    <td>2</td>
                                    <td>4</td>
                                    <td>6</td>
                                    <td>8</td>
                                    <td>10</td>
                                    <td>12</td>
                                    <td>14</td>
                                    <td>16</td>
                                    <td>18</td>
                                    <td>20</td>
                            </tr>
                    <tr>
                                    <td>3</td>
                                    <td>6</td>
                                    <td>9</td>
                                    <td>12</td>
                                    <td>15</td>
                                    <td>18</td>
                                    <td>21</td>
                                    <td>24</td>
                                    <td>27</td>
                                    <td>30</td>
                            </tr>
                    <tr>
                                    <td>4</td>
                                    <td>8</td>
                                    <td>12</td>
                                    <td>16</td>
                                    <td>20</td>
                                    <td>24</td>
                                    <td>28</td>
                                    <td>32</td>
                                    <td>36</td>
                                    <td>40</td>
                            </tr>
                    <tr>
                                    <td>5</td>
                                    <td>10</td>
                                    <td>15</td>
                                    <td>20</td>
                                    <td>25</td>
                                    <td>30</td>
                                    <td>35</td>
                                    <td>40</td>
                                    <td>45</td>
                                    <td>50</td>
                            </tr>
                    <tr>
                                    <td>6</td>
                                    <td>12</td>
                                    <td>18</td>
                                    <td>24</td>
                                    <td>30</td>
                                    <td>36</td>
                                    <td>42</td>
                                    <td>48</td>
                                    <td>54</td>
                                    <td>60</td>
                            </tr>
                    <tr>
                                    <td>7</td>
                                    <td>14</td>
                                    <td>21</td>
                                    <td>28</td>
                                    <td>35</td>
                                    <td>42</td>
                                    <td>49</td>
                                    <td>56</td>
                                    <td>63</td>
                                    <td>70</td>
                            </tr>
                    <tr>
                                    <td>8</td>
                                    <td>16</td>
                                    <td>24</td>
                                    <td>32</td>
                                    <td>40</td>
                                    <td>48</td>
                                    <td>56</td>
                                    <td>64</td>
                                    <td>72</td>
                                    <td>80</td>
                            </tr>
                    <tr>
                                    <td>9</td>
                                    <td>18</td>
                                    <td>27</td>
                                    <td>36</td>
                                    <td>45</td>
                                    <td>54</td>
                                    <td>63</td>
                                    <td>72</td>
                                    <td>81</td>
                                    <td>90</td>
                            </tr>
                    <tr>
                                    <td>10</td>
                                    <td>20</td>
                                    <td>30</td>
                                    <td>40</td>
                                    <td>50</td>
                                    <td>60</td>
                                    <td>70</td>
                                    <td>80</td>
                                    <td>90</td>
                                    <td>100</td>
                            </tr>
        </body>
</html>
```

## 5. Ejecución

Cada ejemplo se ejecutó abriendo el archivo `.asp` correspondiente en el navegador a través del servidor local.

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
