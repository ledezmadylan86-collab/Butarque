## Qué he hecho
Mi página de la capa Industrias (T3), los ajustes del portal (T4), el procedimiento de publicación (T9) y mis docs (T8).

## Cómo lo he hecho
Desde el panel de WordPress con mi usuario dylan y comprobando con curl.

## Evidencias
    $ whoami; hostname; date
    madrid
    iaw-dylan
    mar 01 dic 2026 19:11:20 UTC
    $ curl -s "http://localhost:8090/api/puntos?capa=industrias-y-tejido-productivo" | python3 -m json.tool --no-ensure-ascii | grep '"titulo"'
            "titulo": "La Copa de Villaverde",
            "titulo": "Desarrollo Industrial I",
            "titulo": "Desarrollo Industrial II",
            "titulo": "Las fábricas eran vecinas",

    $ whoami; hostname; date
    madrid
    iaw-dylan
    mar 01 dic 2026 19:42:56 UTC
    $ curl -sI http://IP-DEL-PORTAL:8080/capas/ | head -1
    HTTP/1.1 200 OK

    $ whoami; hostname; date
    madrid
    iaw-dylan
    mar 01 dic 2026 19:45:55 UTC
    $ curl -sI http://IP-DEL-PORTAL:8080/capas/industrias/ | head -1
    HTTP/1.1 200 OK

## Qué me falló
/capas/industrias/ daba 301. Causa: el slug estaba mal. Solución: lo cambié a industrias. Comprobación: curl da 200 OK.

## Qué no he entendido
Muchos comandos al principio y el orden de hacer todo.

## Uso de IA
Usé Claude para entender los pasos, los comandos de git, los errores y la estructura de los .md. Lo de WordPress y las comprobaciones lo hice yo.
