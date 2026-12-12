# ApuntUS

## Miembros del grupo L2-ABS-1

1. Baltasar Castro, Javier
1. Gómez Arias, Pablo
1. Steri, Giulia

## 1. Introducción al problema

![Titulo](Assets/Titulo.jpeg)

### Contexto

El Grado en Ingeniería Informática – Ingeniería del Software de la Escuela Técnica Superior de Ingeniería Informática (ETSII) de la Universidad de Sevilla se organiza en cuatro cursos, cada uno con sus asignaturas. Los estudiantes están acostumbrados a utilizar ApuntUS, una web donde pueden subir y descargar apuntes de cada asignatura de la carrera.

### Clientes y Usuarios

El cliente es el alumnado de la titulación, que ha presentado una queja formal debido a la mala organización de la web. Los usuarios son los estudiantes del grado, que necesitan encontrar material fiable con el que apoyarse en sus estudios y compartir sus propios apuntes. Algunos de ellos actúan como moderadores, encargados de revisar el contenido, y además existe una administración responsable de gestionar la plataforma.

### Situación actual

El grado dispone de una web donde los estudiantes pueden subir apuntes, pero funciona sin ningún tipo de organización: todos los archivos se suben juntos, sin distinguir curso, asignatura ni tipo. Esto ha terminado ocasionando confusiones con los apuntes y un deterioro en el uso de la web. La web funciona sobre un servidor de base de datos MariaDB.

### Problemas detectados

- Dificultad para encontrar material: para localizar los apuntes de una asignatura hay que revisar un listado enorme.
- Material mezclado y desactualizado: los apuntes de teoría, ejercicios y exámenes están mezclados sin distinción, y no se sabe de qué año es cada uno.
- Ninguna garantía de calidad: no hay forma de saber qué apuntes son buenos antes de descargarlos. 
- Falta de control del contenido: no existe ningún método para retirar el material inadecuado.

### Expectativas

Por demanda estudiantil, se quiere realizar una renovación completa de la web, inspirada en otras como Wuolah, pero centrada en una única titulación (Ingeniería Informática – Ingeniería del Software). Este cambio debe permitir:

- Clasificar los apuntes por curso, asignatura y tipo, y buscarlos y ordenarlos por fecha, descargas o valoración.
- Que los estudiantes puedan valorar y comprobar la calidad de los apuntes con un sistema de reseñas de 1 a 5 estrellas.
- Denunciar apuntes inadecuados, para que un moderador los revise y se impida subir apuntes a los usuarios reincidentes.
- Que el administrador detecte las asignaturas con poco material para promover la subida de apuntes en aquellas que tengan mayor escasez.

Con ello se pretende que la web deje de estar completamente desorganizada y se convierta en una herramienta fiable y fácil de usar en la que se fomente la colaboración entre estudiantes, y que estos la utilicen para ahorrar tiempo y mejorar en los estudios.

## 2. Glosario de términos

|Término|Descripción|Imagen|
|-------|-----------|------|
|Año académico|Periodo lectivo en el que se elabora un apunte, expresado como dos años consecutivos (por ejemplo, 2026/27).|<img src="Assets/Calendario.jpg" width="200" height="200">|
|Apuntes|Documento de estudio que un usuario sube a la plataforma, asociado a una asignatura.|<img src="Assets/Apuntes.png" width="200" height="200">|
|Denuncia|Aviso que un usuario presenta contra un apunte que considera inadecuado.|<img src="Assets/Denuncia.png" width="200" height="200">|
|MariaDB|Sistema gestor de bases de datos sobre el que funciona la web.|<img src="Assets/MariaDB.png" width="200" height="200">|
|Moderación|Conjunto de tareas para mantener el contenido de la plataforma en buen estado.|<img src="Assets/Moderacion.png" width="200" height="200">|
|Ocultación|Situación en la que un apunte deja de aparecer en los listados y no puede descargarse.|<img src="Assets/Ocultacion.png" width="200" height="200">|
|Reseña|Valoración que un usuario escribe sobre un apunte que ha descargado.|<img src="Assets/Reseña.png" width="200" height="200">|
|Veto|Restricción que impide a un usuario subir nuevos apuntes.|<img src="Assets/veto.png" width="200" height="200">|
|Wuolah|Plataforma de intercambio de apuntes entre universitarios que sirve de referencia al proyecto.|<img src="Assets/Wuolah.png" width="200" height="200">|

