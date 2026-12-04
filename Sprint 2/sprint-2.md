# **SPRINT 2 DESARROLLO**
## **Los 8 PUNTOS que aseguran la nota máxima (1.2) para sprint 2  
### ** CHECKLIST
- 1. Usuarios y Grupo (proyecto, /srv/proyecto).
- 2. Sudo y permisos (chmod, chown, wheel).

     2.1 chmod
     Define qué se puede hacer con un archivo o carpeta (leerlo, modificarlo o ejecutarlo) y quién puede hacerlo (el dueño, su grupo o el resto de usuarios).
     <img width="959" height="539" alt="Captura de pantalla 2026-12-03 011828" src="https://github.com/user-attachments/assets/d9ad211c-7f11-4729-b828-f119900011e3" />
     2.2 chown
     Define de quién es el archivo o carpeta. Sirve para traspasar la propiedad de un archivo a otro usuario o asignarlo a un grupo de trabajo.
     <img width="955" height="527" alt="Captura de pantalla 2026-12-03 022109" src="https://github.com/user-attachments/assets/52e2d1a0-531e-45c4-8ddd-e201407e4402" />
     2.3 wheel
     A diferencia de (chmod y chown, wheel) no es un comando, sino un grupo especial de usuarios en Linux (como Rocky Linux).Su función es dar permisos de administrador           sudo a los usuarios que estén dentro de él.
     <img width="953" height="539" alt="Captura de pantalla 2026-12-03 022836" src="https://github.com/user-attachments/assets/b89d79ee-58f0-4557-95df-da8ed3da78c3" />
- 3. Firewall (SSH sí, resto no; puerto 8080).
- 4. Llave SSH (entrar sin contraseña y actualizar).
- 5. Script gráfico (con función, if, ciclo, lanzador .desktop).
- 6. Script de consola (con argumentos y validaciones).
- 7. Procesos (estados R, S, T, Z).
- 8. Docker Engine (hello-world y grupo docker).

      8.1 Instalar Docker Engine
      Se instala el motor principal de Docker, la interfaz de línea de comandos y el entorno de ejecución containerd:
      <img width="934" height="527" alt="Captura de pantalla 2026-12-03 220737" src="https://github.com/user-attachments/assets/770492c2-d264-450c-ac65-ee9a2f4944bc" />
      se utiliza el codigo:sudo dnf install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

      8.2 Iniciar y habilitar el servicio de Docker
     <img width="932" height="521" alt="Captura de pantalla 2026-12-03 221319" src="https://github.com/user-attachments/assets/9d23d9e4-9d64-4edd-9894-e25b624c3b84" />

     8.3 Configurar el grupo docker (usar Docker sin sudo)
       Crea el grupo docker
     <img width="959" height="538" alt="Captura de pantalla 2026-12-03 222441" src="https://github.com/user-attachments/assets/a07756f8-25f9-492a-bc5b-5c146fca4edd" />




|Numero de punto |Estado|Marcar como completado|
|---|---|---|
|punto 1|solo falta subir capturas de pantalla|completado al 100%|
|punto 2||completado al 100%|
|punto 3|||
|punto 4|||
|punto 5|||
|punto 6|||
|punto 7|||
|punto 8|||


