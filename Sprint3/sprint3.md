# Sprint 3 DESARROLLO
- CON EL SPRINT 3 CONCLUIMOS LA VIRTUALIZACION Y EL PROYECTO FINAL
## Codigo de grupo (NN02-HDMB)
- muy necesario para que la entrega del sprint 3 sea valido
### Codigo impreso en Linux Mint g02-grafica

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/2975e486-e3d8-4ded-a191-5428bba8ffb4" />

### Codigo impreso en Linux Rocky g02-consola

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/4fc92447-0430-400f-a6da-447a3384b174" />

##  Información general
- En este apartado se data los recursos a utilizar

|Recurso |Tipo|
|---|---|
|**Máquina gráfica:**| Linux Mint|  
|**Máquina de consola:**| Rocky Linux|  
|**Imagen base de Docker:**| Debian|  

### Objetivo del Sprint 3
- Aqui se data el objetivo dado en el campus código sprint-3 necesario para la nota máxima el cual es Implementar y documentar el uso de tecnologías de virtualización y contenedores mediante Docker y Kubernetes, utilizando Debian como imagen base que se le asigna a nuestro grupo, Además configurar un entorno Minikube para desplegar aplicaciones administrar Pods y comprobar el funcionamiento de los servicios

### Recopilación de todo lo necesario para completar el sprint 3 al 100% de la nota maxima

| recurso | Función |
|---|---|
| Linux Mint | Sistema operativo de la máquina gráfica|
| Rocky Linux | Sistema operativo de la máquina de consola|
| Debian | Distribución utilizada como imagen base de Docker|
| Docker | Plataforma para construir y administrar contenedores|
| Docker Hub | Plataforma para publicar y descargar imágenes Docker|
| Kubernetes | Sistema para administrar aplicaciones en contenedores|
| Minikube | Herramienta para ejecutar Kubernetes localmente|

### Paso previo al Punto 4 ajustar parámetros para g02-consola
- es muy necesario para poder correr el minikube (instruccion dada en el pdf 'proyecto final SO')

### parametros iniciales de maquina virtual c0nsola g02-consola

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/048d7cca-ee2e-4c99-b687-03a5081736fc" />

### PRUEBA NUMERO 1 (4096 MB)
- SE HACE LA PRIMERA PRUEBA CON EL OBJETIVO DE VER SI EL COMPUTADOR HOST LO SOPORTA ES DE (7.7 GB)

<img width="783" height="497" alt="image" src="https://github.com/user-attachments/assets/0ddfeba3-4fe4-4fe4-a052-fd405c8455af" />

- Caracteristicas nuevas 4 gb g02-consola

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/57a3694d-e4ef-43cf-97fc-609584717c9a" />

- algunos parametros de memoria y conexion con github

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/c0387fae-64f3-4167-9bb7-38460c500801" />

### Punto 1 Dockerfile

### Puntos necesarios para coronar el punto 1 dockerfile

- Partir de la imagen base asignada (debian)
- Instalar git curl un editor y un compilador usando apt
- Crear un usuario sin permisos de administrador
- Que cada instrucción tenga un comentario

### Imagen base para docker file

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/5cda1a86-6777-412e-8a51-07e278158861" />

### IMAGEN DE DOCKER 
<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/840d0094-5fb1-4007-aff1-57a432ffb006" />

### Instalando la herramientas git, curl, nano, gcc && rm

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/f23a21b7-eb73-494f-b4cb-d5588e1e6e87" />

### COMPROBRANDO LA IMAGEN 

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/52605144-c2fe-4a19-a42d-2a954d8dec00" />

### IMAGEN CREADA 

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/e9a21ff5-c39f-43b6-8aa5-1084a5b6d89e" />

## PARTE HECHA POR ANDRES MEZTIZO
- esta seccion andres hizo el procedimiento necesario para completar el punto 1 

##  Construcción de la imagen Docker

- Para desarrollar esta actividad se creó un archivo llamado Dockerfile, utilizando Debian como imagen base.

Se instalaron las siguientes herramientas:

- Git: sistema de control de versiones.
- Curl: herramienta para realizar solicitudes desde la terminal.
- Nano: editor de texto.
- Build-essential: conjunto de herramientas para compilar programas.

También se creó un usuario llamado (`estudiante`,) sin privilegios administrativos, para ejecutar los procesos dentro del contenedor.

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

### Punto 2: Contenedor 
- Ítems necesarios para completar el punto 2
(run, ps, exec, logs, stop, rm, inspect)
- un contenedor interactivo
- todos los comando utilizados seran anexados a la parte final de este recorrido para llevar un mejor orden esto es necesario y lo exige las instrucciones dadas en el campus Codigo-sprint 3

### Arrancar el contenedor en segundo plano
- Esto es posible por que usa la imagen propia arranca interactivo deja un mensaje en los logs para que docker logs tenga salida visible

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/fcc528d7-7deb-489c-92a1-25ec5a0808c8" />

