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

creacion de usuarios grupo completa

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/4096fe98-e682-45da-90aa-4df79402efab" />

brayan17 como administrador grupo 1001 (wheel/10)

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/b3b6f1d5-7357-40d1-8c0f-856da46d5190" />

permiso denegado (andresmeztizog02-consola) cd srv/proyecto
-se demuestra que los demas no entran solo el usuario administrador
<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/cd8a278f-ee98-4f85-9a02-e1d70c6451dc" />

## punto 2 (Sudo y permisos (chmod, chown, wheel)

# 1. Crear archivo de prueba con root

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/b2f5aeb1-2844-4bf2-b9c0-e9ccffb4d068" />

date
sudo touch /srv/proyecto/archivo_prueba.txt
sudo chown andresmeztizo:proyecto /srv/proyecto/archivo_prueba.txt
sudo chmod 750 /srv/proyecto/archivo_prueba.txt
ls -l /srv/proyecto/archivo_prueba.txt
sudo ls /root
# 2. Ejemplo de CHOWN (cambiar dueño a andresmeztizo y grupo proyecto)
sudo chown andresmeztizo:proyecto /srv/proyecto/archivo_prueba.txt

# 3. Ejemplo de CHMOD (dueño rwx, grupo r-x, otros nada = 750)
sudo chmod 750 /srv/proyecto/archivo_prueba.txt

# 4. Mostrar resultado de chown y chmod
ls -l /srv/proyecto/archivo_prueba.txt

# 5. SUDO PERMITIDO (como brayan17)
sudo ls /root


su - andresmeztizo
sudo ls /root


<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/4971c4c0-99ca-49fc-887d-cd5357e53d91" />

### "Date"
- con el comando date evidenciamos la hora aunque se ve la hora del computador para comprobar

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/46f9c15a-ecf1-424f-b09c-d82f5e0e0128" />

## Parte hecha por Andres Meztizo 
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

firewall esta en running 

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/d1951061-da53-4498-b67e-57c9386a7a0f" />

solo ssh permitido 
- puerto 8080 desabilitado por el momento en el suiguiente paso se activa
<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/a92e471c-cb2d-42ef-af4a-7165cd3268e5" />

puerto 8080 desabilitado fallo de conexion

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/40133269-7ee3-4549-84a7-51ac56171a4c" />

habilitando puerto 8080

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/5d0add02-e89a-4c55-99ae-80ac0aa8a3e8" />


puerto 8080 habilitado genera HTML

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/1a774ec7-5f2e-4f68-8916-40be87b15913" />

cerrando el servidor pkill

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/3d54da1e-0a79-4ce3-8565-ef957716674b" />

## punto 4 llave ssh y actualización del sistema

generacion y añadido de la llave

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/5750c203-ddbd-41c5-86cf-85eb3242d8c6" />

llave creada con exito
- no fue necesario introducir la contraseña para acceder por ssh
<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/06f6c248-cc31-4e9e-beb6-d76c9e853207" />

demostrando el host y el whoami desde g02-grafica 

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/957b868f-c96f-458c-aa20-b30b824ed7f1" />

actualizando el sistema Rocky Linux

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/75143bdb-ee57-4b2f-ad56-3b47a813482d" />

Sistema acualizado 

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/123624a1-4bdc-4349-b69d-f3e4887931b6" />

## punto 5 script de g02-grafica

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/bb58e220-0c8e-4027-a06f-f72717bd1e8d" />

creando el lanzador del script

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/7296855e-204e-43a4-8e00-ecc6b1ec80a9" />

codigo del script

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/d408d76f-0706-4896-af69-21d95e8fa843" />
parte 2 del script 
<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/73188329-6376-4d11-bd5d-06f96f296bfb" />
el lanzador del script
<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/8475a85e-08a7-439c-9490-9745bac82565" />
lanzador en ejecucion
<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/5140dde8-546b-4b5d-97b6-1ec82649067e" />

### correccion sript awk 
- al redactar se me olvido un & debido a eso el awk lanza un error pero se corregira para evitar una amenaza parcial hacia la nota maxima del 70%

### correccion del script
- esta vez se hiba redactando con mas detalles y comentarios para tener una estructura entendible y organizada para no estar buscando los valores especiales condicionales o bucles for, find, if, AWK

 <img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/36dc72e6-b5a9-43ef-9d83-a7b0b3eba120" />

### ejecutando la version corregida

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

### archivos script y desktop subidos a GitHub 
- desde la VM g02-grafica

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/9134be74-e4a6-4d94-b65f-d3ffa5a70fb4" />