## 3. Visión general del sistema

### 3.1. Requisitos generales

#### RG-01 Gestionar el catálogo de apuntes

**Como** usuario,  
**quiero** encontrar, subir y descargar apuntes organizados por curso, asignatura y tipo, y que todas las asignaturas dispongan de material suficiente y variado,  
**para** compartir material de estudio y localizar rápidamente el que necesito. 

#### RG-02 Valorar la calidad de los apuntes

**Como** usuario,  
**quiero** valorar los apuntes que he descargado y consultar las valoraciones de los demás,  
**para** distinguir los apuntes de mayor calidad.  

#### RG-03 Moderar el contenido de la plataforma

**Como** moderador,  
**quiero** controlar los apuntes denunciados y a los usuarios que incumplen las normas,  
**para** mantener la calidad y la fiabilidad del contenido.  

### 3.2. Usuarios del sistema

#### Usuario

Es cualquier estudiante registrado en la plataforma. Puede consultar y buscar apuntes, ver las reseñas de estos, subir los suyos y eliminarlos, descargar los de otros compañeros, escribir reseñas y denunciar apuntes inadecuados. También puede consultar su historial de descargas y los apuntes subidos por otros autores.

#### Moderador

Es un usuario con permisos de moderación, por lo que puede hacer todo lo que hace un usuario. Además, revisa las denuncias y decide si se aceptan o se rechazan, consulta las denuncias aceptadas de cada usuario para detectar a los reincidentes, y puede eliminar apuntes de cualquier autor, excepto los que tienen alguna denuncia aceptada. Es el responsable de mantener el contenido de la plataforma en buen estado.

#### Administrador

Es el responsable de la gestión de la plataforma. No es un usuario que suba o descargue apuntes, sino que consulta información de gestión, como el número de apuntes de cada asignatura por tipo o la actividad de los moderadores. Además, gestiona las cuentas de la plataforma, entre ellas las de los moderadores.

## 4. Catálogo de requisitos

### 4.1. Requisitos funcionales

##### R.F.01. Listado de asignaturas por curso

**Como** usuario,  
**quiero** consultar las asignaturas de cada curso de la carrera,  
**para** encontrar rápidamente la asignatura que busco.  

##### R.F.02. Listado de apuntes de una asignatura

**Como** usuario,  
**quiero** consultar los apuntes de una asignatura filtrándolos por tipo (teoría, ejercicios, prácticas, exámenes o trabajos),  
**para** acceder solo al material que necesito.  

##### R.F.03. Búsqueda de apuntes por palabra clave

**Como** usuario,  
**quiero** buscar apuntes por palabras del título, descripción o nombre del autor,  
**para** encontrar material sin tener que navegar por todas las asignaturas.  

##### R.F.04. Ordenación de los apuntes de una asignatura

**Como** usuario,  
**quiero** ordenar los apuntes de una asignatura según el criterio que elija (más recientes, más descargados o mejor valorados),  
**para** encontrar antes el material que más me conviene.  

##### R.F.05. Reseñas de un apunte

**Como** usuario,  
**quiero** consultar la valoración media y las reseñas de un apunte,  
**para** decidir si merece la pena descargarlo.  

##### R.F.06. Apuntes subidos por un usuario

**Como** usuario,  
**quiero** consultar los apuntes que ha subido un usuario,  
**para** encontrar más material de autores que me resultan fiables.  

##### R.F.07. Historial de descargas

**Como** usuario,  
**quiero** consultar el listado de apuntes que me he descargado,  
**para** volver a localizarlos fácilmente.  

##### R.F.08. Denuncias aceptadas de un usuario

