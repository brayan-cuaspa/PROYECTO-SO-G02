# **SPRINT 2 DESARROLLO**
## **Los 8 PUNTOS que aseguran la nota máxima (1.2) para sprint 2  
### lista de requisitos para alcanzar la nota máxima 

|Punto| En que consiste| Que se entrega|
|---|---|---|
|- 1.| Usuarios y Grupo (proyecto, /srv/proyecto).|Usuario por integrante: (andresmeztizo, brayan17) grupo proyecto :go2 carpeta /srv/proyecto (grupo lee/escribe, demás no entran)|
|- 2.| Sudo y permisos (chmod, chown, wheel).|Un usuario con sudo (wheel), otro sin sudo; ejemplo de chmod y chown|
|- 3.| Firewall (SSH sí, resto no; puerto 8080).|SSH permitido, lo demás negado; puerto 8080 cerrado (curl falla desde gráfica) y luego abierto (curl responde)|
|- 4.| Llave SSH (entrar sin contraseña y actualizar).|Generar llave en gráfica, copiarla a consola, entrar sin contraseña; actualizar sistema|
|- 5.| Script gráfico (con función, if, ciclo, lanzador .desktop).|Bash útil con función, if, ciclo y comentarios; lanzador .desktop con ícono|
|- 6.| Script de consola (con argumentos y validaciones).|Con argumento, validaciones, mensajes claros y código de salida ≠ 0 si falla (ej. backup de /srv/proyecto)|
|- 7.| Procesos (estados R, S, T, Z).|ps, top/htop, pstree, pgrep, kill, pkill, nice, renice, /proc y estados R, S, T, Z (con zombi.py)|
|- 8.| Docker Engine (hello-world y grupo docker).|nstalación oficial, usuario en grupo docker, docker ps sin sudo, hello-world, docker info y df -h /var/lib/docker|

## punto 1 (Usuarios y Grupo (proyecto, /srv/proyecto))
### Crear grupo del proyecto y usuario
|Recursos/Codigos|para que sirve|
|---|---|
|sudo groupadd|para crear el grupo|
|sudo useradd|para añadir usuario| 
|echo "usuario",sudo chpasswd|actualiza contraseñas de usuarios en Linux por lotes leyendo pares|

### Creando grupo y agregando a brayan17

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/e9f63027-70c2-45ab-9e61-be792b8f377a" />

### Creacion de usuarios grupo completa

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/4096fe98-e682-45da-90aa-4df79402efab" />

### brayan17 como administrador grupo 1001 (wheel/10)

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/b3b6f1d5-7357-40d1-8c0f-856da46d5190" />

### Permiso denegado (andresmeztizog02-consola) cd srv/proyecto
-se demuestra que los demas no entran solo el usuario administrador

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/cd8a278f-ee98-4f85-9a02-e1d70c6451dc" />

## Punto 2 (Sudo y permisos (chmod, chown, wheel)
- Crear archivo de prueba con root

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/b2f5aeb1-2844-4bf2-b9c0-e9ccffb4d068" />
date
### comandos y directorios donde se ubican los distintos archivos

|comando/codigo|directorio|
|---|---|
|sudo touch| /srv/proyecto/archivo_prueba.txt|
|sudo chown| andresmeztizo:proyecto /srv/proyecto/archivo_prueba.txt|
|sudo chmod| 750 /srv/proyecto/archivo_prueba.txt|
|ls -l|/srv/proyecto/archivo_prueba.txt|
|sudo ls| /root|

### Información extraída desde la VM con la herramienta git
- mas adelante se redactara mas a profundo la función de esta herramienta 

### 2. Ejemplo de CHOWN (cambiar dueño a andresmeztizo y grupo proyecto)
sudo chown andresmeztizo:proyecto /srv/proyecto/archivo_prueba.txt

### 3. Ejemplo de CHMOD (dueño rwx, grupo r-x, otros nada = 750)
sudo chmod 750 /srv/proyecto/archivo_prueba.txt

### 4. Mostrar resultado de chown y chmod
ls -l /srv/proyecto/archivo_prueba.txt

### 5. SUDO PERMITIDO (como brayan17)
sudo ls /root
su - andresmeztizo
sudo ls /root

### Demostracion visual de lo anterior

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/4971c4c0-99ca-49fc-887d-cd5357e53d91" />

### "Date"
- con el comando date evidenciamos la hora aunque se ve la hora del computador para comprobar a que horas estamos ejecutando los comandos y trabajando

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/46f9c15a-ecf1-424f-b09c-d82f5e0e0128" />

