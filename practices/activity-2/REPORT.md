# REPORTE - Servir archivo en servidor local (Windows)

## 1. Datos de la actividad

- Materia: Desarrollo de Aplicaciones Web
- Actividad: Práctica 2 — Servir archivo en servidor local (Windows)
- Alumno: Dante Castelán Carpinteyro
- Fecha: 15 de junio de 2026

## 2. Objetivo

Reafirmar el flujo de servido de contenido estático HTML desde un servidor local en Windows, replicando la práctica anterior para consolidar el mecanismo de entrega de archivos mediante el modelo cliente-servidor.

## 3. Entorno y requisitos

- Sistema operativo: Windows (con servidor local habilitado)
- Tecnologías: HTML5
- Servidor: Servidor local en `127.0.0.1` (puerto por omisión)
- Cliente: Navegador web

## 4. Implementación

El desarrollo se concentra en el archivo principal `index.html` y consiste en un documento HTML5 mínimo con la misma estructura que la práctica anterior.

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

El archivo `index.html` presenta la misma estructura que la actividad anterior:

- **`<!DOCTYPE html>`** — Declaración HTML5.
- **`<html lang="en">`** — Elemento raíz.
- **`<head>`** — Metadatos del documento.
- **`<body>`** — Encabezado `<h1>` y párrafo descriptivo sobre el servidor local.

### 4.2 Validación del entorno de servido

Al mantener la misma estructura que la práctica anterior, se comprueba la reproducibilidad del entorno: el servidor local responde correctamente y el navegador interpreta el documento sin errores, confirmando la correcta configuración del modelo cliente-servidor.

## 5. Ejecución

Acceder desde el navegador a la dirección del servidor local donde se aloja el archivo:

```
http://127.0.0.1:8000/index.html
```

## 6. Evidencias de ejecución

Sección destinada a capturas del funcionamiento del programa.

### Evidencia 1 — Página servida desde localhost

![Página servida desde localhost](assets/img/exec1.png)

### Evidencia 2 — Contenido HTML renderizado en navegador

![Contenido HTML renderizado en navegador](assets/img/exec2.png)

## 7. Conclusión

Se replicó exitosamente el servido de un documento HTML5 desde un servidor local en Windows, confirmando la consistencia del entorno de desarrollo y la correcta interpretación del modelo cliente-servidor. La actividad refuerza los fundamentos necesarios para avanzar hacia contenido dinámico generado del lado del servidor.
