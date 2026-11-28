# REPORTE — El objeto `Request.Form` en ASP Clásico (VBScript)

## 1. Datos de la actividad

- Materia: Desarrollo de Aplicaciones Web
- Actividad: Práctica 4 — El objeto `Request` y el manejo de formularios en ASP Clásico
- Alumno: Dante Castelán Carpinteyro
- Fecha: 19 de junio de 2026

## 2. Objetivo

Explorar el objeto `Request.Form` de ASP Clásico para capturar, procesar e iterar sobre datos enviados desde formularios HTML, incluyendo el manejo de múltiples valores con el mismo nombre, formularios autoprocesados y el uso de estructuras de control (`For Each`, `For`, condicionales) para generar respuestas dinámicas del lado del servidor.

## 3. Entorno

- Lenguaje: VBScript (ASP Clásico)

## 4. Implementación

El desarrollo se compone de cuatro ejemplos que demuestran distintas técnicas de uso del objeto `Request.Form` en ASP Clásico.

### 4.1 Ejemplo 8 — Formulario HTML y procesador ASP separados

Este ejemplo muestra la arquitectura clásica de dos archivos: un formulario HTML envía datos a un archivo `.asp` que los procesa y los muestra.

**Archivo `example-8a.html`** — formulario de captura:

```html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejemplo sencillo 8 (formulario)</title>
</head>
<body>
    <h3>Elección de salarios</h3>
    <form action="example-8.asp" method="post">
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
</body>
</html>
```

**Archivo `example-8.asp`** — procesador que muestra los datos recibidos:

```asp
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
```

El formulario envía los datos por método POST y el ASP los recupera mediante `Request.Form("campo")`. Para los seminarios, que comparten el mismo nombre `seminars`, se accede por índice ordinal: `(1)` a `(4)`.

**Evidencia:**

![Ejemplo 8 - Formulario y resultados](assets/img/exec1.png)

### 4.2 Ejemplo 9 — Formulario autoprocesado en un solo ASP

Este ejemplo unifica el formulario y su procesador en un solo archivo `.asp`. Si no se han enviado datos, se muestra el formulario; de lo contrario, se muestran los resultados.

```asp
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
    <form action="example-8.asp" method="post">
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
```

La condición `If Request.Form.Count = 0 Then` evalúa si la colección está vacía. En la primera petición (GET) no hay datos y se muestra el formulario. Al enviarlo (POST), la colección contiene los campos y se ejecuta la rama `Else`.

**Evidencia:**

![Ejemplo 9 - Autoprocesado](assets/img/exec2.png)

### 4.3 Ejemplo 10 — Iteración dinámica con `For Each`

Este ejemplo emplea un bucle `For Each V_Entrada In Request.Form` para recorrer dinámicamente todos los campos recibidos, sin importar su nombre o cantidad, junto con un bucle anidado para los valores múltiples.

```asp
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejemplo simple 10</title>
</head>
<body>
    <H1> Datos introducidos por el usuario:</H1><BR>
    <% for each V_Entrada in Request.Form
        for Indice=1 to Request.Form(V_Entrada).Count %>
    <%=V_Entrada%> =
    <%=Request.Form(V_Entrada)(Indice)%><BR>
    <%next
    next %>
    <BR><H2> Todo junto: </H2><BR>
    <%=Request.Form%><BR><BR>
</body>
</html>
```

El primer bucle itera sobre cada nombre de campo (`V_Entrada`). El segundo bucle itera sobre los valores de ese campo (útil cuando hay múltiples valores con el mismo nombre, como `seminars`). Al final se imprime la colección completa con `Request.Form`, que muestra los pares `nombre=valor` en formato de cadena URL.

**Evidencia:**

![Ejemplo 10 - For Each](assets/img/exec3.png)

### 4.4 Ejemplo 11 — Formulario autoprocesado con condicionales y `For Each`

Este ejemplo implementa un formulario de configuración de automóvil con diversos tipos de controles HTML (texto, checkbox, select, radio, textarea) y lógica condicional en el servidor.

