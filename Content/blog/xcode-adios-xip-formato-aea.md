---
title: Adiós al .xip: qué cambia al instalar Xcode
subtitle: Apple introduce un nuevo formato de distribución para su entorno de desarrollo. ¿Qué significa este cambio para los desarrolladores iOS?
date: 2026-12-25
author: Raúl Gallego
tags: Xcode, Apple, Desarrollo
image: https://kontroldev.github.io/xcode-xip-aea-blog-card.png
alt: Portada «Adiós al .xip» con el icono de Xcode sobre dos archivos unidos por una flecha: un archivo .xip gris a la izquierda y un archivo .aea azul a la derecha
---

# Adiós al .xip: qué cambia al instalar Xcode

Con la llegada de **Xcode 27.3**, Apple ha anunciado un cambio que puede pasar desapercibido entre las novedades de esta versión, pero que merece nuestra atención: el fin del formato `.xip` como método de distribución de Xcode.

A partir de ahora, Apple apuesta por **Apple Encrypted Archive** (`.aea`), siendo Xcode 27.3 la última versión compatible con el formato anterior.

<nav class="article-toc" aria-label="Contenido de la nota">
<p class="article-toc-title">En esta nota</p>
<ol>
<li><a href="#que-cambia-exactamente">¿Qué cambia exactamente?</a></li>
<li><a href="#me-afecta">¿Me afecta si desarrollo en mi propio Mac?</a></li>
<li><a href="#como-se-extrae">¿Cómo se extrae el nuevo formato?</a></li>
<li><a href="#que-revisar">¿Qué deberíamos revisar?</a></li>
<li><a href="#mi-reflexion">Mi reflexión</a></li>
</ol>
</nav>

<h2 id="que-cambia-exactamente">¿Qué cambia exactamente?</h2>

Hasta ahora, cuando descargábamos Xcode directamente desde el portal de desarrolladores de Apple, estábamos acostumbrados a encontrarnos con un archivo `.xip`, que debíamos extraer antes de poder utilizar la aplicación.

Con el nuevo formato `.aea`, cambia el procedimiento de extracción.

| Hasta ahora | Nuevo formato |
|---|---|
| XIP | AEA |
| `.xip` | `.aea` |
| `xip` | `archiveutil` |

<h2 id="me-afecta">¿Me afecta si desarrollo en mi propio Mac?</h2>

Depende de cómo instales Xcode.

Si normalmente utilizas la Mac App Store para descargar y actualizar Xcode, en principio no deberías apreciar cambios en tu flujo de trabajo.

Sin embargo, si descargas versiones directamente desde Apple Developer, trabajas con distintas versiones de Xcode o automatizas su instalación mediante scripts, conviene familiarizarse con el nuevo formato.

Este cambio tampoco implica que tengamos que modificar el código Swift o los proyectos que ya tenemos desarrollados.

<h2 id="como-se-extrae">¿Cómo se extrae el nuevo formato?</h2>

Apple indica que, para realizar la extracción desde Terminal, debemos utilizar el subcomando:

`archiveutil extractXcodeAEA`

También debemos tener presente que Xcode 27.3 requiere **macOS Tahoe 26.6 o posterior**.

<h2 id="que-revisar">¿Qué deberíamos revisar?</h2>

Es un buen momento para revisar algunos elementos de nuestro entorno de desarrollo:

- Scripts de descarga e instalación de Xcode.
- Herramientas de gestión de distintas versiones.
- Automatizaciones de CI/CD.
- Scripts de limpieza que busquen archivos `.xip`.
- Documentación de configuración de nuestros proyectos.

Especialmente si gestionamos varias versiones de Xcode o utilizamos entornos de compilación automatizados.

<h2 id="mi-reflexion">Mi reflexión</h2>

Como desarrolladores, solemos centrar nuestra atención en las novedades de Swift, SwiftUI y los nuevos frameworks que Apple incorpora a su ecosistema.

Sin embargo, también es importante prestar atención a cómo evolucionan las herramientas con las que trabajamos cada día.

La transición de XIP a AEA no supone una revolución en nuestra forma de programar, pero sí un recordatorio de que mantener actualizado nuestro entorno de desarrollo va mucho más allá de instalar la última versión de Xcode.

Pequeños cambios como este pueden marcar la diferencia entre un entorno preparado para evolucionar y uno que empieza a generar problemas con cada actualización.

## Referencias oficiales

- [Apple Developer — Xcode 27.3 Release Notes](https://developer.apple.com/documentation/xcode-release-notes/xcode-27_3-release-notes)
- [Apple Developer — Xcode: SDKs and system requirements](https://developer.apple.com/xcode/system-requirements)