**Como** moderador,  
**quiero** consultar el número total de denuncias aceptadas que tiene un usuario,  
**para** saber qué usuario incumple las normas frecuentemente.  

##### R.F.09. Listado de denuncias pendientes

**Como** moderador,  
**quiero** consultar las denuncias pendientes de revisar junto con el apunte denunciado,  
**para** moderar el contenido inadecuado.  

##### R.F.10. Estadísticas de una asignatura

**Como** administrador,  
**quiero** consultar cuántos apuntes tiene cada asignatura, desglosados por tipo,  
**para** detectar asignaturas con poco material.  

##### R.F.11. Listado de moderadores

**Como** administrador,  
**quiero** consultar el listado de moderadores junto con su fecha de nombramiento y el número de denuncias que ha revisado cada uno,  
**para** supervisar la actividad de moderación de la plataforma.  

#### 4.1.1. Requisitos de información

##### R.I.01. Información apuntes

**Como** usuario,  
**quiero** disponer de la siguiente información sobre los apuntes:  
- El título del apunte  
- Una descripción del apunte  
- El archivo del apunte  
- La fecha en la que se subió  
- El año académico (por ejemplo, 2026/27) en el que se elaboró el apunte  
- El tipo del apunte: teoría, ejercicios, prácticas, exámenes o trabajos  
- La asignatura a la que pertenece  
- El usuario que lo subió  

##### R.I.02. Información asignaturas

**Como** usuario,  
**quiero** conocer esta información sobre las asignaturas:  
- El código que la identifica  
- El nombre de la asignatura  
- Los créditos asignados  
- El curso al que pertenece  

##### R.I.03. Información reseñas

**Como** usuario,  
**quiero** disponer de la siguiente información sobre las reseñas:  
- La puntuación otorgada, un número entero entre 1 y 5  
- Opcionalmente, un comentario con las razones de la puntuación  
- La fecha en la que se escribió la reseña  
- El usuario que la escribió  
- El apunte reseñado

##### R.I.04. Información denuncias 

**Como** moderador,  
**quiero** conocer la siguiente información sobre las denuncias:   
- El motivo por el que se presentó la denuncia  
- La fecha en que se realizó la denuncia  
- El estado de la denuncia: pendiente, aceptada o rechazada  
- El usuario que la presentó  
- El apunte denunciado  
- El moderador que la revisó, si ya se ha revisado  

##### R.I.05. Información descargas

**Como** moderador,  
**quiero** conocer la siguiente información sobre las descargas:   
- La fecha en la que se hizo la descarga  
- El usuario que descargó el apunte  
- El apunte descargado  

##### R.I.06. Información cursos  

**Como** usuario,  
**quiero** disponer de la siguiente información sobre los cursos:  
- El curso: primero, segundo, tercero o cuarto   
- Las asignaturas que lo componen  

##### R.I.07. Información usuarios

**Como** administrador,  
**quiero** disponer de la siguiente información sobre los usuarios del sistema:  
- El nombre  
- El email  
- La contraseña de acceso  
- Si es moderador

##### R.I.08. Información moderadores

**Como** administrador,  
**quiero** conocer la siguiente información sobre los moderadores:  
- El usuario que ejerce como moderador  
- La fecha en la que fue nombrado moderador  
- Las denuncias que ha revisado  

#### 4.1.2. Reglas de negocio

##### R.N.01. Reseñas legítimas

**Como** moderador,  
**quiero** que solo pueda reseñar un apunte el usuario que lo haya descargado antes y que no sea su autor,  
**para** que las reseñas provengan de quien realmente ha usado el material y evitar la autopromoción.  

**Pruebas de aceptación**  
- Un usuario que ha descargado un apunte de otro autor escribe una reseña sobre él y la reseña es creada sin problemas.
- Un usuario intenta reseñar un apunte que no ha descargado, o que él mismo subió, y recibe un mensaje de error.

##### R.N.02. Una reseña por usuario y apunte

