# Seguridad y verificación · Parte 3 (T7)

> ✏️ Solo si te toca la parte 3 (la hace quien acabe antes). Si no, borra este fichero.

## Qué he hecho
✏️ 3-5 líneas.

## Documentación que he leído
- Roles and Capabilities: https://wordpress.org/documentation/article/roles-and-capabilities/
- Hardening WordPress: https://developer.wordpress.org/advanced-administration/security/hardening/
- Site Health Screen: https://wordpress.org/documentation/article/site-health-screen/

## Cómo lo he hecho y por qué
1. Roles (todos Editor menos el scrum master): ✏️
2. Plugins y temas borrados (cuáles): ✏️
3. Actualizaciones (qué salió): ✏️
4. Salud del sitio: cada aviso y qué significa: ✏️
5. Vista de móvil: ✏️

## Respuestas a las preguntas de T7
a) ¿Qué puede hacer un Editor y qué no frente a un Administrador? ✏️
b) ¿Por qué se borran los plugins y temas que no se usan? ✏️
c) ¿Qué dos pestañas tiene la Salud del sitio? ✏️

## Comprobación
```
$ whoami; hostname; date
$ sudo docker compose exec db mariadb -u app_butarque -p butarque -e "SELECT user_login, meta_value FROM wp_users JOIN wp_usermeta ON ID=user_id WHERE meta_key='wp_capabilities';"
✏️ salida (un solo administrator)
```

## Problemas
- Error: ✏️ · Causa: ✏️ · Solución: ✏️ · Comprobación: ✏️

## Mi capa
✏️ (si este es tu único fichero, copia aquí el apartado «Mi capa» de portal-ajustes.md)

## Fuentes
WordPress.org. (s. f.). *Roles and capabilities*. WordPress Documentation. https://wordpress.org/documentation/article/roles-and-capabilities/

WordPress.org. (s. f.). *Site health screen*. WordPress Documentation. https://wordpress.org/documentation/article/site-health-screen/
