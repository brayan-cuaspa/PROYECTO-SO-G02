## ¿Quién escribió la página?

**saludos Soy Brayan Javier Cuaspa quien creo la pagina y el repositorio (PROYECTO.SO-GO2) haciendo uso solamente dos recursos del campus que fueron fundamentales para la creacion del proyecto como va hasta este punto ***sprint 1*** haciendo uso de la pagina de github como punto de partida**

### recursos de uso para alcanzar la nota máxima  

|recurso|para que se uso|
|---|---|
|proyecto final sistemas operativos pdf|fue de donde se saco las tabla que sirvió para hacer una lista de lo que se requiere para alcanzar la nota máxima solo se uso esa tabla. nada mas del documento se leyo|
|sitio de ejemplo| de ahi se inspiro la estructura para tener una idea mas clara porque al inicio no se sabia como escribir o hacer un codigo en github despues de haber aprendido **se crea una estructura propia sin copiar y pegar del sitio de ejemplo para asi evitar plagio**|

  
[Proyecto Final Sistemas Operativos 2026 Sem_2_V11 (1).pdf](https://github.com/user-attachments/files/36195118/Proyecto.Final.Sistemas.Operativos.2026.Sem_2_V11.1.pdf)

### tabla de requisitos para la nota máxima 

<img width="347" height="347" alt="image" src="https://github.com/user-attachments/assets/41340bc2-3f44-40b6-b07c-bc4038224fbc" />

### pagina de ejemplo de github 

<https://github.com/joalcasta-uv/so-proyecto-final-demo/blob/main/sprint-1.md>

### dato importante

- no se hizo uso de los demas recursos del campus debido a que el video se escucha muy bajo y el powert point dice lo mismo que en el pdf **proyecto final pdf**
- de la pagina de GITHUB de ejemplo solo se mantuvo la estructura mas no se copio nada del codigo

### prueba de lo escrito anteriormente 

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/b2f03b3c-eca5-4c3f-a0b6-4c1361c3e924" />

### markdow y tipos de títulos  

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/4985d1f7-3c9d-47e7-878e-dce8a64aa31e" />

### prueba de búsquedas individual

- como había algunas cosas y términos que no se sabia como por ejemplo (make, git, nano. gedit etc) se hizo búsquedas en Google para informarse y saber sin recurrir a IA que haga todo el trabajo

### evidencias de búsquedas con la fecha que se estaba trabajando en el sprint 1 (ver fecha)

<https://drive.google.com/file/d/1YlfXrhx_P2nJJnAXmuu5EcySNWmxdKoA/view?usp=sharing>

## que hizo (brayan javier)

### video explicativo

<https://youtu.be/sRiB7GrDx8Q>

- crea la pagina en gitHub

<img width="596" height="295" alt="image" src="https://github.com/user-attachments/assets/a5065fe1-f054-46d7-a7a0-e847e1e4cc9c" />

- crea trabaja y finaliza el sprint 0 ver comits/acciones

<img width="661" height="246" alt="image" src="https://github.com/user-attachments/assets/5646883e-c55e-4840-8e7e-3a16878dbe4a" />

- crea carpeta sprint 1/evidencias sprint 1 y sprint 1.md
- crea maquina virtual go2-grafica
- hace la partición de memoria go2-grafica
- instala gedit y nano **mozilla firefox y nano ya estaban instalados**
- crea maquina virtual go2-consola
- hace la partición de memoria go2-consola
- instala las 5 herramientas

|HERRAMIENTA|PARA QUE SIRVE|VERSION|
|---|---|---|
|MAKE|para automatizar codigo que se repite verifica **GNU MAKE**|4.3|
|RSYNC|para copiar y sincronizar archivos o carpetas de manera eficiente|3.2.7 protocol v31|
|CURL|para transferir datos desde o hacia un servidor usando múltiples protocolos (HTTP, HTTPS, FTP etc)|7.76.1 red hat|
|GIT|para guardar el historial de cambios del código fuente y colaborar en proyectos de software|2.52.0|
|WGET|para descargar archivos desde internet de forma no interactiva con soporte para descargas recursivas (bajar sitios completos o múltiples carpetas)|V3|

- toma instantáneas de ambas maquinas virtuales
- informa Andres Vergara que instale ambas VM y haga los dos puntos restantes (red y ssh)
- graba video de 9 min
- inserta el codigo (NN02-DT7E) para que el sprint 1 sea valido

## que hizo (Adres Vergara)
- procede a montar ambas maquinas virtuales que furon enviadas a su computador no se agregaron fotos por que el no tomo las capturas con fecha que era un requerimiento vital para asegurar la nota maxima
- procede a completar los pasos de red y ssh
- graba video de 3 min

## desde aquí en adelante trabajo Andres y muestra su trabajo (RED Y SSH) 
 
 Configuración de la Red :configuración de adaptadores de red de VirtualBox y terminales con ip a y ping -c.
 
 1.ip a 
 
 a) C.Grafica
 <img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/37f4c08f-1744-4c0c-884b-b87d37555898" />

 b) C.Consola
 <img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/9dfb1d21-8c2e-48f3-9b5a-e11f52806419" />

 2.ping -c
 
 a) C.Grafica
 <img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/cef821fe-46a2-4990-9759-d7fb83281b13" />

 b) C.Consola
 <img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/50e7217c-b8ae-41fa-9610-11cd70183fd0" />
 
***NOTA**
Como VirtualBox por defecto usa NAT y no permite comunicación directa entre máquinas, configuramos el adaptador de red correspondiente (Solo-Anfitrión / Red Interna) para conectarlas en el mismo segmento 192.168.56.x. Con el comando ip a obtuvimos la dirección IP de cada máquina y comprobamos la conectividad ejecutando ping -c 4 tanto desde g02-grafica hacia g02-consola como viceversa, logrando respuesta exitosa sin pérdida de paquetes.  
 
  
***Conexión remota por SSH  Terminal***

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/b687791f-4d7a-40ac-a737-37eed7718b77" />

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/7ae55ba1-a7f2-4128-9ec9-fc89407f88b2" />

Con la red operativa, pasamos a controlar la máquina de consola de forma remota desde la máquina gráfica mediante SSH. Primero verificamos en Rocky Linux que el servicio estuviera activo ejecutando sudo systemctl status sshd. Luego, desde la terminal de Linux Mint, nos conectamos usando ssh usuario@192.168.56.xx. Como se observa en el prompt de la terminal, logramos el control remoto completo de g02-consola."   


***Instantáneas y validación final*** 
<img width="959" height="539" alt="721640833-53bfcc7c-2261-484a-b897-f8d33e212040" src="https://github.com/user-attachments/assets/87534139-9a93-4544-a2f2-120dff83782a" />

<img width="959" height="539" alt="721641952-991d3d87-1ed5-4841-bb78-333ea0765c56" src="https://github.com/user-attachments/assets/c772a207-67a2-4847-8a04-d86d498f3f29" />

Finalmente, creamos el archivo codigo_sprint1.txt con el código del grupo (NN02-DT7E) en ambas máquinas para validar la entrega. Con todo configurado y probado, apagamos ambas máquinas y tomamos las instantáneas (Snapshots) tanto de g02-grafica como de g02-consola para asegurar un punto de restauración limpio ante cualquier cambio futuro. Con esto completamos al 100% los requerimientos del Sprint 1. Muchas gracias."  









