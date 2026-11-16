# Web del ecosistema

Página pública (GitHub Pages) para descargar los instaladores de Windows y Mac y explicar el ecosistema:
la Bitácora, el Screener y los agentes. HTML y CSS a mano, sin dependencias ni compilación.

| Fichero | Qué es |
|---|---|
| `index.html`, `estilos.css` | La página. |
| `img/oscuro/` | Capturas de la Bitácora 2.0 en modo demo con el tema oscuro (1600 × 996): las que usa la página. |
| `img/screener-*.jpg` | Capturas del Screener (solo tiene tema claro). |
| `img/*.jpg` (el resto) | Capturas antiguas de la Bitácora 1.5 con el tema claro. La página no las usa y `.gitignore` las deja fuera del repositorio. |
| `descargas/` | Los dos ZIP del instalador y `version.json`, que la página lee para enseñar la versión. |
| `actualizar_descargas.bat` | Regenera `descargas/` desde `..\instalador-ecosistema`. |

## Publicar por primera vez

1. Crea en GitHub un repositorio **público** (por ejemplo `nooxsjf/ecosistema-web`).
2. Desde esta carpeta: `git init -b main`, `git add -A`, `git commit -m "Web del ecosistema"`,
   `git remote add origin https://github.com/nooxsjf/ecosistema-web.git`, `git push -u origin main`.
3. En el repositorio: Settings › Pages › Source: *Deploy from a branch* › `main` y `/ (root)`.

## Cuando cambie el instalador

Doble clic en `actualizar_descargas.bat` y después commit y push. Si no, la web sigue ofreciendo la versión anterior.

## Antes de publicar

Todo lo que hay aquí es público: revisa que las capturas de `img/` no enseñan nada tuyo que no quieras enseñar.
