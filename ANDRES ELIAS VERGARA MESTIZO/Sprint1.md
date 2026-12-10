                                                        INSTALACION DE LAS 2 MAQUINAS VIRTUALES
Primero, montamos dos máquinas virtuales con particionado manual para aprovechar los recursos del equipo anfitrión:La máquina gráfica (g02-grafica), con Linux Mint XFCE 22.3 de 64 bits. Creamos manualmente tres particiones: / (raíz en ext4 de 15 GB), swap de 3 GB y /home de 3.9 GB. Verificamos su estado con los comandos hostname, lsblk, df -h y cat /etc/fstab,




además de instalar y probar los navegadores Firefox y Chromium, junto con los editores Gedit y Nano.La máquina de consola (g02-consola), con Rocky Linux 9 en modo consola sin entorno gráfico. Aquí configuramos cuatro particiones: / de 15 GB, /var de 3 GB pensando en el futuro uso de Docker, swap de 3 GB y /home de 4 GB. Luego instalamos las cinco herramientas requeridas mediante dnf: make, rsync, curl, git y wget, verificando sus versiones."3. Configuración de la Red (1:15 – 1:55)(En pantalla: Configuración de adaptadores de red de VirtualBox y terminales con ip a y ping -c 4)."Como VirtualBox por defecto usa NAT y no permite comunicación directa entre máquinas, configuramos el adaptador de red correspondiente (Solo-Anfitrión / Red Interna) para conectarlas en el mismo segmento 192.168.56.x. Con el comando ip a obtuvimos la dirección IP de cada máquina y comprobamos la conectividad ejecutando ping -c 4 tanto desde g02-grafica hacia g02-consola como viceversa, logrando respuesta exitosa sin pérdida de paquetes."   4. Conexión remota por SSH (1:55 – 2:30)(En pantalla: Terminal de Rocky Linux con systemctl status sshd y terminal de Linux Mint conectada por SSH)."Con la red operativa, pasamos a controlar la máquina de consola de forma remota desde la máquina gráfica mediante SSH. Primero verificamos en Rocky Linux que el servicio estuviera activo ejecutando sudo systemctl status sshd. Luego, desde la terminal de Linux Mint, nos conectamos usando ssh usuario@192.168.56.xx. Como se observa en el prompt de la terminal, logramos el control remoto completo de g02-consola."   5. Instantáneas y validación final (2:30 – 3:00)(En pantalla: Panel de Instantáneas en VirtualBox de ambas VM y el archivo codigo_sprint1.txt)."Finalmente, creamos el archivo codigo_sprint1.txt con el código del grupo (NN02-DT7E) en ambas máquinas para validar la entrega. Con todo configurado y probado, apagamos ambas máquinas y tomamos las instantáneas (Snapshots) tanto de g02-grafica como de g02-consola para asegurar un punto de restauración limpio ante cualquier cambio futuro. Con esto completamos al 100% los requerimientos del Sprint 1. Muchas gracias."  









