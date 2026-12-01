# Ajustes del portal · Parte 1 (T4)

> ✏️ Escribe con tus palabras. Borra las líneas ✏️. Ni contraseñas ni la IP real: usa IP-DEL-PORTAL.

## Qué he hecho
✏️ 3-5 líneas: título, descripción, zona horaria, portada fija y URL amigables.

## Documentación que he leído
- Settings General Screen: https://wordpress.org/documentation/article/settings-general-screen/
- Create a static front page: https://wordpress.org/documentation/article/create-a-static-front-page/
- Settings Permalinks Screen: https://wordpress.org/documentation/article/settings-permalinks-screen/

## Cómo lo he hecho y por qué
1. Ajustes → Generales: ✏️ qué pusiste y por qué
2. Ajustes → Lectura: ✏️ …
3. Ajustes → Enlaces permanentes: ✏️ …

## Respuestas a las preguntas de T4
a) ¿Para qué sirve la zona horaria? ✏️
b) ¿Qué dos páginas se eligen para tener una portada fija? ✏️
c) ¿Qué módulo de Apache hace falta para las URL amigables? ✏️
d) ¿Qué fichero escribe WordPress para que funcionen? ✏️

## Comprobación
```
$ whoami; hostname; date
✏️ pega la salida
$ curl -sI http://IP-DEL-PORTAL:8080/capas/ | head -1
✏️ pega la salida (tiene que ser 200 OK)
```

## Problemas
- Error: ✏️ tal cual · Causa: ✏️ · Solución: ✏️ · Comprobación: ✏️

## Mi capa
- Capa: Industrias → página «Industrias y tejido productivo», slug `industrias`
- Orden con la que saqué los lugares:
```
curl -s "http://localhost:8090/api/puntos?capa=industrias-y-tejido-productivo" | python3 -m json.tool --no-ensure-ascii | grep '"titulo"'
```
- Salida: ✏️ pega los 4 títulos
- URL de mi página: http://IP-DEL-PORTAL:8080/capas/industrias/

## Fuentes
WordPress.org. (s. f.). *Settings general screen*. WordPress Documentation. https://wordpress.org/documentation/article/settings-general-screen/

WordPress.org. (s. f.). *Settings permalinks screen*. WordPress Documentation. https://wordpress.org/documentation/article/settings-permalinks-screen/

✏️ Si usas IA, añade aquí también su cita APA, por ejemplo: Anthropic. (2026). *Claude* [Modelo de lenguaje]. https://claude.ai