### Docker ps 
- para ver si el contenedor esta corriendo

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/5bfe61a2-fbfd-4a00-81be-53430290b3a2" />

### Parte 2.1 Usuarios sin privilegios 
- podemos ver que esta brayan

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/8d1c776d-7555-46ea-aba9-63ad5cf4d953" />

### Herramientas y su respectiva version

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/955a0767-ba46-45dc-8a4a-d1fa0ab7b3ea" />

### Ver log

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/00744acd-e62f-46e2-802b-ff905ff161f9" />

### Inspeccion del contenedor 

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/a11b6448-0de1-4b87-b26e-0da4f7c0fb69" />

### Detener el contenedor y ver contenedores

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/a54f8d90-382d-4b35-af7f-5cf4a186d501" />

### Eliminar g02-contenedor con docker rmi

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/bcf2b929-c4e9-42eb-9901-21ed70ef6241" />

### Menos un contenedor

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/268a1add-722a-4e72-8b1d-bb7df95a31da" />

## Parte hecha por Andres meztizo
- En esta seccion Andres Meztizo demuestra el procedimiento para realizar el punto 2 contenedores 

### Creación y administración de contenedores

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

### punto 3 Docker HUB
**Puntos necesarios para concluir con exito el punto 3**
- Etiquetar la imagen como usuario/nombre:versión y publicarla con docker push.
- Borrar la imagen local y bajarla con docker pull.
- Escribir el README de la imagen con: nombre del grupo la distribución base las herramientas y el comando 
docker run
- Usuario (brayandockerg2)

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/9c774c30-96bc-4906-9fa9-dd1d0164c1ef" />

**comprobacion de imagenes existentes y aplicar docker push**

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/c8f0292a-7ea4-43ab-9669-dca8bccc65d4" />

### shad256

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/d453922e-121c-41fe-a170-8bdcad6c80d5" />

### brayandockerg2 etiquetado

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/8c1e796f-7bd1-4b04-8773-0478d8135a5e" />

### Descripcion del repositorio

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/87535c69-06fb-4ab9-9a49-408dd7e2862a" />

### README 

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/5743a7bd-7341-45df-94ba-ddcefcebdcf7" />

### Eliminar imagen local y bajarla con pull
- imagen eliminada

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/88b2e34a-9fc8-4dbc-b72c-56771efc4912" />

- Comprobante de que solo hay una imagen

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/6980f94d-5c9b-47aa-b826-d7cc419dbb33" />

- Bajando la imagen del repositorio con docker pull

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/6ebf6fa3-d44f-4509-a116-67abe301113d" />

- Imagen descargada

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/5517d907-7567-4c6d-8a72-a57e6d13ada9" />

- Comprobante de que hay dos images una hello wold y la segunda es la descargada desde el repositorio con docker pull

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/d9efe58c-d330-4787-92f9-4917dd873b57" />

## Parte hecha por Andres Meztizo en esta seccion andres pone a prueba los puntos necesarios para culminar el punto 3 de docker hub

## Publicación de la imagen en Docker Hub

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

### Punto 4 Kubernetes y el Minikube
- preparando los requisitos necesarios para instalar el minikube instruccion dada en el PDF proyecto final s02

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/5536585a-b587-4f5f-8eb5-8cdee3e49ac6" />

### Instalacion del MiniKube

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/292ff186-55c3-4a11-8d13-600fd8eb8447" />

### Arrancando el minikube

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/bbe7e9b5-5d30-4e97-ad28-0376972a67df" />

### Problema 1 sin espacio

- GUEST_PROVISION_NOSPACE: no space left on device
- mientras el minikube trataba de extraer la imagen base /var es de solo 3GB la imagen necesita 20 GB

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/a3fe8dd6-fa86-4c28-8231-d1d0ed38a2fd" />

### Solucion
- se agrega otro disco virtual de 40 GB y se hace la partición /var/lib/docker para evitar borrar lo hecho en el sprint 1 y 2
- particion del segundo disco

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/00b85f89-069c-4f0d-a048-b472e8dbd3b2" />

- Migrando los datos de docker al segundo disco 

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/ba54bc69-b3d1-441b-8444-43b1fb20fbbe" />

- Datos contenereados en el directorio

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/1312b0ab-51e3-46ae-a6b9-9c364f83f5e9" />

- hacer permanentes los montajes permanentes y migrar los datos de la cache del minicube y se pasan al disco gigante

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/beeb4288-f56e-4577-b760-57c7e5cb1842" />

- comprobamos que ahora /var tiene el espacio necesario para albergar el miniKube y vemos la imagen intacta

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/c8eb7cb4-484c-4ab0-a35b-19b59de8c108" />

- error /var todavia sigue en 3GB por que el parametro se no lo rescribio

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/87cb59cb-f2c3-412b-b0da-4e4262a3c63e" />