### Comprobante de que los archivos fueron creados correctamente 
<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/ffb7932c-30d5-4e29-a580-46279816d2a7" />

parte 2

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/8e8995b1-4c2a-42ed-a230-23fd5aae8c65" />

parte 3

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/6b7fbd4c-7911-43b6-baef-b7b4018cc537" />

## punto 6 

### creando el script g02-consola
<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/aaa495eb-260b-4516-a0d3-63415e302361" />

### creacion del respaldo

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/ef208a6e-a128-4dd6-a4a5-94c47010dd9d" />

## correccion de error 
- se fue una comilla de mas en el ""ECHO"

### ERROR NO HABIA TAR 
el hecho de que no este por eso daba error de codigo 5 y NO se podia crear el respaldo
<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/d44390f0-56f2-45f7-aae7-3393ef4eddb2" />
### respaldo subido con exito 
- tambien se demuestra el caso de error cuando hace falta la carpeta de destino
<img width="959" height="538" alt="image" src="https://github.com/user-attachments/assets/cf98e58e-e037-4729-a032-1fca6ee2c857" />

### archivos montados en el repositorio desde Linux mint

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/eb640b24-11d8-4fcb-b2af-bfb5246c2a19" />

parte 2
<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/bb5cb2e8-3685-40d3-967a-f83430436eeb" />

## punto 7 
instalando herramientas de rocky linux para evitar fallos como el anterior con el tar 

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/e19fdb69-c785-4679-8dd3-0f75e9b7f89e" />

crear el script zombie

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/334d6c4f-be82-4f9d-a028-43c5a7828557" />

vemos los procesoS R, S, T, Z

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/40e0b66c-f00a-44e7-a32a-f5271fbb6ee2" />
COMPORTAMIENTO DE LOS PROCESOS

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/9b61ac1f-4e33-459c-8916-c813f4524c7a" />

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/e82c0d6c-c1f4-4d8c-9cc2-2b1058c56d2d" />

EJECUTANDO CODIGO DEL PDF 
- NECESARIOS PARA ALCANZAR LA NOTA MAXIMA
<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/d4e72f9d-77fd-439f-9b08-07defbe6738b" />

- IMAGEN MAS CLARA
- AQUI PODEMOS APRECIAR LOS ESTADOS DE MANERA MAS CERCANA CLARO SIN DEJAR EL DATE
<img width="959" height="311" alt="image" src="https://github.com/user-attachments/assets/269b7392-e018-4b24-ae0b-405248e89565" />

NICE Y RENICE
- es para bajar la prioridad sin sudo

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/4b1c6520-0562-433f-9c02-6e03ea33a1a3" />

SCRIPT SUBIDO A GITHUB

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/110061ed-cc1a-46f4-a496-57f295d710cc" />
DEMOSTRACION EN EL REPOSITORIO

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/d99a404a-abb8-42f1-97f4-23f49944061a" />






















## punto 8 Docker Engine (hello-world y grupo docker).

instalacion de docker

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/8bf60fb2-a7c2-4090-8f8a-1388902ac899" />

habilitando el servicio 

- aqui se evidencia que el ssh esta en sesion cerrada el pdf lo exige

<img width="959" height="495" alt="image" src="https://github.com/user-attachments/assets/29480e58-2ffc-44e3-a24d-462a3b46a681" />

docker sin sudo

<img width="959" height="483" alt="image" src="https://github.com/user-attachments/assets/e9882f6a-148b-4030-9bb1-9507f2fe4d99" />

<img width="959" height="509" alt="image" src="https://github.com/user-attachments/assets/23bcb3b7-b3bf-4b4f-adb0-9796bf7930d3" />

servidor de docker engine 

<img width="959" height="511" alt="image" src="https://github.com/user-attachments/assets/1f354b97-f071-4b43-ab13-686d8afaa71c" />

sistema de docker activo

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/a66a4c3a-d2be-495c-b62b-52628c300ab2" />

hanilitando docker

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/29d04407-f199-48d1-b529-5827d32749d8" />

punto completado al 100%
<img width="959" height="508" alt="image" src="https://github.com/user-attachments/assets/9813f552-dd21-42f3-b215-828130e664af" />

codigo en rocky linux
<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/4ae26c73-ce9a-4642-bcfd-eded7167e160" />

codigo en linux mint
<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/b18bb8fd-5aac-4e84-ab2d-5bae9299b68e" />










esta parte la hizo andres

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
<img width="709" height="239" alt="image" src="https://github.com/user-attachments/assets/2fae2cb3-2dc8-4552-aabd-be40a713bc5f" />






