# Web del ecosistema

Página pública (GitHub Pages) para descargar los instaladores de Windows y Mac y explicar el ecosistema:
la Bitácora, el Screener, los agentes y la lanzadera de servicios. HTML y CSS a mano, sin dependencias ni compilación.

**Web publicada:** https://nooxsjf.github.io/ecosistema-web/

| Fichero | Qué es |
|---|---|
| `index.html`, `estilos.css` | La página. |
| `img/oscuro/` | Capturas de la Bitácora 2.0 en modo demo con el tema oscuro (1600 × 996): las que usa la página. |
| `img/screener-*.jpg` | Capturas del Screener (solo tiene tema claro). |
| `img/oscuro/lanzadera.jpg` | Captura de la lanzadera de servicios (1600 × 1248, ventana completa con solo la Bitácora financiera). |
| `img/*.jpg` (el resto) | Capturas antiguas de la Bitácora 1.5 con el tema claro. La página no las usa y `.gitignore` las deja fuera del repositorio. |
| `descargas/` | Los dos ZIP del instalador y `version.json`, que la página lee para enseñar la versión. |
| `actualizar_descargas.bat` | Regenera `descargas/` y la versión de `index.html` desde `..\instalador-ecosistema`. Lo lanza el hook del instalador. |

## Cómo se publica

El repositorio público `nooxsjf/ecosistema-web` tiene GitHub Pages activado desde la rama `main`, en la raíz
(Settings › Pages › *Deploy from a branch* › `main` y `/ (root)`). Cada push a `main` vuelve a publicar la web
en uno o dos minutos.

## Cuando cambie el instalador

No hay que hacer nada: los hooks de `instalador-ecosistema` lo hacen solos.

- **Commit en el instalador** (`post-commit`): lanza `actualizar_descargas.ps1`, que regenera los ZIP, `version.json`
  y la versión escrita en `index.html`, y hace commit aquí.
- **Push del instalador** (`pre-push`): sube también esta web si tiene commits sin subir.

Si el hook avisa de que se ha saltado la web (cambios sin commit en el instalador o en esta carpeta), doble clic en
`actualizar_descargas.bat` cuando esté todo en commit, y después commit y push aquí.

## Antes de publicar

Todo lo que hay aquí es público: revisa que las capturas de `img/` no enseñan nada tuyo que no quieras enseñar.