**Como** moderador,  
**quiero** que un usuario solo pueda escribir una reseña por apunte,  
**para** evitar que se manipule la valoración media.  

**Pruebas de aceptación**  
- Un usuario que no ha realizado una reseña previa sobre un apunte escribe una y se crea sin problemas.
- Ese mismo usuario intenta escribir una segunda reseña sobre el mismo apunte y recibe un mensaje de error.

##### R.N.03. Denuncia única

**Como** moderador,  
**quiero** que un usuario solo pueda denunciar una vez un mismo apunte y que no pueda denunciar los apuntes que él mismo ha subido,  
**para** evitar denuncias repetidas o malintencionadas.  

**Pruebas de aceptación**  
- Un usuario denuncia por primera vez un apunte de otro autor y la denuncia es creada sin problemas.
- Un usuario intenta denunciar de nuevo un apunte que ya había denunciado, o un apunte que él mismo subió, y recibe un mensaje de error.

##### R.N.04. Ocultación por denuncias

**Como** moderador,  
**quiero** que un apunte se oculte automáticamente mientras tenga 10 o más denuncias pendientes de usuarios distintos,  
**para** limitar el impacto de contenido inadecuado hasta que yo las revise.  

**Pruebas de aceptación**  
- Un apunte con 9 denuncias pendientes de usuarios distintos aparece en los listados y se puede descargar.
- Un apunte con 10 denuncias pendientes de usuarios distintos deja de aparecer en los listados de los usuarios.

##### R.N.05. Eliminación de apuntes

**Como** moderador,  
**quiero** que solo el autor de un apunte o un moderador puedan eliminarlo si el apunte no tiene ninguna denuncia aceptada,  
**para** evitar que se borre material subido por otros usuarios.  

**Pruebas de aceptación**  
- El autor de un apunte, o un moderador, elimina el apunte y este deja de aparecer.
- Un usuario que no es el autor ni moderador intenta eliminar un apunte ajeno y recibe un mensaje de error.

##### R.N.06. Límite de denuncias aceptadas

**Como** administrador,  
**quiero** que un usuario pueda tener un máximo de 5 denuncias aceptadas sobre sus apuntes, y que al superarlo no pueda subir más apuntes,  
**para** evitar que usuarios reincidentes sigan publicando contenido inadecuado.  

**Pruebas de aceptación**  
- Un usuario con 5 denuncias aceptadas sobre sus apuntes sube un apunte nuevo sin ningún tipo de problema.
- Un usuario con 6 denuncias aceptadas intenta subir un apunte nuevo y recibe un mensaje de error.

### 4.2. Mapa de historias de usuario  

![Mapa de usuarios](Assets/Mapa_Historias_Usuario.png)

### 4.3. Requisitos no funcionales  

##### R.N.F.01. Tiempo de respuesta en consultas de apuntes

**Como** usuario,  
**quiero** que las búsquedas y los listados de apuntes se muestren en menos de 3 segundos con hasta 500 usuarios concurrentes,  
**para** no perder tiempo al buscar el material que necesito.  

##### R.N.F.02. Disponibilidad

**Como** usuario,  
**quiero** que la disponibilidad del sistema sea lo más cercana posible a 24/7,  
**para** poder consultar los apuntes a cualquier hora, especialmente en época de exámenes.  

##### R.N.F.03. Base de datos MariaDB

**Como** administrador,  
**quiero** que el sistema renovado siga funcionando sobre el servidor de base de datos MariaDB que utiliza actualmente la web,  
**para** aprovechar la infraestructura existente y evitar migraciones innecesarias.

## 5. Modelo conceptual

### 5.1. Diagramas de clases UML

![Modelo Conceptual](Assets/Modelo_Conceptual_ApuntUS.png)

### 5.2. Escenarios de prueba

Para validar el modelo, se definen estos escenarios de prueba con sus diagramas de objetos:   

#### ESCENARIO DE PRUEBA EP-01: Subida de apuntes con denuncias previas

Objetivo: Comprobar que un usuario con denuncias aceptadas por debajo del límite (RN-06) puede subir apuntes.

