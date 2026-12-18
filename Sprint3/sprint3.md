# Sprint 3 – Implementación de Docker y Kubernetes

## 1. Información general

**Proyecto:** Proyecto Final – Sistemas Operativos  
**Grupo:** 02  
**Sprint:** 3  
**Máquina gráfica:** Linux Mint  
**Máquina de consola:** Rocky Linux  
**Imagen base de Docker:** Debian  
**Periodo académico:** Segundo semestre de 2026.

## 2. Objetivo del Sprint 3

Implementar y documentar el uso de tecnologías de virtualización y contenedores mediante Docker y Kubernetes, utilizando Debian como imagen base. Además, configurar un entorno Minikube para desplegar aplicaciones, administrar Pods y comprobar el funcionamiento de los servicios.

## 3. Tecnologías utilizadas

| Tecnología | Función |
|---|---|
| Linux Mint | Sistema operativo de la máquina gráfica. |
| Rocky Linux | Sistema operativo de la máquina de consola. |
| Debian | Distribución utilizada como imagen base de Docker. |
| Docker | Plataforma para construir y administrar contenedores. |
| Docker Hub | Plataforma para publicar y descargar imágenes Docker. |
| Kubernetes | Sistema para administrar aplicaciones en contenedores. |
| Minikube | Herramienta para ejecutar Kubernetes localmente. |
| Git y GitHub | Herramientas para controlar versiones y documentar el proyecto. |

## 4. Construcción de la imagen Docker

Para desarrollar esta actividad se creó un archivo llamado `Dockerfile`, utilizando Debian como imagen base.

Se instalaron las siguientes herramientas:

- Git: sistema de control de versiones.
- Curl: herramienta para realizar solicitudes desde la terminal.
- Nano: editor de texto.
- Build-essential: conjunto de herramientas para compilar programas.

También se creó un usuario llamado `estudiante`, sin privilegios administrativos, para ejecutar los procesos dentro del contenedor.

### Contenido del Dockerfile

```dockerfile
FROM debian:stable-slim

RUN apt-get update && apt-get install -y \
    git \
    curl \
    nano \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

RUN useradd -m -s /bin/bash estudiante

USER estudiante

WORKDIR /home/estudiante

CMD ["bash"]
```

### Construcción de la imagen

Se utilizó el siguiente comando:

```bash
docker build -t g02-debian:1.0 .
```

Para comprobar que la imagen fue creada:

```bash
docker images
```

Para verificar el usuario configurado:

```bash
docker run --rm g02-debian:1.0 whoami
```

**Resultado esperado:** `estudiante`.

### Evidencias

<img width="956" height="536" alt="crear docker y cargar debian" src="https://github.com/user-attachments/assets/20210d88-3d1b-4455-af87-71670ef5c6d5" />


<img width="956" height="531" alt="imagen debian" src="https://github.com/user-attachments/assets/d4a12b97-a562-4b36-b169-b7a2afff869c" />


<img width="956" height="536" alt="crear docker y cargar debian" src="https://github.com/user-attachments/assets/f41dff33-fa8d-45a7-85e6-c52f67c6ce61" />

<img width="953" height="533" alt="captura estudiante" src="https://github.com/user-attachments/assets/1ff5e998-5d95-40cf-a35d-ded33be841e9" />

<img width="950" height="535" alt="docker run whoami" src="https://github.com/user-attachments/assets/4e255d83-42de-41a8-8510-9ece7bbd147f" />


## 5. Creación y administración de contenedores

Se creó un contenedor a partir de la imagen `g02-debian:1.0`.

Comando utilizado:

```bash
docker run -dit --name g02-contenedor g02-debian:1.0 bash -c 'while true; do echo "Contenedor del grupo 02 funcionando"; sleep 60; done'
```

Para consultar los contenedores:

```bash
docker ps
docker ps -a
```

Para ingresar al contenedor:

```bash
docker exec -it g02-contenedor bash
```

Dentro del contenedor se realizaron comprobaciones:

```bash
whoami
git --version
curl --version
exit
```

Otros comandos utilizados para administrar el contenedor:

```bash
docker logs g02-contenedor
docker inspect g02-contenedor
docker stop g02-contenedor
docker rm g02-contenedor
```

### Evidencias

<img width="950" height="533" alt="final1" src="https://github.com/user-attachments/assets/679d20e5-ddd8-4d57-8046-a1df0217a061" />



<img width="959" height="538" alt="cog1" src="https://github.com/user-attachments/assets/c34647e4-dfe7-4ea7-befc-892f024a0920" />


<img width="956" height="535" alt="kill" src="https://github.com/user-attachments/assets/0e0dae54-af26-4d2d-8826-fac42dbbd566" />



## 6. Publicación de la imagen en Docker Hub

La imagen construida se publica en Docker Hub para permitir su descarga y utilización desde otros entornos.

Primero se inicia sesión:

```bash
docker login
```

Se etiqueta la imagen:

```bash
docker tag g02-debian:1.0 TU_USUARIO/g02-debian:1.0
```

Se publica:

```bash
docker push TU_USUARIO/g02-debian:1.0
```

Para comprobar la publicación se consulta el repositorio:

**Enlace de Docker Hub:** [docker push andreseliasvergara2565191/g02-debian:tagname]

Posteriormente, se comprueba la descarga:

```bash
docker pull TU_USUARIO/g02-debian:1.0
```

### Evidencias