## Parte hecha por Andres Meztizo 
- Aqui en esta seccion Andres Meztizo realiza el punto 2 para asi demostrar que ambos estamos a la par en trabajo

  2.1 chmod
     Define qué se puede hacer con un archivo o carpeta (leerlo, modificarlo o ejecutarlo) y quién puede hacerlo (el dueño, su grupo o el resto de usuarios).
     <img width="959" height="539" alt="Captura de pantalla 2026-12-03 011828" src="https://github.com/user-attachments/assets/d9ad211c-7f11-4729-b828-f119900011e3" />
     2.2 chown
     Define de quién es el archivo o carpeta. Sirve para traspasar la propiedad de un archivo a otro usuario o asignarlo a un grupo de trabajo.
     <img width="955" height="527" alt="Captura de pantalla 2026-12-03 022109" src="https://github.com/user-attachments/assets/52e2d1a0-531e-45c4-8ddd-e201407e4402" />
     2.3 wheel
     A diferencia de (chmod y chown, wheel) no es un comando, sino un grupo especial de usuarios en Linux (como Rocky Linux).Su función es dar permisos de administrador           sudo a los usuarios que estén dentro de él.
     <img width="953" height="539" alt="Captura de pantalla 2026-12-03 022836" src="https://github.com/user-attachments/assets/b89d79ee-58f0-4557-95df-da8ed3da78c3" />

## punto 3 FIREWALL

### firewall esta en running 

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/d1951061-da53-4498-b67e-57c9386a7a0f" />

### Solo ssh permitido 
- puerto 8080 desabilitado por el momento en el suiguiente paso se activa
<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/a92e471c-cb2d-42ef-af4a-7165cd3268e5" />

### Puerto 8080 desabilitado fallo de conexion

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/40133269-7ee3-4549-84a7-51ac56171a4c" />

### Habilitando puerto 8080

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/5d0add02-e89a-4c55-99ae-80ac0aa8a3e8" />


### Puerto 8080 habilitado genera HTML

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/1a774ec7-5f2e-4f68-8916-40be87b15913" />

### Cerrando el servidor pkill

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/3d54da1e-0a79-4ce3-8565-ef957716674b" />

## Punto 4 llave ssh y actualización del sistema

Generacion y añadido de la llave

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/5750c203-ddbd-41c5-86cf-85eb3242d8c6" />

### llave creada con exito
- no fue necesario introducir la contraseña para acceder por ssh

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/06f6c248-cc31-4e9e-beb6-d76c9e853207" />

### Demostrando el host y el whoami desde g02-grafica 

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/957b868f-c96f-458c-aa20-b30b824ed7f1" />

### Actualizando el sistema (Rocky Linux)

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/75143bdb-ee57-4b2f-ad56-3b47a813482d" />

### Sistema acualizado (Rocky Linux) 

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/123624a1-4bdc-4349-b69d-f3e4887931b6" />

## Punto 5 script de g02-grafica

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/bb58e220-0c8e-4027-a06f-f72717bd1e8d" />

### Creando el lanzador del script

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/7296855e-204e-43a4-8e00-ecc6b1ec80a9" />

### Codigo del script

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/d408d76f-0706-4896-af69-21d95e8fa843" />

### Parte 2 del script 

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/73188329-6376-4d11-bd5d-06f96f296bfb" />

### El lanzador del script

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/8475a85e-08a7-439c-9490-9745bac82565" />

### Lanzador en ejecucion

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/5140dde8-546b-4b5d-97b6-1ec82649067e" />

### correccion sript awk 
- al redactar se me olvido un & debido a eso el awk lanza un error pero se corregira para evitar una amenaza parcial hacia la nota maxima del 70%

### Correccion del script
- esta vez se hiba redactando con mas detalles y comentarios para tener una estructura entendible y organizada para no estar buscando los valores especiales condicionales o bucles for, find, if, AWK

 <img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/36dc72e6-b5a9-43ef-9d83-a7b0b3eba120" />

### Ejecutando la version corregida

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/2178a71f-0b7c-4cad-b8c8-76a46f3e4b88" />

### version corregida limpia
- con esta captura se asegura que todo salio bien en el paso #5 que amenazaba con disminuir la nota maxima 70%

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/ff95bbf1-6502-46fd-b86f-66eb65c9d717" />

### volviendo a ejecutar el lanzador de script (corregido)

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/02bb8ecd-de61-46a3-a33b-fb584995b1bc" />

### monitor del sistema operativo operando :)

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/3858244e-5a70-4141-a772-2e71b0e6fbd4" />

## haciendo uso de la herramienta git 
- para subir desde Linux mint el Script
### instalacion de git en g02-grafica
 <img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/54a50340-3201-4ed5-9af3-e2051c7f7496" />

### Archivos script y desktop subidos a GitHub 
- desde la VM g02-grafica

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/9134be74-e4a6-4d94-b65f-d3ffa5a70fb4" />

