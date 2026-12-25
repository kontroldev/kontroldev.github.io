# Portfolio y blog de Raúl Gallego

Portfolio profesional y blog de [Raúl Gallego](https://github.com/kontroldev), desarrollador iOS especializado en Swift, SwiftUI y SwiftData.

La web está creada con Swift e [Ignite](https://github.com/twostraws/Ignite), se genera como un sitio completamente estático y se publica mediante GitHub Pages.

**Web:** [kontroldev.github.io](https://kontroldev.github.io)

## Contenido

- Portada profesional con presentación, experiencia, formación y proyectos públicos de GitHub.
- Página de blog independiente en `/blog/`, con las notas ordenadas por fecha.
- Entradas escritas en Markdown.
- Filtros y páginas por etiquetas.
- Tiempo estimado de lectura.
- Índice interno para artículos extensos.
- Versión en inglés (EE. UU.) en `/en/`, con selector ES/EN que abre la misma página en el otro idioma.
- RSS (`/feed.rss` y `/en/feed.rss`), sitemap y metadatos para buscadores y redes sociales.
- Diseño responsive con modos claro y oscuro, inspirado en la estructura del portfolio y blog de Jorge Calderita y adaptado a la identidad azul de KontrolDev.

## Estructura

```text
.
├── .github/workflows/pages.yml
├── Assets/
│   ├── css/main.css
│   ├── og.png
│   ├── refactor-blog-card.svg
│   └── vine-blog-card.svg
├── Content/
│   ├── blog/          (notas en español)
│   └── en/blog/       (traducciones al inglés, mismo nombre de archivo)
├── Includes/
│   ├── theme-toggle.html
│   └── image-viewer.html
├── Sources/RaulGallegoSite/
│   ├── Site.swift
│   ├── ProfileContent.swift
│   ├── SiteLanguage.swift
│   └── EnglishPostProcessor.swift
├── Sources/RaulGallegoPortfolio/
│   └── Generator.swift
├── Package.resolved
├── Package.swift
└── README.md
```

- `Content/blog/` y `Content/en/blog/`: artículos Markdown y sus metadatos en cada idioma.
- `Site.swift`: plantilla, cabecera, pie, blog, filtros, páginas de etiquetas y plantilla de artículo.
- `ProfileContent.swift`: textos de la portada (experiencia, formación y proyectos) en español e inglés.
- `SiteLanguage.swift`: textos de la interfaz en cada idioma y nombres en inglés de las etiquetas.
- `EnglishPostProcessor.swift`: tras publicar, marca las páginas de `/en/` como `en-US`, añade los enlaces `hreflang` y genera `/en/feed.rss`.
- `Assets/css/main.css`: identidad visual y diseño responsive.
- `Assets/*-blog-card.svg`: portadas reutilizadas por las tarjetas y sus artículos.
- `Includes/`: scripts compartidos (cambio de tema y visor de imágenes).
- `Build/`: resultado generado por Ignite; no debe editarse manualmente.

## Añadir una nota

Crea un archivo Markdown dentro de `Content/blog/`:

```yaml
---
title: Título de la nota
subtitle: Una explicación breve.
date: 2026-09-07
author: Raúl Gallego
tags: Swift, SwiftUI, Producto
---

# Título de la nota

Contenido del artículo.
```

El primer encabezado Markdown permite que Ignite identifique correctamente el título y no se repite dentro del cuerpo del artículo.

Al generar la web, Ignite actualiza automáticamente la portada, las páginas de etiquetas, el RSS y el sitemap.

### Versión en inglés

Cada nota tiene su traducción en `Content/en/blog/` con **el mismo nombre de archivo**, que se publica en `/en/blog/<nombre>`. Así el selector ES/EN enlaza una con otra. Mientras una nota no tenga traducción, el selector lleva al blog en inglés.

- `title`, `subtitle`, `alt` y el cuerpo van en inglés.
- `date`, `image` y `tags` son los mismos que en la nota en español. Las etiquetas se escriben **en español** porque sirven de identificador común; en la web en inglés se muestran con su nombre de `TagNames.english` (`SiteLanguage.swift`). Si usas una etiqueta nueva, añade ahí su traducción.
- Los enlaces a otras notas apuntan a `/en/blog/...`.

Los tests (`swift test`) comprueban que cada nota tiene traducción, que coinciden fecha, imagen y etiquetas, y que todas las etiquetas tienen nombre en inglés.

## Generar y revisar en local

Requisitos: macOS 14 o posterior, Swift 6 y Git.

```sh
git clone https://github.com/kontroldev/kontroldev.github.io.git
cd kontroldev.github.io
swift package resolve
swift run
python3 -m http.server 8000 --directory Build
```

Después abre [http://localhost:8000](http://localhost:8000).

También puedes previsualizarla con la herramienta de Ignite:

```sh
ignite run --preview
```

## Publicación

Cada `push` a `main` inicia `.github/workflows/pages.yml`. GitHub Actions genera la web con `swift run -c release` y publica el contenido de `Build/` en GitHub Pages.

## Recursos

- [Ignite](https://github.com/twostraws/Ignite)
- [GitHub Pages](https://docs.github.com/pages)
- [Código fuente de la web](https://github.com/kontroldev/kontroldev.github.io)
