<img width="100%" alt="powerpointfinalizado" src="https://github.com/user-attachments/assets/3dbc6dd7-3d66-427c-b1a7-54dc346b69d1" />

**Tecnología en Desarrollo de Software** 
Repositorio principal: 

[brayan-cuaspa/PROYECTO-SO-G02](https://github.com/brayan-cuaspa/PROYECTO-SO-G02)

### Objetivo de este proyecto

Montar dos máquinas virtuales con Linux Mint y Rocky Linux en VirtualBox de Oracle configurarlas con su respectiva partición de memoria tambien configurarle la red el Firewall publicar en Docker Hub una imagen propia desplegarla en Kubernetes y contar lo que hicimos en este sitio

## Integrantes y lo que hizo cada uno

| Integrante | Parte del proyecto |
|---|---|
| Brayan Javier Cuaspa|Coordinación general máquinas virtuales y red seguridad/usuarios firewall scripts procesos Docker Docker Hub Kubernetes y sitio web |
|Andres Vergara Meztizo|red y ssh creo EL YAML, EL scrip zombie las carpetas y el orden de los sprints sitio-web|

## Distribuciones del grupo (Grupo 02)

| Máquina virtual | Distribución | Versión | Rol |
|---|---|---|---|
|g02-grafica|Linux Mint XFCE |22.3|Entorno gráfico, 2 navegadores y 2 editores script con ícono|
|g02-consola|Rocky Linux |9.9 (Blue Onyx)|Servicios, usuarios, firewall, Docker y Minikube|
|Imagen Docker|Debian |debian:latest|Imagen base asignada para el Dockerfile|

### Maquina virtual grafica Linux Mint

<img width="959" height="494" alt="image" src="https://github.com/user-attachments/assets/e81a4686-c874-4788-b733-9d13a0cf7d1e" />

### Maquina virtual consola Rocky Linux 

<img width="959" height="498" alt="image" src="https://github.com/user-attachments/assets/bff0adc2-eb31-47ed-8746-18f14a3d8ded" />

La ficha de verificación de versión completa está en [Plan/ficha-version.md](https://github.com/brayan-cuaspa/PROYECTO-SO-G02/tree/main/PLAN).

## Páginas de los sprints

- [Sprint 0 · Arranque FICHA](https://github.com/brayan-cuaspa/PROYECTO-SO-G02/blob/main/PLAN/FICHA-VERSION.md)
- [Sprint 0 · Arranque PLAN](https://github.com/brayan-cuaspa/PROYECTO-SO-G02/blob/main/PLAN/PLAN-DE-TRABAJO.md)
- [Sprint 1 · Montaje](https://github.com/brayan-cuaspa/PROYECTO-SO-G02/blob/main/Sprint%201/Evidencias_sprint_1/Sprint.md)
- [Sprint 2 · Servicios](https://github.com/brayan-cuaspa/PROYECTO-SO-G02/blob/main/Sprint%202/sprint-2.md)
- [Sprint 3 · Cierre](https://github.com/brayan-cuaspa/PROYECTO-SO-G02/blob/main/Sprint3/sprint3.md)

---

## Cuadro comparativo del instalador

|Característica|Rocky Linux (g02-consola) |Linux Mint XFCE (g02-grafica)|
|---|---|---|
| Instalador | Anaconda (modo texto/gráfico) | Instalador gráfico de Linux Mint (Ubiquity) |
| Herramienta de particionado | Particionado manual en Anaconda / `fdisk` desde consola | GParted dentro del instalador gráfico |
| Instalar y actualizar paquetes | `sudo dnf install <paquete>` / `sudo dnf upgrade --refresh -y` | `sudo apt install <paquete>` / `sudo apt update && sudo apt upgrade -y` |
| Firewall | `firewalld` (`firewall-cmd`) | `ufw` (Uncomplicated Firewall) |
| Grupo de administradores | `wheel` | `sudo` |
| Iniciar y detener servicios | `sudo systemctl start <servicio>` / `sudo systemctl stop <servicio>` | `sudo systemctl start <servicio>` / `sudo systemctl stop <servicio>` |

---

## Conclusiones del proyecto

### Brayan Javier Cuaspa 
A lo largo del proyecto aprendí a montar y administrar dos distribuciones Linux distintas ROCKY LINUX como consola y LINUX MINT como grafica desde el particionado manual hasta la gestión de usuarios permisos firewall scripts procesos Docker y Kubernetes Una de las mayores dificultades fue adaptar Minikube en Rocky Linux cuando se agotó el espacio en /var y la particion de memoria en rocky Linux debido a que el teclado tiene todos los caracteres revueltos esto se soluciono el ssh y lo del /var lo solucioné ampliando la RAM a 3.7 GB y agregando un disco de 40 GB con otra particion manual 39GB /VAR y montajes para Docker Si volviera a hacerlo planificaría desde el inicio una partición /VAR más grande para contenedores y dejaría todo el entorno documentado paso a paso para facilitar la sustentación ademas desde un inicio hubiera hecho uso de las herramientas git y ssh la primera para facilitarme la vida en subir archivos de las dos VM y la segunda para evitar esa perdedera de tiempo en escribir un resto de codigos que en eso se fue todo noviembre y diciembre :(
### Andres elias vergara mestizo
Durante el desarrollo de este proyecto de Sistemas Operativos, aprendimos a poner en práctica muchos de los conocimientos adquiridos a lo largo del semestre. Mediante la
instalación y configuración de Linux Mint y Rocky Linux, logramos comprender mejor el funcionamiento de los sistemas operativos, la administración de usuarios, los permisos,
la configuración de redes y la conexión remota mediante SSH. También aprendimos a utilizar diferentes comandos y a crear scripts que nos permitieron automatizar tareas y administrar procesos de manera más eficiente.

En el último sprint, fortalecimos nuestros conocimientos sobre Docker, Kubernetes y Minikube, aprendiendo a crear imágenes, administrar contenedores, publicar en Docker Hub 
y gestionar las réplicas de los Pods. Aunque durante el desarrollo se presentaron errores y dificultades, como la falta de espacio en disco y algunos fallos en los scripts, 
logramos solucionarlos mediante el trabajo en equipo. Consideramos que este proyecto fue muy importante para nuestra formación como estudiantes de desarrollo de software, ya
que nos permitió relacionar la teoría con la práctica y adquirir conocimientos que podremos aplicar en futuros proyectos de nuestra carrera.


## Declaración de uso de inteligencia artificial

Se utilizó Inteligencia Artificial como apoyo para comprender errores técnicos (por ejemplo durante la instalación en modo texto y el ajuste de espacio para Minikube /var por que no se me creaba el backup en el sprint 2 y un resto de preguntas como para que sirve tal codigo como se hacen tablas titulos o se cambia el tipo de letra en GitHub aclaro que si me vi el PDF guia de GuitHub y Github pages recordar sintaxis de comandos y las evidencias fueron realizadas y verificadas directamente por nosotros ninguna fue alterada o creada por IA

## Enlaces

### Repositorio [https://github.com/brayan-cuaspa/PROYECTO-SO-G02](https://github.com/brayan-cuaspa/PROYECTO-SO-G02)
### Docker Hub [https://hub.docker.com/r/brayandockerg2/g02-imagen](https://hub.docker.com/repository/docker/brayandockerg2/g02-imagen/general)
### Sitio publicado [https://brayan-cuaspa.github.io/PROYECTO-SO-G02/]