### Comprobante de que los archivos fueron creados correctamente 
<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/ffb7932c-30d5-4e29-a580-46279816d2a7" />

### Parte 2

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/8e8995b1-4c2a-42ed-a230-23fd5aae8c65" />

### Parte 3
- para tener mejor detalles de argumentos y comandos

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/6b7fbd4c-7911-43b6-baef-b7b4018cc537" />

## punto 6 Script de consola (con argumentos y validaciones) 

### Creando el script g02-consola

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/aaa495eb-260b-4516-a0d3-63415e302361" />

### Creacion del respaldo

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/ef208a6e-a128-4dd6-a4a5-94c47010dd9d" />

### Correccion de error 
- se fue una comilla de mas en el ""ECHO"
### ERROR NO HABIA TAR 
- El hecho de que no este por eso daba error de codigo 5 y NO se podia crear el respaldo

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/d44390f0-56f2-45f7-aae7-3393ef4eddb2" />

### Respaldo subido con exito 
- tambien se demuestra el caso de error cuando hace falta la carpeta de destino

<img width="959" height="538" alt="image" src="https://github.com/user-attachments/assets/cf98e58e-e037-4729-a032-1fca6ee2c857" />

### Archivos montados en el repositorio desde Linux mint

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/eb640b24-11d8-4fcb-b2af-bfb5246c2a19" />

### Parte 2
- para tener una evidencia mas clara sin saltar detalles que amenacen la nota maxima

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/bb5cb2e8-3685-40d3-967a-f83430436eeb" />

## punto 7 
- instalando herramientas de rocky linux para evitar fallos como el anterior con el tar 

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/e19fdb69-c785-4679-8dd3-0f75e9b7f89e" />

### Crear el script zombie

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/334d6c4f-be82-4f9d-a028-43c5a7828557" />

### Vemos los procesoS R, S, T, Z

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/40e0b66c-f00a-44e7-a32a-f5271fbb6ee2" />

### COMPORTAMIENTO DE LOS PROCESOS

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/9b61ac1f-4e33-459c-8916-c813f4524c7a" />

### Comportamiento de los proceso p2

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/e82c0d6c-c1f4-4d8c-9cc2-2b1058c56d2d" />

### EJECUTANDO CODIGO DEL PDF 
- NECESARIOS PARA ALCANZAR LA NOTA MAXIMA

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/d4e72f9d-77fd-439f-9b08-07defbe6738b" />

### IMAGEN MAS CLARA
- AQUI PODEMOS APRECIAR LOS ESTADOS DE MANERA MAS CERCANA CLARO SIN DEJAR EL DATE

<img width="959" height="311" alt="image" src="https://github.com/user-attachments/assets/269b7392-e018-4b24-ae0b-405248e89565" />

### NICE Y RENICE
- es para bajar la prioridad sin sudo

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/4b1c6520-0562-433f-9c02-6e03ea33a1a3" />

### SCRIPT SUBIDO A GITHUB

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/110061ed-cc1a-46f4-a496-57f295d710cc" />

### DEMOSTRACION EN EL REPOSITORIO

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/d99a404a-abb8-42f1-97f4-23f49944061a" />

## punto 8 Docker Engine (hello-world y grupo docker).

### Instalacion de docker

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/8bf60fb2-a7c2-4090-8f8a-1388902ac899" />

### Habilitando el servicio 
- aqui se evidencia que el ssh esta en sesion cerrada el pdf lo exige

<img width="959" height="495" alt="image" src="https://github.com/user-attachments/assets/29480e58-2ffc-44e3-a24d-462a3b46a681" />

### Docker sin sudo

<img width="959" height="483" alt="image" src="https://github.com/user-attachments/assets/e9882f6a-148b-4030-9bb1-9507f2fe4d99" />

### Docker sin contraseña

<img width="959" height="509" alt="image" src="https://github.com/user-attachments/assets/23bcb3b7-b3bf-4b4f-adb0-9796bf7930d3" />

### Servidor de docker engine 

<img width="959" height="511" alt="image" src="https://github.com/user-attachments/assets/1f354b97-f071-4b43-ab13-686d8afaa71c" />

### Sistema de docker activo

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/a66a4c3a-d2be-495c-b62b-52628c300ab2" />

### Habilitando docker

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/29d04407-f199-48d1-b529-5827d32749d8" />

### Punto completado al 100%
- Esta imagen cierra lo que es el checklist del sprint 2

<img width="959" height="508" alt="image" src="https://github.com/user-attachments/assets/9813f552-dd21-42f3-b215-828130e664af" />

### Codigo en rocky linux
- Codigo muy necesario para que el sprint 2 sea valido 

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/4ae26c73-ce9a-4642-bcfd-eded7167e160" />

