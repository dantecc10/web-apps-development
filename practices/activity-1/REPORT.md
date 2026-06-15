# REPORTE - Servir archivo en servidor local (Windows)

## 1. Datos de la actividad

- Materia: Desarrollo de Aplicaciones Web
- Actividad: Práctica 1 — Servir archivo en servidor local (Windows)
- Alumno: Dante Castelán Carpinteyro
- Fecha: 15 de junio de 2026

## 2. Objetivo

Crear un documento HTML simple y servirlo desde un servidor local en Windows, utilizando `localhost` como punto de acceso para validar el funcionamiento del modelo cliente-servidor en un entorno de desarrollo web.

## 3. Entorno y requisitos

- Sistema operativo: Windows (con servidor local habilitado)
- Tecnologías: HTML5
- Servidor: Servidor local en `127.0.0.1` (puerto por omisión)
- Cliente: Navegador web

## 4. Implementación

El desarrollo se concentra en el archivo principal `index.html` y consiste en un documento HTML5 mínimo que anuncia el propósito de la práctica.

```html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Desarrollo de Aplicaciones Móviles</title>
</head>
<body>
    <h1>Práctica 1: Servir archivo en servidor local (Windows)</h1>
    <p>Esta página está servida de forma local usando el servidor local disponible en <b>127.0.0.1</b>, usando el puerto.</p>
</body>
</html>
```

### 4.1 Estructura del documento

El archivo `index.html` sigue la estructura básica de todo documento HTML5:

- **`<!DOCTYPE html>`** — Declaración de tipo de documento para HTML5.
- **`<html lang="en">`** — Elemento raíz con atributo de idioma.
- **`<head>`** — Metadatos: codificación UTF-8, viewport para responsividad y título de la página.
- **`<body>`** — Contenido visible: un encabezado `<h1>` con el título de la práctica y un párrafo `<p>` que describe el mecanismo de servido local.

### 4.2 Propósito del servidor local

La página se sirve desde un servidor local montado en `127.0.0.1`, lo que permite al navegador interpretar el archivo como si estuviera publicado en un entorno de producción, validando así la comunicación cliente-servidor sin necesidad de conexión a internet.

## 5. Ejecución

Colocar el archivo `index.html` en el directorio servido por el servidor local y acceder desde el navegador:

```
http://127.0.0.1:8000/index.html
```

O bien, según la configuración del servidor:

```
http://localhost/index.html
```

## 6. Evidencias de ejecución

Sección destinada a capturas del funcionamiento del programa.

### Evidencia 1 — Página servida desde localhost

![Página servida desde localhost](assets/img/exec1.png)

### Evidencia 2 — Navegador mostrando el contenido HTML

![Navegador mostrando el contenido HTML](assets/img/exec2.png)

## 7. Conclusión

Se creó y sirvió exitosamente un documento HTML5 desde un servidor local en Windows, demostrando el flujo básico del modelo cliente-servidor. La página se despliega correctamente en el navegador al acceder mediante `127.0.0.1`, validando la entrega de contenido estático desde un servidor local.
