# Reporte · Sprint 4 · Katia · T0 (RN), T1, T2, T3, T5, T8

## Qué he hecho
01/12

Resolví un conflicto de git en mi rama katia (el fichero php2shell-actualizacion.md): me quedé con la versión de main.
Hice de scrum máster porque Abdel faltó: arranqué el portal de WordPress del grupo en mi VM con Docker.
Arreglé el acceso a WordPress: redirigía a localhost, y restablecí la contraseña del admin desde MariaDB.
Creé las cuentas de usuario del grupo.
Escribí mi RN en requisitos-mesa.md.
T2: creé las páginas Capas, Inicio, La Mesa y Noticias, la categoría Noticias y la entrada «El portal de la Mesa ya está en marcha».

22/12

Subí a GitHub el borrador de mi reporte.
Arreglé el portal después del cambio de IP de la VM: actualicé siteurl y home en la base de datos.
T3: saqué los 3 lugares de mi capa del Mapa vivo y creé la página «Movimientos vecinales y vida en el barrio» (slug vecinal, dentro de Capas).
T5: ordené el menú (Inicio, La Mesa, Capas con las capas dentro, Noticias). Todos los enlaces dan 200.
T8: escribí portal-contenidos.md y el reporte.
Resolví un fallo de DNS de la VM para poder hacer git pull.

## Cómo lo he hecho
1. Resolví el conflicto de git: `git checkout --theirs -- docs/php2shell-actualizacion.md`, luego `git add` y `git commit`
2. Arranqué el portal en mi VM: `sudo docker compose up -d` y `sudo docker compose ps`
3. Restablecí la contraseña del admin desde MariaDB (`UPDATE wp_users`)
4. Creé las cuentas en Usuarios → Añadir nuevo
5. Páginas → Añadir página: Capas (la primera), Inicio, La Mesa y Noticias
6. Entradas → Categorías: Noticias, y la entrada «El portal de la Mesa ya está en marcha»
7. Cambié la IP guardada en WordPress (`UPDATE wp_options` de `siteurl` y `home`)
8. Saqué los lugares de mi capa: `curl -s "localhost:8090/api/puntos?capa=movimientos-vecinales-y-vida-en-el-barrio"`
9. Creé la página «Movimientos vecinales y vida en el barrio» (slug `vecinal`, superior Capas)
10. Apariencia → Editor → Navegación: Inicio, La Mesa, Capas (con las capas dentro), Noticias
11. Comprobé las páginas y los enlaces:
```bash
curl -s "http://IP-DEL-PORTAL:8080/wp-json/wp/v2/pages?_fields=slug"
for p in "" la-mesa capas capas/industrias capas/vecinal noticias; do curl -s -o /dev/null -w "%{http_code} /$p\n" http://IP-DEL-PORTAL:8080/$p/; done
```
Todas dan 200.

## Evidencias
<img width="1920" height="2088" alt="sprint4-katia-1" src="https://github.com/user-attachments/assets/ea9e4266-7744-41d1-8bfc-9f57385984f4" />
<img width="1920" height="2088" alt="sprint4-katia-5" src="https://github.com/user-attachments/assets/84b42d6c-17d8-4520-9654-7cea37ede4ce" />
<img width="1920" height="2088" alt="sprint4-katia-4" src="https://github.com/user-attachments/assets/3e69a258-9b3c-4561-9c1a-2da1cd98587a" />
<img width="1920" height="2088" alt="sprint4-katia-3" src="https://github.com/user-attachments/assets/25b45442-a309-489a-85c9-966c95120cc9" />
<img width="1920" height="2088" alt="sprint4-katia-2" src="https://github.com/user-attachments/assets/fe493206-2bbe-45a4-a56b-d75674f393dd" />

## Qué me falló
1. **Conflicto de git.** Al hacer `git merge main` salió `error: Merging is not possible because you have unmerged files`. Causa: `docs/php2shell-actualizacion.md` tenía un contenido distinto en mi rama `katia` y en `main`, y git no sabía cuál quedarse. Solución: `git checkout --theirs -- docs/php2shell-actualizacion.md` para quedarme con la versión de `main`, y luego `git add` y `git commit`. Comprobación: `git status` dio «working tree clean» y `git merge main` dio «Already up to date».
2. **No recordaba la contraseña del admin.** No podía entrar en `wp-admin`. Causa: no tenía guardada la contraseña del sprint 3. Solución: la restablecí en MariaDB con `UPDATE wp_users SET user_pass=MD5('…') WHERE ID=1;`. El primer intento dio `event not found` porque bash interpreta `!` como expansión del historial; quité el `!` y funcionó. Comprobación: entré en `wp-admin` y cambié la contraseña por una fuerte desde mi perfil.
3. **Cambió la IP de la VM.** El portal no cargaba y redirigía a la IP antigua. Causa: con el adaptador puente, la VM recibe la IP por DHCP del aula y cambia de un día a otro, pero WordPress guarda la dirección antigua en `siteurl` y `home` de `wp_options`. Solución: `UPDATE wp_options SET option_value='http://IP-DEL-PORTAL:8080' WHERE option_name IN ('siteurl','home');`. Comprobación: el `SELECT` mostró la IP nueva y el portal cargó en una ventana privada.
4. **Fallo de DNS.** `git pull` dio `Could not resolve hostname github.com`. Causa: la VM no resolvía nombres de dominio y no llegaba a GitHub. Solución: cambié el adaptador de red de la VM. Comprobación: `git pull origin katia` descargó los cambios bien.

## Qué no he entendido
Lo he entendido todo.

## Uso de IA
He usado Claude (Anthropic) durante el sprint para entender los errores de git (el conflicto y el fallo de DNS), entender las preguntas de los tickets y redactar parte de este reporte y de `portal-contenidos.md`, traduciendo lo que quiero decir en español de manera clara y entendible. Todo el trabajo en WordPress, Docker, MariaDB y git lo hice yo.