Descripción textual: El usuario Tommaso subió el 5 de octubre de 2026 el apunte "Ejercicios de SQL" a la asignatura IISSI1 de segundo curso. Los usuarios Sofía y Marco denunciaron ese apunte los días 12 y 14 de octubre, y la moderadora Laura aceptó las dos denuncias. El viernes 30 de octubre de 2026, Tommaso accede a ApuntUS y sube su apunte "Modelo Conceptual", de teoría, a la misma asignatura. El sistema comprueba que Tommaso tiene 2 denuncias aceptadas, que no supera el máximo de 5, y permite la subida.

Objetos involucrados:
- u1: Usuario (nombre="Tommaso", email="tommaso.rossi@gmail.com", contraseña="tommi2026")
- u2: Usuario (nombre="Sofía", email="sofia.han@gmail.com", contraseña="sofia2026")
- u3: Usuario (nombre="Marco", email="marco.gil@gmail.com", contraseña="marco2026")
- m1: Moderador (nombre="Laura", email="laura.perez@gmail.com", contraseña="laura2026", fechaNombramiento="2026-09-01")
- a1: Apunte (título="Modelo Conceptual", descripción="Apuntes del Tema 5 de IISSI1, apartado de Sistemas de Información", fechaSubida="2026-10-30", archivo="tema5_iissi1.pdf", añoAcadémico="2026/27", tipo=TEORÍA)
- a2: Apunte (título="Ejercicios de SQL", descripción="Ejercicios resueltos de SQL", fechaSubida="2026-10-05", archivo="ejercicios_sql.pdf", añoAcadémico="2026/27", tipo=EJERCICIOS)
- d1: Denuncia (motivo="Contiene errores en las soluciones", fecha="2026-10-12", estado=ACEPTADA)
- d2: Denuncia (motivo="El material está copiado de otro autor", fecha="2026-10-14", estado=ACEPTADA)
- as1: Asignatura (código=2050018, nombre="IISSI1", créditos=6)
- c1: Curso (nombre=SEGUNDO)

![EP-01_Diagrama_de_objetos](Assets/EP-01_Diagrama_de_objetos.png)

#### ESCENARIO DE PRUEBA EP-02: Reseña duplicada

Objetivo: Comprobar que un usuario no puede escribir una segunda reseña sobre un apunte que ya ha reseñado (RN-02).

Descripción textual: El apunte "K-mapa", de ejercicios de Circuitos Electrónicos Digitales, asignatura de primero, fue subido por el usuario Marco el 2 de octubre de 2026. La usuaria Sofía lo descarga el domingo 25 de octubre de 2026 y, tras una semana de estudio, escribe el domingo 1 de noviembre de 2026 una reseña de 5 estrellas. Tras aprobar el examen, el martes 3 de noviembre de 2026 intenta escribir otra reseña sobre el mismo apunte para animar a otros usuarios a utilizarlo. El sistema rechaza la acción porque Sofía ya había realizado una reseña de ese apunte.

Objetos involucrados:
- u1: Usuario (nombre="Sofía", email="sofia.han@gmail.com", contraseña="sofia2026")
- u2: Usuario (nombre="Marco", email="marco.gil@gmail.com", contraseña="marco2026")
- a1: Apunte (título="K-mapa", descripción="Ejercicios de K-mapas resueltos", fechaSubida="2026-10-02", archivo="k_mapa.pdf", añoAcadémico="2026/27", tipo=EJERCICIOS)
- d1: Descarga (fecha="2026-10-25")
- r1: Reseña (puntuación=5, comentario="Soluciones muy bien explicadas", fecha="2026-11-01")
- as1: Asignatura (código=2050003, nombre="Circuitos Electrónicos Digitales", créditos=6)
- c1: Curso (nombre=PRIMERO)

![EP-02_Diagrama_de_objetos](Assets/EP-02_Diagrama_de_objetos.png)

## 6. Matrices de trazabilidad

### 6.1. Trazabilidad clases vs Requisitos Funcionales (RF)