### Codigo en linux mint
- Codigo muy necesario para que el sprint 2 sea valido

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/b18bb8fd-5aac-4e84-ab2d-5bae9299b68e" />

### Ambas VM con su respectivo codigo y funcionando
- Esta imagen simbolisa que todo el sprint 2 ha sido verificado y terminado al 100%

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/be1f7247-c3ab-4b22-a8a6-e2871728dd76" />

## Esta parte la hizo andres
- Aqui andres hizo el mismo procedimiento de instalar docker crear el grupo probar los aceptados e imprimir HELLO-WORLD
8.1 Instalar Docker Engine
      Se instala el motor principal de Docker, la interfaz de línea de comandos y el entorno de ejecución containerd:
      <img width="934" height="527" alt="Captura de pantalla 2026-12-03 220737" src="https://github.com/user-attachments/assets/770492c2-d264-450c-ac65-ee9a2f4944bc" />
      se utiliza el codigo:sudo dnf install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

8.2 Iniciar y habilitar el servicio de Docker
     <img width="932" height="521" alt="Captura de pantalla 2026-12-03 221319" src="https://github.com/user-attachments/assets/9d23d9e4-9d64-4edd-9894-e25b624c3b84" />

8.3 Configurar el grupo docker (usar Docker sin sudo)
       Crea el grupo docker
     <img width="959" height="538" alt="Captura de pantalla 2026-12-03 222441" src="https://github.com/user-attachments/assets/a07756f8-25f9-492a-bc5b-5c146fca4edd" />

### ANEXOS
- VIDEO MINIMO 3 MIN
LINKS:
BRAYAN (https://youtu.be/rYVukHcdaZo)
ANDRES (https://youtu.be/3Hub4RtJ13E)


- ANEXAMOS ESTA IMAGEN COMO DEFENSA DE QUE ES POSIBLE QUE EL DOCENTE CALIFIQUE EL SPRINT 2 AL 70% POR ENTREGA TARDIA NO HAN PASADO LOS 7 DIAS

<img width="709" height="239" alt="image" src="https://github.com/user-attachments/assets/2fae2cb3-2dc8-4552-aabd-be40a713bc5f" />

## TABLA DE CODIGOS UTILIZADOS 
- en el PDF exige que los codigos usados para el sprint 2 deben ser documentados
- la extracción de la mayoría de ellos son de PDF (proyecto final SO) y la guía de Docker PowerShell y el video de docker 26 min

| Comando | Descripción |
|---|---|
|sudo groupadd -f proyecto | Crea el grupo proyecto|
|sudo useradd -m andresmeztizo | Crea un usuario con directorio personal|
|sudo chpasswd` | Permite asignar contraseñas mediante entrada estándar|
|sudo usermod -aG proyecto brayan17 | Agrega el usuario al grupo proyecto|
|newgrp proyecto | Actualiza el grupo de la sesión actual|
|sudo mkdir -p /srv/proyecto | Crea el directorio del proyecto|
|sudo chown root:proyecto /srv/proyecto | Asigna propietario y grupo|
|sudo chmod 770 /srv/proyecto | Configura permisos de acceso|
|id brayan17` | Consulta los grupos del usuario|
|getent group proyecto | Consulta información del grupo|
|ls -ld /srv/proyecto | Comprueba permisos y propietario|

### Que hizo cada participante
- en esta sección recopilamos todo el trabajo que hicimos tanto Elías como Brayan todo para evitar sustentar una posible copia

| Punto | Tema | Objetivo | Sistema |Colaborador|
|---|---|---|---|---|
| 1 | Usuarios y grupos | Crear usuarios, grupos y gestionar permisos de acceso| Rocky Linux |BRAYAN|
| 2 | Sudo y permisos | Configurar privilegios administrativos y permisos de archivos| Rocky Linux |BRAYAN-ANDRES|
| 3 | Firewall | Configurar firewalld, controlar servicios y administrar puertos| Rocky Linux |BRAYAN|
| 4 | Llaves SSH y actualización | Configurar autenticación SSH mediante llaves y actualizar el sistema| Linux Mint / Rocky Linux |BRAYAN|
| 5 | Script gráfico | Crear un monitor del sistema mediante Bash y un lanzador gráfico| Linux Mint |BRAYAN-ANDRES|
| 6 | Script de consola | Crear un script automatizado para realizar respaldos| Rocky Linux |BRAYAN|
| 7 | Procesos | Identificar, supervisar y administrar procesos del sistema| Rocky Linux |BRAYAN|
| 8 | Docker Engine | Instalar, configurar y comprobar el funcionamiento de Docker| Rocky Linux |ANDRES-BRAYAN|









