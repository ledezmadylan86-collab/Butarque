# Procedimiento de publicación del portal

> ✏️ Escríbelo para que Katia lo siga sin preguntarte. Sin IP real ni contraseñas.

## Dónde está y cómo se entra
- Portal: http://IP-DEL-PORTAL:8080
- Panel: http://IP-DEL-PORTAL:8080/wp-admin
- ✏️ cómo se averigua IP-DEL-PORTAL (la orden) y con qué cuenta entra cada uno

## Cómo se arranca y se para
En la carpeta del portal (`~/butarque-portal`):
```
✏️ orden para arrancar
✏️ orden para ver que los dos servicios están en marcha
✏️ orden para parar
```

## Qué se comprueba antes de publicar
- [ ] La portada abre: ✏️ cómo
- [ ] El menú lleva a todas las páginas sin 404
- [ ] Se ve bien en vista móvil (F12 → icono del móvil)
- [ ] Salud del sitio sin problemas críticos sin explicar
- [ ] `curl -sI http://IP-DEL-PORTAL:8080/capas/ | head -1` da 200 OK

## Qué no se sube nunca
- ✏️ el fichero .env y por qué
- ✏️ contraseñas
- ✏️ la IP real

## Problemas: causa, solución y comprobación
- Error: ✏️ · Causa: ✏️ · Solución: ✏️ · Comprobación: ✏️

## Fuentes
Docker Inc. (s. f.). *docker compose*. Docker Docs. https://docs.docker.com/reference/cli/docker/compose/

WordPress.org. (s. f.). *Site health screen*. WordPress Documentation. https://wordpress.org/documentation/article/site-health-screen/