|       | Cuenta | Usuario | Moderador | Administrador | Apunte | Descarga | Reseña | Denuncia | Asignatura | Curso |
|:------|:-------|:--------|:----------|:--------------|:-------|:---------|:-------|:---------|:-----------|:------|
| RF-1  |        |         |           |               |        |          |        |          |     X      |   X   |
| RF-2  |        |         |           |               |   X    |          |        |          |     X      |       |
| RF-3  |        |    X    |           |               |   X    |          |        |          |            |       |
| RF-4  |        |         |           |               |   X    |    X     |   X    |          |     X      |       |
| RF-5  |        |         |           |               |   X    |          |   X    |          |            |       |
| RF-6  |        |    X    |           |               |   X    |          |        |          |            |       |
| RF-7  |        |    X    |           |               |   X    |    X     |        |          |            |       |
| RF-8  |        |    X    |           |               |   X    |          |        |    X     |            |       |
| RF-9  |        |         |           |               |   X    |          |        |    X     |            |       |
| RF-10 |        |         |           |               |   X    |          |        |          |     X      |       |
| RF-11 |        |         |     X     |      X        |        |          |        |    X     |            |       |

### 6.2. Trazabilidad clases vs Requisitos de Información (RI)

|       | Cuenta | Usuario | Moderador | Administrador | Apunte | Descarga | Reseña | Denuncia | Asignatura | Curso |
|:------|:-------|:--------|:----------|:--------------|:-------|:---------|:-------|:---------|:-----------|:------|
| RI-1  |        |    X    |           |               |   X    |          |        |          |     X      |       |
| RI-2  |        |         |           |               |        |          |        |          |     X      |   X   |
| RI-3  |        |    X    |           |               |   X    |          |   X    |          |            |       |
| RI-4  |        |    X    |     X     |               |   X    |          |        |    X     |            |       |
| RI-5  |        |    X    |           |               |   X    |    X     |        |          |            |       |
| RI-6  |        |         |           |               |        |          |        |          |     X      |   X   |
| RI-7  |        |    X    |     X     |               |        |          |        |          |            |       |
| RI-8  |        |    X    |     X     |               |        |          |        |    X     |            |       |

### 6.3. Trazabilidad clases vs Reglas de Negocio (RN)

|       | Cuenta | Usuario | Moderador | Administrador | Apunte | Descarga | Reseña | Denuncia | Asignatura | Curso |
|:------|:-------|:--------|:----------|:--------------|:-------|:---------|:-------|:---------|:-----------|:------|
| RN-1  |        |    X    |           |               |   X    |    X     |   X    |          |            |       |
| RN-2  |        |    X    |           |               |   X    |          |   X    |          |            |       |
| RN-3  |        |    X    |           |               |   X    |          |        |    X     |            |       |
| RN-4  |        |    X    |           |               |   X    |          |        |    X     |            |       |
| RN-5  |        |    X    |     X     |               |   X    |          |        |    X     |            |       |
| RN-6  |        |    X    |           |               |   X    |          |        |    X     |            |       |

Nota: Cuenta está vacía al ser clase padre de usuario y administrador. Los requisitos se refieren a estos más que a la cuenta.  

## 7. Modelo relacional en 3FN

