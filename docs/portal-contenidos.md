# Parte 2 · Contenidos (T2 y T5)

## Qué he hecho
- T2: creé las páginas «Capas», «Inicio», «La Mesa» y «Noticias», la categoría «Noticias» y la entrada «El portal de la Mesa ya está en marcha».
- T3: obtuve los 3 lugares de mi capa con la API del Mapa vivo y creé la página «Movimientos vecinales y vida en el barrio» (slug «vecinal», dentro de «Capas»). Responde 200 OK.
- T5: ordené el menú (Inicio, La Mesa, Capas con las dos capas dentro, Noticias) y quité las páginas que no correspondían. Todos los enlaces dan 200, sin 404.

## Cómo lo he hecho
- Páginas → Añadir: Capas, Inicio, La Mesa, Noticias (publicadas)
- Entradas → Categorías: Noticias
- Entrada «El portal de la Mesa ya está en marcha» en Noticias
- Apariencia → Editor → Navegación: Inicio, La Mesa, Capas (con las capas dentro), Noticias

Comprobación:
```bash
curl -s "http://IP-DEL-PORTAL:8080/wp-json/wp/v2/pages?_fields=slug"
for p in "" la-mesa capas capas/industrias capas/vecinal noticias; do curl -s -o /dev/null -w "%{http_code} /$p\n" http://IP-DEL-PORTAL:8080/$p/; done
```
Resultado: todas dan 200.

## Preguntas
- Página vs entrada: una página es fija, como «La Mesa» o «Capas»: no tiene fecha ni categoría. Una entrada es como una noticia: tiene fecha y categoría y aparece en un listado, como la noticia del portal en «Noticias».
- Para qué sirve el slug: es el nombre corto al final de la dirección de una página. El de mi capa es «vecinal», así que su dirección es /capas/vecinal/. Hace que la dirección sea corta y fácil de leer.
- Qué devuelve GET /wp/v2/pages: la lista de páginas publicadas en formato JSON. Con curl vi «slug»:«capas», «slug»:«inicio», etc.
- Desde dónde se edita el menú en un tema de bloques: Apariencia → Editor → Navegación.
- Qué pasa en el menú si publico una página nueva: nada por sí solo. La página no aparece en el menú hasta que la añado a mano, como hice con mi página «vecinal».

## Problemas
- La IP de la VM cambió y WordPress redirigía a la antigua. Solución: UPDATE de siteurl y home en wp_options. Comprobación: el portal carga con la IP nueva.

## Mi capa
Movimientos vecinales y vida en el barrio (slug `vecinal`), 3 lugares sacados del Mapa vivo:
```bash
curl -s "localhost:8090/api/puntos?capa=movimientos-vecinales-y-vida-en-el-barrio"
```
URL: http://IP-DEL-PORTAL:8080/capas/vecinal/

## Uso de IA
Usé Claude para entender las preguntas del ticket y los errores que me salieron, y parte de la redacción de este fichero parte de sus explicaciones, que traduje y revisé. Las páginas, la capa, el menú y las comprobaciones los hice yo.

## Fuentes
WordPress.org. (s. f.). *Pages screen*. WordPress Documentation. https://wordpress.org/documentation/article/pages-screen/

WordPress.org. (s. f.). *Pages*. REST API Handbook. https://developer.wordpress.org/rest-api/reference/pages/

Anthropic. (2026). *Claude* [Modelo de lenguaje]. https://claude.ai
