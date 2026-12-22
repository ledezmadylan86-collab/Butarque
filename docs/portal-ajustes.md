## Qué he hecho
Primero he creado las capas, he puesto las zonas horarias y he puesto los enlaces permanentes.

### Cómo lo he hecho
Puse generales con Madrid,
en lectura puse inicio
y en enlaces permanentes puse el nombre.

### Respuestas
a) La hora de Madrid. b) Inicio y Noticias. c) mod_rewrite. d) .htaccess.

### Problemas
El 301 era por el slug, lo arreglé y al final me daba 200 OK.

### Mi capa
Industrias · http://IP-DEL-PORTAL:8080/capas/industrias/
curl -s "http://localhost:8090/api/puntos?capa=industrias-y-tejido-productivo" | python3 -m json.tool --no-ensure-ascii | grep '"titulo"'

### Fuentes
WordPress.org. (s. f.). Settings general screen. https://wordpress.org/documentation/article/settings-general-screen/

WordPress.org. (s. f.). Settings permalinks screen. https://wordpress.org/documentation/article/settings-permalinks-screen/