```
Cuentas(cuentaId, nombre, email, contraseña)
    PK(cuentaId)
    AK(email)

Usuarios(cuentaId)
    PK(cuentaId)
    FK(cuentaId)/Cuentas

Administradores(cuentaId)
    PK(cuentaId)
    FK(cuentaId)/Cuentas

Moderadores(cuentaId, fechaNombramiento)
    PK(cuentaId)
    FK(cuentaId)/Usuarios

Cursos(cursoId, nombre)
    PK(cursoId)
    AK(nombre)

Asignaturas(asignaturaId, cursoId, código, nombre, créditos)
    PK(asignaturaId)
    AK(código)
    FK(cursoId)/Cursos

Apuntes(apunteId, asignaturaId, autorId, título, descripción, fechaSubida, archivo, añoAcadémico, tipo)
    PK(apunteId)
    FK(asignaturaId)/Asignaturas
    FK(autorId)/Usuarios

Descargas(descargaId, descargadorId, apunteId, fecha)
    PK(descargaId)
    AK(descargadorId, apunteId)
    FK(descargadorId)/Usuarios
    FK(apunteId)/Apuntes

Reseñas(reseñaId, apunteId, usuarioId, puntuación, comentario, fecha)
    PK(reseñaId)
    AK(usuarioId, apunteId)
    FK(apunteId)/Apuntes
    FK(usuarioId)/Usuarios

Denuncias(denunciaId, apunteId, usuarioId, moderadorId, motivo, fecha, estado)
    PK(denunciaId)
    AK(usuarioId, apunteId)
    FK(apunteId)/Apuntes
    FK(usuarioId)/Usuarios
    FK(moderadorId)/Moderadores
```
![Modelo Relacional](Assets/Modelo_Relacional_ApuntUS.png)

### 7.1. Justificación de la estrategia de transformación de jerarquías

En el modelo conceptual hay dos jerarquías: Cuenta, con las subclases Usuario y Administrador (completa y disjunta), y Usuario, con la subclase Moderador (incompleta). En ambas hemos usado la estrategia de una relación para cada clase. Cada subclase tiene como clave primaria la misma que su superclase, y esa clave es además clave ajena hacia ella. Por ejemplo, `Usuarios` tiene `cuentaId` como PK y como FK hacia `Cuentas`, y `Moderadores` tiene `cuentaId` como PK y como FK hacia `Usuarios`.

La principal ventaja es que las claves ajenas del resto de relaciones pueden apuntar directamente a la clase que corresponde. `Apuntes`, `Descargas`, `Reseñas` y `Denuncias` referencian a `Usuarios`, así que un administrador no puede subir, descargar, reseñar ni denunciar apuntes. De la misma manera, `Denuncias.moderadorId` referencia a `Moderadores`, y solo un moderador puede revisar una denuncia. Además, los datos comunes (`nombre`, `email` y `contraseña`) están una sola vez en `Cuentas`, con el email como clave alternativa, y `fechaNombramiento` solo existe para los moderadores, por lo que la jerarquía no introduce valores nulos.

Las otras dos estrategias no nos convencían por estos motivos:

- Con una relación por cada subclase concreta habría que repetir `nombre`, `email` y `contraseña` en varias tablas, y no se podría evitar que un mismo email esté en dos de ellas. Además, las claves ajenas que van a usuarios tendrían que apuntar a más de una tabla, y una clave ajena solo puede apuntar a una.
- Con una única relación para toda la jerarquía, `fechaNombramiento` sería nulo en casi todas las filas. Y tampoco podríamos asegurar con claves ajenas que quien sube un apunte es un usuario o que quien revisa una denuncia es un moderador, así que haría falta un trigger en cada una de esas tablas.

La estrategia que hemos elegido tiene un inconveniente: la base de datos no puede comprobar por sí sola que una cuenta no sea usuario y administrador a la vez ni que no sea ninguno de los dos. Lo controlaremos con triggers en `Usuarios` y `Administradores`. También hay que hacer una combinación con `Cuentas` para consultar el nombre o el email de un usuario.

### Tercera forma normal

Todas las relaciones están en 3FN.

- **1FN:** todos los atributos son atómicos y no hay grupos repetidos.
- **2FN:** todas las claves primarias tienen un solo atributo. En `Descargas`, `Reseñas` y `Denuncias` hay además una clave alternativa compuesta formada por el usuario y el apunte (`usuarioId` y `apunteId`, o `descargadorId` y `apunteId` en `Descargas`). En ellas, los atributos que no forman parte de ninguna clave (`fecha`, `puntuación`, `comentario`, `motivo`, `estado` y `moderadorId`) dependen de la pareja completa y no de uno solo de sus atributos, por lo que no hay dependencias parciales.
- **3FN:** ningún atributo que no forme parte de una clave candidata depende de otro atributo que tampoco forme parte de ella, así que no hay dependencias transitivas. Por ejemplo, el curso de un apunte no se guarda en `Apuntes`, porque `apunteId` → `asignaturaId` → `cursoId` sería una dependencia transitiva. El curso se obtiene a través de `Asignaturas`.

