# Procedimiento de publicación del portal
## Dónde está y cómo se entra
http://IP-DEL-PORTAL:8080/wp-admin · IP con: ip a 
## Cómo se arranca y se para
cd ~/butarque-portal · arrancar: sudo docker compose up -d  · 
comprobar: sudo docker compose ps  · parar: sudo docker compose down 
## Qué se comprueba antes de publicar
portada, menú, móvil, Salud del sitio, /capas/ da 200
## Qué no se sube nunca
.env, contraseñas, IP real
## Problemas: causa, solución y comprobación
había una capa que me daba problemas con 301 pero lo conseguí arreglar poniendo
industrias y me dió OK
