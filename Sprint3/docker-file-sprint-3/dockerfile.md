# Imagen base asignada al Grupo 2: Debian
FROM debian:latest
# Actualizar índices de paquetes e instalar git, curl, editor nano y compilador
RUN apt-get update && apt-get install -y git curl nano gcc && rm -rf /var/lib/ap...
# Crear un usuario sin privilegios de administrador
RUN useradd -m -s /bin/bash brayan
# Ejecutar el contenedor con el usuario sin privilegios
USER brayan
# Establecer el directorio de trabajo dentro del contenedor
WORKDIR /home/brayan
# Comando por defecto al iniciar el contenedor
CMD ["bash"]
