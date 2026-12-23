# Web del ecosistema

Página pública (GitHub Pages) para descargar los instaladores de Windows y Mac y explicar el ecosistema:
la Bitácora, el Screener y los agentes. HTML y CSS a mano, sin dependencias ni compilación.

**Web publicada:** https://nooxsjf.github.io/ecosistema-web/

| Fichero | Qué es |
|---|---|
| `index.html`, `estilos.css` | La página. |
| `img/oscuro/` | Capturas de la Bitácora 2.0 en modo demo con el tema oscuro (1600 × 996): las que usa la página. |
| `img/screener-*.jpg` | Capturas del Screener (solo tiene tema claro). |
| `img/*.jpg` (el resto) | Capturas antiguas de la Bitácora 1.5 con el tema claro. La página no las usa y `.gitignore` las deja fuera del repositorio. |
| `descargas/` | Los dos ZIP del instalador y `version.json`, que la página lee para enseñar la versión. |
| `actualizar_descargas.bat` | Regenera `descargas/` desde `..\instalador-ecosistema`. |

## Cómo se publica

El repositorio público `nooxsjf/ecosistema-web` tiene GitHub Pages activado desde la rama `main`, en la raíz
(Settings › Pages › *Deploy from a branch* › `main` y `/ (root)`). Cada push a `main` vuelve a publicar la web
en uno o dos minutos.

## Cuando cambie el instalador

Doble clic en `actualizar_descargas.bat` y después commit y push. Si no, la web sigue ofreciendo la versión anterior.

## Antes de publicar

Todo lo que hay aquí es público: revisa que las capturas de `img/` no enseñan nada tuyo que no quieras enseñar.
