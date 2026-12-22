# Reporte · Sprint 4 · Katia · T0 (acta), T1, T2

## Qué he hecho
Hice T2 que es mi parte( parte 2) pero también las partes del scrum máster ya que  Abdel no vino a clase hoy(T0, T1)
## Cómo lo he hecho
1. Páginas → Añadir página: Capas (la primera), Inicio, La Mesa y Noticias. Yacimientos.
2. Entradas → Categorías: Noticias.
3. Entradas → Añadir entrada: «El portal de la Mesa ya está en marcha», en la categoría Noticias.
4. Comprobación con la API:
```bash
curl -s "http://172.50.10.94:8080/wp-json/wp/v2/pages?per_page=20&_fields=slug" | grep -o '"slug":"[^"]*"'
```
Como salida salen todas las nuevas páginas mencionadas.
## Evidencias

## Problemas
Tuve problemas con la nueva ip de la vm (He cambiado la ip siguiendo las instrucciones del profe) y también con un merge del trabajo>

## Cómo ls he resuelto
1. Resolví un conflicto de git: `git checkout --theirs -- docs/php2shell-actualizacion.md`
2. Arranqué el portal en mi VM: `sudo docker compose up -d` y `sudo docker compose ps`
3. Restablecí la contraseña del admin desde MariaDB
4. Creé las cuentas dylan, Abdel y Katia (Usuarios → Añadir nuevo)
5. Creé las páginas, la categoría y la noticia (T2)

## Evidencias
✏️ pega las salidas con whoami; hostname; date y las capturas

## Qué me falló
1. Conflicto de git: ✏️ error · causa · solución · comprobación
2. WordPress redirigía a localhost: ✏️
3. No recordaba la contraseña del admin: ✏️

## Qué no he entendido
✏️ una cosa concreta

## Uso de IA
Le he preguntado por los errores del merge (y no me ayudó mucho, tuve que ir a la página y cambiar el contenido del archivo de la se>