```asp
<%@ Language="VBScript" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <title>Ejemplo simple 11 Corregido</title>
    </head>

    <body bgcolor="#FFFFFF">
        <% If Request.Form.Count=0 Then %>
            <p align="center">
                <font color="#000080" size="5">ELIJA SU AUTOMOVIL</font>
            </p>
            <form method="POST" action="example-11.asp">
                <table width="100%">
                    <tr>
                        <td>
                            <font color="Blue" size="4"><u>Color</u></font>
                            <input type="text" size="10" maxlength="256" name="Color">
                        </td>
                        <td>
                            <font color="Blue" size="4"><u>Motorización</u></font>
                            <input type="checkbox" name="Diesel" value="SI">Diesel
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <font color="Blue" size="4"><u>Marca</u></font>
                            <select name="Marca" size="1">
                                <option>AUDI</option>
                                <option>BMW</option>
                                <option>FIAT</option>
                                <option>OPEL</option>
                                <option>PEUGEOT</option>
                                <option>RENAULT</option>
                                <option>SEAT</option>
                                <option>TOYOTA</option>
                            </select>
                        </td>
                        <td>
                            <font color="Blue" size="4"><u>Gama</u></font>
                            <input type="radio" name="Gama" value="GamaBaja">Baja
                            <input type="radio" checked name="Gama" value="GamaMedia">Media
                            <input type="radio" name="Gama" value="GamaAlta">Alta
                        </td>
                    </tr>
                    <tr>
                        <td> <textarea name="Comentarios" rows="2" cols="32">Introduzca aquí sus comentarios</textarea>
                        </td>
                        <td><br>
                            <p align="center">
                                <input type="submit" name="BotonEnvio" value="Envio">
                                <input type="reset" name="BotonInicializar" value="Inicializar">
                            </p>
                        </td>
                    </tr>
                </table>
            </form>
            <% Else %>
                <h1>Datos introducidos por el usuario:</h1><br>
                <%
                For Each V_Entrada In Request.Form
                    For Indice = 1 To Request.Form(V_Entrada).Count
                        Response.Write V_Entrada & ": " & Request.Form(V_Entrada)(Indice) & "<br>"
                    Next
                Next

                If (Request.Form("Marca") = "AUDI") And (Request.Form("Diesel") = "SI") Then
                %>
                    <br> Ha elegido usted un buen coche <br>
                    <% If Request.Form("Gama") <> "GamaAlta" Then %>
                        aunque no sea de la gama alta
                    <% End If %>
                <% End If %>
            <% End If %>
    </body>

    </html>
```

En la rama `Else`, el bucle `For Each` itera sobre todos los campos y los muestra. Posteriormente, una condición evalúa si la marca es "AUDI" y el Diesel está marcado como "SI"; de ser cierto, muestra "Ha elegido usted un buen coche". Si además la gama no es "GamaAlta", añade "aunque no sea de la gama alta". Esto demuestra la combinación de `Request.Form` con lógica condicional del lado del servidor.

**Evidencia:**

![Ejemplo 11 - Configuración de coche](assets/img/exec4.png)

## 5. Conclusión

Se implementaron y validaron cuatro ejemplos de ASP Clásico con VBScript que cubren el uso del objeto `Request.Form` para el procesamiento de formularios HTML:

1. **Formulario y procesador separados** — arquitectura clásica de dos archivos con acceso a campos por nombre e índice.
2. **Formulario autoprocesado** — un solo archivo `.asp` que decide si mostrar el formulario o los resultados según la presencia de datos.
3. **Iteración dinámica con `For Each`** — recorrido genérico de todos los campos enviados, incluyendo múltiples valores con el mismo nombre.
4. **Formulario complejo con condicionales** — combinación de diversos controles HTML (texto, checkbox, select, radio, textarea) con lógica condicional anidada en el servidor.

Cada ejemplo se sirvió exitosamente, demostrando la capacidad del objeto `Request` de ASP Clásico para capturar y procesar datos de formularios del lado del servidor y generar respuestas HTML dinámicas condicionadas por la entrada del usuario.
