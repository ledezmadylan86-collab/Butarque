USUARIO=TU-USUARIO-DE-GITHUB   # <- cámbialo antes de pegar (ej: dylanledezma)

mkdir -p docs/reunion-mesa docs/reportes/img

# Solo crea el fichero si no existe (no te borra nada)
nuevo() { [ -e "$1" ] && echo "YA EXISTE, no lo toco: $1" || { cat > "$1"; echo "creado: $1"; }; }

nuevo docs/reunion-mesa/acta-01-12.md <<'EOF'
# Acta de la reunión con la Mesa · 01/12/2026

## Asistentes
- (nombres del grupo y de la Mesa)

## Preguntas y respuestas
### Pregunta 1: (lo que preguntamos)
Respuesta de la Mesa: «(sus palabras exactas)»

### Pregunta 2: (…)
Respuesta de la Mesa: «(…)»

## Comentarios de la Mesa sobre lo que ya tenemos
- «(…)»

## Acuerdos
- (…)
EOF

nuevo docs/requisitos-mesa.md <<'EOF'
# Requisitos nuevos de la Mesa (RN)

## RN-1 · (título corto)
Pregunta que hicimos:    (…)
Lo que dijo la Mesa:     «(sus palabras)»
Qué pide para el portal: (…)
Propuesta de solución:   (cómo lo haríamos y con qué: una página, un rol, una copia…)
RA y sprint:             (RA2 sprint 4 · RA3 sprint 5 · …)
Responsable:             dylan
EOF

nuevo docs/portal-ajustes.md <<'EOF'
# Ajustes del portal (parte 1)

## Qué he hecho
(con tus palabras: título, descripción, zona horaria, portada fija, URL amigables)

## Documentación que he leído
- Settings General Screen: https://wordpress.org/documentation/article/settings-general-screen/
- Create a static front page: https://wordpress.org/documentation/article/create-a-static-front-page/
- Settings Permalinks Screen: https://wordpress.org/documentation/article/settings-permalinks-screen/

## Cómo lo he hecho y por qué
1. Ajustes → Generales: (qué pusiste y por qué)
2. Ajustes → Lectura: (qué pusiste y por qué)
3. Ajustes → Enlaces permanentes: (qué pusiste y por qué)

## Respuestas a las preguntas
a) ¿Para qué sirve la zona horaria? (…)
b) ¿Qué dos páginas se eligen para tener una portada fija? (…)
c) ¿Qué módulo de Apache hace falta para las URL amigables? (…)
d) ¿Qué fichero escribe WordPress para que funcionen? (…)

## Comprobación
```
$ whoami; hostname; date
(pega la salida)
$ curl -sI http://IP-DEL-PORTAL:8080/capas/ | head -1
(pega la salida)
```

## Problemas
- Error: (tal cual) · Causa: (…) · Solución: (…) · Comprobación: (…)

## Mi capa
- Capa: Industrias → página «Industrias y tejido productivo», slug `industrias`
- Orden con la que saqué los lugares:
```
curl -s "http://localhost:8090/api/puntos?capa=industrias-y-tejido-productivo" | python3 -m json.tool --no-ensure-ascii | grep '"titulo"'
(pega la salida: tienen que salir 4 lugares)
```
- URL: http://IP-DEL-PORTAL:8080/capas/industrias/

## Fuentes
WordPress.org. (s. f.). Settings general screen. WordPress Documentation. https://wordpress.org/documentation/article/settings-general-screen/

WordPress.org. (s. f.). Settings permalinks screen. WordPress Documentation. https://wordpress.org/documentation/article/settings-permalinks-screen/
EOF

nuevo docs/portal-publicacion.md <<'EOF'
# Procedimiento de publicación del portal

## Dónde está y cómo se entra
(IP-DEL-PORTAL:8080 y /wp-admin — sin la IP real)

## Cómo se arranca y se para
(las órdenes, en la carpeta del portal)

## Qué se comprueba antes de publicar
(portada, menú, móvil, Salud del sitio, /capas/ da 200)

## Qué no se sube nunca
(.env, contraseñas, IP real)

## Problemas: causa, solución y comprobación
(…)
EOF

nuevo docs/reportes/sprint4-$USUARIO.md <<'EOF'
# Reporte · Sprint 4 · Dylan · Tickets que he hecho: T0, T1, T3, T4, T9, T10

## Qué he hecho
(3-5 líneas, con tus palabras)

## Cómo lo he hecho
(órdenes y pantallas, en orden)

## Evidencias
```
$ whoami; hostname; date
(salida)
$ sudo docker compose ps
(salida)
```
![Mi página de capa con mi usuario](img/sprint4-USUARIO-1.png)

## Qué me falló
(el error tal cual, causa, solución y comprobación)

## Qué no he entendido
(una cosa concreta)

## Uso de IA
(qué le pregunté y qué hice yo después)
EOF

touch docs/reportes/img/.gitkeep
ls -R docs