<img width="958" height="527" alt="repositorio" src="https://github.com/user-attachments/assets/e9307cad-de2d-44d8-8f12-79a47895b495" />


<img width="959" height="529" alt="final2" src="https://github.com/user-attachments/assets/063e1adc-ed42-40b7-ad00-b5b3498519ed" />



<img width="955" height="533" alt="final2 1" src="https://github.com/user-attachments/assets/73b6645b-48bb-46f5-9dba-f7b7203b59a7" />





## 7. Instalación y configuración de Minikube

Se utiliza Minikube para implementar un entorno local de Kubernetes en la máquina Rocky Linux.

La instalación se realiza mediante:

```bash
curl -LO https://storage.googleapis.com/minikube/releases/latest/minikube-linux-amd64

sudo install minikube-linux-amd64 /usr/local/bin/minikube
```

Para verificar la instalación:

```bash
minikube version
```

Se inicia Minikube utilizando Docker como controlador:

```bash
minikube start --driver=docker
```

Se comprueba el estado:

```bash
minikube status
```

Y se consultan los nodos:

```bash
minikube kubectl -- get nodes
```

### Evidencias

[Insertar captura de la versión de Minikube]

[Insertar captura de Minikube iniciado]

[Insertar captura de los nodos de Kubernetes]

## 8. Creación del Deployment de Kubernetes

Se crea un archivo llamado `deployment.yaml` para desplegar la imagen publicada en Docker Hub.

El Deployment se configura inicialmente con dos réplicas.

### Archivo deployment.yaml

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: g02-deployment
spec:
  replicas: 2
  selector:
    matchLabels:
      app: g02
  template:
    metadata:
      labels:
        app: g02
    spec:
      containers:
        - name: debian
          image: TU_USUARIO/g02-debian:1.0
          imagePullPolicy: Always
          command: ["sleep", "infinity"]
```

Se aplica la configuración:

```bash
minikube kubectl -- apply -f deployment.yaml
```

Se consultan los Pods:

```bash
minikube kubectl -- get pods
```

Se consulta el Deployment:

```bash
minikube kubectl -- get deployments
```

### 8.1. Acceso a un Pod

Se ingresa a uno de los Pods creados:

```bash
minikube kubectl -- exec -it NOMBRE_DEL_POD -- sh
```

Dentro del Pod se ejecutan:

```bash
whoami
git --version
```

Después se sale con:

```bash
exit
```

### 8.2. Escalamiento del Deployment

Se aumenta el número de réplicas de dos a cuatro:

```bash
minikube kubectl -- scale deployment g02-deployment --replicas=4
```

Se verifica el resultado:

```bash
minikube kubectl -- get pods
```

### 8.3. Eliminación de un Pod

Se elimina uno de los Pods:

```bash
minikube kubectl -- delete pod NOMBRE_DEL_POD
```

Se vuelven a consultar los Pods:

```bash
minikube kubectl -- get pods
```

### 8.4. Explicación del funcionamiento

Un Deployment administra un ReplicaSet, que se encarga de mantener el número de réplicas configurado. Cuando se elimina un Pod, Kubernetes detecta que existe una réplica faltante y crea otro Pod para recuperar el estado deseado.

### Evidencias

[Insertar captura del Deployment aplicado]

[Insertar captura de los dos Pods iniciales]

[Insertar captura de acceso al Pod y ejecución de comandos]

[Insertar captura del escalamiento a cuatro réplicas]

[Insertar captura de eliminación y recreación de un Pod]

## 9. Documentación y control de versiones

El desarrollo del proyecto se documenta en GitHub, donde se almacenan los archivos de configuración, Dockerfile, manifiestos de Kubernetes, evidencias y documentación de cada Sprint.

**Repositorio del grupo:** [PEGAR AQUÍ EL ENLACE DE GITHUB]

Se registran los cambios mediante commits individuales que reflejan las actividades realizadas por cada integrante.

## 10. Conclusión del Sprint 3

Durante este Sprint se trabaja con Docker y Kubernetes para comprender el proceso de construcción, publicación y administración de contenedores. Se utiliza Debian como imagen base y se configura un usuario sin privilegios administrativos. Además, mediante Minikube se implementa un Deployment que permite administrar varias réplicas y comprobar la capacidad de Kubernetes para mantener el estado deseado de una aplicación.

## 11. Conclusiones individuales

**Integrante 1 – [Nombre]:**

[Escribir una conclusión individual de 4 a 6 líneas sobre los conocimientos adquiridos y las actividades realizadas.]

**Integrante 2 – [Nombre]:**

[Escribir una conclusión individual de 4 a 6 líneas sobre los conocimientos adquiridos y las actividades realizadas.]

**Integrante 3 – [Nombre]:**

[Escribir una conclusión individual de 4 a 6 líneas sobre los conocimientos adquiridos y las actividades realizadas.]

## 12. Uso de herramientas de inteligencia artificial

Durante el desarrollo del proyecto se utilizaron herramientas de inteligencia artificial como apoyo para comprender comandos, resolver dudas técnicas, revisar configuraciones y organizar la documentación.

Los integrantes verificaron los procedimientos y realizaron las actividades prácticas correspondientes.

## 13. Enlaces del proyecto

- **Repositorio GitHub:** [ENLACE DEL REPOSITORIO]
- **Imagen Docker Hub:** [ENLACE DE DOCKER HUB]
- **Video de sustentación:** [ENLACE DEL VIDEO]

