# Documentación del Portal: Contenidos y Capas

## 1. Qué he hecho
Se han creado las páginas jerárquicas del portal en WordPress (`Capas` como página madre y `Equipamientos e infraestructuras` como página hija con el slug `equipamientos`), estructurando los 6 puntos de la capa asignada del barrio de Butarque. Asimismo, se ha verificado la correcta respuesta web mediante comandos de red y se ha enlazado con la estructura del sitio.

## 2. Mi capa
* **Capa asignada:** Equipamientos e infraestructuras
* **Órdenes de extracción (API local/simulación):** 
  `curl -s "http://localhost:8090/api/puntos?capa=equipamientos-e-infraestructuras"`
* **URL de la página en WordPress:** `http://localhost:8080/capas/equipamientos/`

## 3. Comprobación de respuesta
Se ha verificado la accesibilidad de la página de la capa mediante:
```bash
curl -sI http://localhost:8080/capas/equipamientos/ | head -1
# Resultado obtenido: HTTP/1.1 200 OK