- nueva distribucion con var/lib en 39 GB siginifica que tiene espacio de sobra para soportar al miniKube

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/0d818bf8-140f-4ab5-9525-c6922d6ed3c0" />

### volviendo arrancar el miniKube

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/cec85765-dace-4062-94ad-e5a3ad0c1676" />

### POR FIIIN EL MINUKUBE YA INSTALADO Y DESGADO LA IMAGEN BASE 
- Aqui cabe a recalcar que el mismo sistema le asigno 3.7 GB por que el host esta en su maxima capacidad

### miniKube en READY

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/9cafe2a0-1b73-47f1-a4ee-16d6551ff972" />

### REPLICAS 

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/c97ec2cd-9b61-4e27-8a36-bd29610a8399" />

### SOLUCIONANDO EL ERROR DE LA LINEA 16


<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/7397d581-6842-49e0-a96f-50e631e41362" />

### Punto importante los nodos todavia no estaban en ready en la captura anterior debido a que estaba descargando las imagenes

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/a4996ce6-ee3f-4a6e-9cea-1c25c8a73067" />

- replicas de kubernetes en READY

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/badafdae-0a3a-4500-b15f-05c708670429" />

### entrada de usuario sin privilegios y la herramienta git
- Usuario brayan

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/043ba690-eb20-4d6e-b879-0659f4312510" />

- version de git

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/340b21bf-9b1a-42b5-9ee8-f2adf0a9a507" />

- escalado de las cuatro replicas RUNNING

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/d2d8bf76-052b-4178-98d7-7f18e5c960f7" />

- BORRADO DE PODS
- EN LA CAPTURA ANTERIOR VERIFICAMOS QUE HAY CUATRO REPLICAS AHORA VAMOS HACER EL BORRADO DE UNA

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/a024d56a-3363-42a6-ba08-d5dbb3524902" />

### dato importante

<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/a03c9f13-5046-4af7-942d-6842a9fe813e" />

comprobante de que los 4 pod a pesar de que ha sido eliminado uno crea otro y si pongo a dormir a todos siguen corriendo esto es porque Al borrar el pod 5l9j8 el ReplicaSet asociado al Deployment detectó que solo quedaban 3 réplicas y creó automáticamente el pod 5l55b para volver a las 4 réplicas deseadas. Kubernetes mantiene el estado declarado mediante este bucle de reconciliación ademas el miniKube corre en --driver=docker del mi usuario brayan17 sin sudo


























## Instalación y configuración de Minikube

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

## Creación del Deployment de Kubernetes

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

###  Acceso a un Pod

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

### Escalamiento del Deployment

Se aumenta el número de réplicas de dos a cuatro:

```bash
minikube kubectl -- scale deployment g02-deployment --replicas=4
```

Se verifica el resultado:

```bash
minikube kubectl -- get pods
```

### Eliminación de un Pod

Se elimina uno de los Pods:

```bash
minikube kubectl -- delete pod NOMBRE_DEL_POD
```

Se vuelven a consultar los Pods:

```bash
minikube kubectl -- get pods
```

### Explicación del funcionamiento

Un Deployment administra un ReplicaSet, que se encarga de mantener el número de réplicas configurado. Cuando se elimina un Pod, Kubernetes detecta que existe una réplica faltante y crea otro Pod para recuperar el estado deseado.

### Evidencias

[Insertar captura del Deployment aplicado]

[Insertar captura de los dos Pods iniciales]

[Insertar captura de acceso al Pod y ejecución de comandos]

[Insertar captura del escalamiento a cuatro réplicas]

[Insertar captura de eliminación y recreación de un Pod]





## Conclusión del Sprint 3

Durante este Sprint se trabaja con Docker y Kubernetes para comprender el proceso de construcción, publicación y administración de contenedores. Se utiliza Debian como imagen base y se configura un usuario sin privilegios administrativos. Además, mediante Minikube se implementa un Deployment que permite administrar varias réplicas y comprobar la capacidad de Kubernetes para mantener el estado deseado de una aplicación.

##  Conclusiones individuales

**Integrante  – [andres elias vergara mestizo]:**

concluyo que la asignatura so me ah enseñado muchos conocimientos necesarios para el transcurso de mi carrera no solo en la identificacion de codigo atravez del cmd , si no tambien dando ah entender que es un so, eh adquirido conocimientos los cuales pueden mejorar,pero aun asi es una asignatura la cual me ah enseñado mucho de virtualizacion,docker y distintos conocimientos en especial este proyecto el cual ,nos ayuda ah aplicar todo esa teoria vista a lo largo del semestre.

**Integrante  – [Nombre]:**

[Escribir una conclusión individual de 4 a 6 líneas sobre los conocimientos adquiridos y las actividades realizadas.]




## Enlaces del proyecto

- **Video de sustentación:** [ENLACE DEL VIDEO]

tmux new -s espejo
tmux attach -t espejo


