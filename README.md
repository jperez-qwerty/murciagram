# MurciaGram · El Pinterest de la Región de Murcia

Galería visual (estilo Pinterest) que promociona el patrimonio histórico, natural y gastronómico de los municipios de la Región de Murcia. Práctica obligatoria de **CSS3 · Diseño de Interfaces**: HTML5 semántico, mobile-first, Grid + Flexbox, microinteracciones y optimización de imágenes.

🔗 **Demo:** `https://TU-USUARIO.github.io/murciagram/` *(sustituir tras el despliegue)*

## Estructura

```
index.html
css/styles.css
assets/raw/        ← fotos originales
assets/img/        ← variantes -mobile (400px) y -desktop (1000px)
scripts/           ← optimize-images.sh / .ps1 (ImageMagick)
.vscode/tasks.json ← tarea de automatización
```

## Requisitos cumplidos

| Requisito | Implementación |
|---|---|
| HTML semántico | `header`, `nav`, `main`, `aside`, `footer`, `section`, `article`, `figure`; sin `div` |
| SEO / meta | `viewport`, `description`, `robots index, follow`, Open Graph básico |
| Mobile-first | CSS base = móvil (<600px), una columna con Flexbox |
| Rangos modernos | `(width >= 600px) and (width <= 800px)` y `(width > 800px)`; sin `min-width`/`max-width` |
| Tableta | Grid de 2 columnas |
| Escritorio | Grid de página (header, aside fijo de 15rem, main, footer) + galería Flexbox fluida |
| Impresión | `@media print`: sin aside ni botones, fondo blanco, texto serif legible |
| Cards | Borde sutil, `border-radius`, `box-shadow` en dos capas |
| Hover / foco | `transition` + `transform: scale()` con `cubic-bezier` personalizadas (`:hover` y `:focus-within`) |
| Efecto permanente | Checkbox oculto + `:checked`: botón, borde, imagen e insignia cambian; contador CSS en el aside |
| Overlay Pinterest | Oculto por defecto; al hover oscurece la imagen y muestra texto, icono «me gusta» y enlace a la web oficial |
| `<picture>` | `source media="(width <= 600px)"` → `-mobile.jpg`; `img` → `-desktop.jpg` |
| Carga diferida | `loading="lazy"` (la primera imagen es `eager` por rendimiento) |

## Automatización de imágenes (ImageMagick)

1. Instala ImageMagick (`brew install imagemagick`, `sudo apt install imagemagick` o desde imagemagick.org en Windows).
2. Copia tus fotos originales en `assets/raw/` (jpg, png o webp).
3. En VS Code: **Terminal → Ejecutar tarea… → «Optimizar imágenes (ImageMagick)»** (o `Ctrl+Shift+B`).

La tarea (`.vscode/tasks.json`) recorre `assets/raw/` y genera en `assets/img/` `nombre-mobile.jpg` (400px) y `nombre-desktop.jpg` (1000px) con comandos equivalentes a:

```bash
magick foto.jpg -resize 400x  nombre-mobile.jpg
magick foto.jpg -resize 1000x nombre-desktop.jpg
```

En Windows usa `optimize-images.ps1`; en macOS/Linux, `optimize-images.sh`.

> Las imágenes incluidas son **ilustraciones de marcador de posición**. Sustitúyelas por fotos reales (Unsplash / Pixabay) con el mismo nombre en `assets/raw/` y vuelve a ejecutar la tarea.

## Preparado para la fase JavaScript

- Cada tarjeta: `data-id`, `data-category`, `data-likes`.
- Botón `.btn-like` con `aria-pressed` y estilos para corazón relleno.
- Clase `.card.is-liked` → `--order: -1`, que sube la tarjeta a la primera posición del Flexbox/Grid sin tocar el DOM.

## Despliegue

GitHub Pages: *Settings → Pages → Deploy from a branch → `main` / root*. Después, actualiza las URLs `og:url` y `og:image` de `index.html` y el enlace de la demo de este README.
