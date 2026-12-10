                                                   ***Instalación y configuración de  las dos VMs***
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









