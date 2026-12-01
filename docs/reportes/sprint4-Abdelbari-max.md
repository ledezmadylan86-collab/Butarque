# Reporte Individual - Sprint 4 (RA2-E2)
**Alumno:** Abdelbari Benaboud  
**Rama de trabajo:** `Abdel`  
**Proyecto:** Mapa vivo de Butarque  

---

## 1. Introducción y Objetivos
El objetivo principal de este sprint es el despliegue individual (*Alternativa 2*) del portal web del proyecto utilizando **Docker** y **Docker Compose** en el entorno virtualizado de pruebas (`server-abdel`), configurando los parámetros obligatorios de WordPress y publicando la capa asignada dentro de la jerarquía de páginas del sitio.

---

## 2. Puesta en Marcha del Entorno (Ticket T1)
Se ha configurado y desplegado la pila tecnológica de contenedores mediante Docker Compose empleando las imágenes oficiales de **MariaDB (`11.4`)** y **WordPress con Apache (`php8.3-apache`)**.

* **Comandos de despliegue ejecutados:**
  ```bash
  cd ~/Butarque/portal
  sudo docker compose up -d
  sudo docker compose ps