## 8. Matriz de trazabilidad MC/SQL:

|                                           | Cuenta | Usuario | Moderador | Administrador | Apunte | Descarga | Reseña | Denuncia | Asignatura | Curso |
|:------------------------------------------|:-------|:--------|:----------|:--------------|:-------|:---------|:-------|:---------|:-----------|:------|
| Cuentas                                   |   X    |         |           |               |        |          |        |          |            |       |
| Usuarios                                  |        |    X    |           |               |        |          |        |          |            |       |
| Moderadores                               |        |         |     X     |               |        |          |        |          |            |       |
| Administradores                           |        |         |           |       X       |        |          |        |          |            |       |
| Apuntes                                   |        |         |           |               |   X    |          |        |          |            |       |
| Descargas                                 |        |         |           |               |        |    X     |        |          |            |       |
| Reseñas                                   |        |         |           |               |        |          |   X    |          |            |       |
| Denuncias                                 |        |         |           |               |        |          |        |    X     |            |       |
| Asignaturas                               |        |         |           |               |        |          |        |          |     X      |       |
| Cursos                                    |        |         |           |               |        |          |        |          |            |   X   |
| f_num_denuncias_aceptadas (FUNC)          |        |    X    |           |               |   X    |          |        |    X     |            |       |
| f_usuario_ha_descargado (FUNC)            |        |    X    |           |               |   X    |    X     |        |          |            |       |
| f_apunte_oculto (FUNC)                    |        |         |           |               |   X    |          |        |    X     |            |       |
| f_valoracion_media (FUNC)                 |        |         |           |               |   X    |          |   X    |          |            |       |
| f_num_descargas (FUNC)                    |        |         |           |               |   X    |    X     |        |          |            |       |
| p_eliminar_apunte (PROC)                  |        |    X    |     X     |               |   X    |          |        |          |            |       |
| p_revisar_denuncia (PROC)                 |        |         |     X     |               |        |          |        |    X     |            |       |
| reseña_legítima (TRIG)                    |        |    X    |           |               |   X    |    X     |   X    |          |            |       |
| denuncia_no_propia (TRIG)                 |        |    X    |           |               |   X    |          |        |    X     |            |       |
| usuario_con_denuncias (TRIG)              |        |    X    |           |               |   X    |          |        |    X     |            |       |
| borrado_apunte_con_denuncias (TRIG)       |        |         |           |               |   X    |          |        |    X     |            |       |
| cuenta_usuario (TRIG)                     |   X    |    X    |           |       X       |        |          |        |          |            |       |
| cuenta_administrador (TRIG)               |   X    |    X    |           |       X       |        |          |        |          |            |       |
| descarga_apunte_oculto (TRIG)             |        |         |           |               |   X    |    X     |        |    X     |            |       |
| CursoVálido (CONST)                       |        |         |           |               |        |          |        |          |            |   X   |
| CréditosPositivos (CONST)                 |        |         |           |               |        |          |        |          |     X      |       |
| FormatoAñoAcadémico (CONST)               |        |         |           |               |   X    |          |        |          |            |       |
| TipoVálidoApunte (CONST)                  |        |         |           |               |   X    |          |        |          |            |       |
| RI03_PuntuaciónEntre1y5 (CONST)           |        |         |           |               |        |          |   X    |          |            |       |
| EstadoDenunciaVálido (CONST)              |        |         |           |               |        |          |        |    X     |            |       |
| RI04_ModeradorSoloSiRevisada (CONST)      |        |         |     X     |               |        |          |        |    X     |            |       |

## Referencias

[Wuolah](https://wuolah.com/us-escuela-tecnica-superior-ingenieria-informatica/grado-ingenieria-informatica-ingenieria-software)
