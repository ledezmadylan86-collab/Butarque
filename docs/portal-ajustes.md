# Ajustes del portal · Parte 1 (T4) · Dylan

## Qué he hecho
(1-2 líneas con tus palabras)

## Documentación que he leído
- https://wordpress.org/documentation/article/settings-general-screen/
- https://wordpress.org/documentation/article/create-a-static-front-page/
- https://wordpress.org/documentation/article/settings-permalinks-screen/

## Cómo lo he hecho
- Ajustes → Generales: título «Mesa de Butarque», descripción «El barrio de Butarque, capa a capa», zona horaria Madrid.
- Ajustes → Lectura: portada estática Inicio, página de entradas Noticias.
- Ajustes → Enlaces permanentes: Nombre de la entrada.
- Por qué: (1 línea con tus palabras)

## Respuestas
a) ¿Para qué sirve la zona horaria? 
b) ¿Qué dos páginas se eligen para la portada fija? 
c) ¿Qué módulo de Apache hace falta para las URL amigables? 
d) ¿Qué fichero escribe WordPress para que funcionen? 

## Comprobación
    $ whoami; hostname; date
    madrid
    iaw-dylan
    mar 01 dic 2026 19:42:56 UTC
    $ curl -sI http://IP-DEL-PORTAL:8080/capas/ | head -1
    HTTP/1.1 200 OK

## Problemas
- Error: `/capas/industrias/` daba `HTTP/1.1 301 Moved Permanently`.
- Causa: 
- Solución: 
- Comprobación: `curl -sI http://IP-DEL-PORTAL:8080/capas/industrias/ | head -1` → `HTTP/1.1 200 OK` (19:45:55 UTC)

## Mi capa
- Capa: Industrias · Página: Industrias y tejido productivo · madre: Capas · slug: industrias
- URL: http://IP-DEL-PORTAL:8080/capas/industrias/
- Orden:

      curl -s "http://localhost:8090/api/puntos?capa=industrias-y-tejido-productivo" | python3 -m json.tool --no-ensure-ascii | grep '"titulo"'

- Lugares (4): La Copa de Villaverde · Desarrollo Industrial I · Desarrollo Industrial II · Las fábricas eran vecinas

## Fuentes
WordPress.org. (s. f.). *Settings general screen*. WordPress Documentation. https://wordpress.org/documentation/article/settings-general-screen/

WordPress.org. (s. f.). *Settings permalinks screen*. WordPress Documentation. https://wordpress.org/documentation/article/settings-permalinks-screen/

WordPress.org. (s. f.). *Pages screen*. WordPress Documentation. https://wordpress.org/documentation/article/pages-screen/
