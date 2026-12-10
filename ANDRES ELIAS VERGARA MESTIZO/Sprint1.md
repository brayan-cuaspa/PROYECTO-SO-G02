                                                        INSTALACION DE LAS 2 MAQUINAS VIRTUALES
Primero, montamos dos máquinas virtuales con particionado manual para aprovechar los recursos del equipo anfitrión:La máquina gráfica (g02-grafica), con Linux Mint XFCE 22.3 de 64 bits. 
<img width="959" height="539" alt="720893495-98f02729-4c4e-4074-ac3c-89a4dc72896d" src="https://github.com/user-attachments/assets/3d743780-5aaa-4e46-8e59-09aa84e3e51c" />
Creamos manualmente tres particiones: / (raíz en ext4 de 15 GB), swap de 3 GB y /home de 3.9 GB. Verificamos su estado con los comandos hostname, lsblk, df -h y cat /etc/fstab.
<img width="959" height="539" alt="721109335-6975a199-b708-40ba-a993-1679c373acc0" src="https://github.com/user-attachments/assets/2eb7a514-9239-499d-9a5f-7079abbe1b80" />
Además de instalar y probar los navegadores Firefox y Chromium, junto con los editores Gedit y Nano.

<img width="959" height="539" alt="721115526-64f98ff7-1de4-4384-9ecb-0fec77760ca0" src="https://github.com/user-attachments/assets/6f6d83c9-65ea-4444-8612-8db9400c359f" />
<img width="959" height="539" alt="721111521-81c1e191-1d23-4560-9fce-618ca081277f" src="https://github.com/user-attachments/assets/6f0efbb4-3437-487d-87f1-faa7c1db49b6" />

La máquina de consola (g02-consola), con Rocky Linux 9 en modo consola sin entorno gráfico. Aquí configuramos cuatro particiones: / de 15 GB, /var de 3 GB pensando en el futuro uso de Docker, swap de 3 GB y /home de 4 GB.
<img width="959" height="539" alt="721473715-0407e412-c946-4963-ba7b-5e4a5c56f8ec" src="https://github.com/user-attachments/assets/20b69d24-e512-4fd6-bffa-903aab5dd55b" />
<img width="959" height="539" alt="721474499-093eafcb-778c-46a9-b7c9-9dc9a6dcf93a" src="https://github.com/user-attachments/assets/600060db-d8df-4e0c-bc63-e0eb9d8c6635" />

Luego instalamos las cinco herramientas requeridas mediante dnf: make, rsync, curl, git y wget, verificando sus versiones.

Primera
<img width="959" height="539" alt="721507288-c0f5aba9-9406-4998-81e6-b0ba39f052e9" src="https://github.com/user-attachments/assets/1572638d-7f71-415e-ab32-b88573b18f58" />


Segunda
<img width="959" height="539" alt="721508621-034e9ef2-ec6b-4b3a-a541-92eb5670c765" src="https://github.com/user-attachments/assets/5511d98d-599f-4890-b75b-0dfd46bdca3d" />



Tercera
<img width="959" height="539" alt="721509567-9d2ed1ba-ff15-4dc0-b474-2b0ce439edec" src="https://github.com/user-attachments/assets/c3008bf8-b508-42f1-b693-003ef1b96549" />


Cuarta

<img width="959" height="539" alt="721510422-aab6e296-1a7f-4e91-9dd5-0a59e6f5e609" src="https://github.com/user-attachments/assets/02ee2d00-b661-4046-ada2-df6eab4baf2f" />


Quinta

<img width="959" height="539" alt="721511380-9d677901-c3b9-42d4-8335-8c45276910ce" src="https://github.com/user-attachments/assets/79627f98-b0a1-42b9-85bc-823ebe8e9edc" />


 Configuración de la Red :configuración de adaptadores de red de VirtualBox y terminales con ip a y ping -c 4).
 
 
 
 Como VirtualBox por defecto usa NAT y no permite comunicación directa entre máquinas, configuramos el adaptador de red correspondiente (Solo-Anfitrión / Red Interna) para conectarlas en el mismo segmento 192.168.56.x. Con el comando ip a obtuvimos la dirección IP de cada máquina y comprobamos la conectividad ejecutando ping -c 4 tanto desde g02-grafica hacia g02-consola como viceversa, logrando respuesta exitosa sin pérdida de paquetes.  
 
  
Conexión remota por SSH  Terminal
Con la red operativa, pasamos a controlar la máquina de consola de forma remota desde la máquina gráfica mediante SSH. Primero verificamos en Rocky Linux que el servicio estuviera activo ejecutando sudo systemctl status sshd. Luego, desde la terminal de Linux Mint, nos conectamos usando ssh usuario@192.168.56.xx. Como se observa en el prompt de la terminal, logramos el control remoto completo de g02-consola."   


Instantáneas y validación final 
<img width="959" height="539" alt="721640833-53bfcc7c-2261-484a-b897-f8d33e212040" src="https://github.com/user-attachments/assets/87534139-9a93-4544-a2f2-120dff83782a" />

<img width="959" height="539" alt="721641952-991d3d87-1ed5-4841-bb78-333ea0765c56" src="https://github.com/user-attachments/assets/c772a207-67a2-4847-8a04-d86d498f3f29" />

Finalmente, creamos el archivo codigo_sprint1.txt con el código del grupo (NN02-DT7E) en ambas máquinas para validar la entrega. Con todo configurado y probado, apagamos ambas máquinas y tomamos las instantáneas (Snapshots) tanto de g02-grafica como de g02-consola para asegurar un punto de restauración limpio ante cualquier cambio futuro. Con esto completamos al 100% los requerimientos del Sprint 1. Muchas gracias."  









