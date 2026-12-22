# Arquitectura y modelo de datos

Este documento explica cómo está organizado el código de Nakama y cómo se guardan los datos en Firebase. Sirve para entender el proyecto antes de tocarlo y también como base para los capítulos de arquitectura, base de datos y seguridad de la memoria técnica.

## Cómo está organizado el código

![Las capas del código. Cada una solo habla con la de abajo.](img/capas.png)

El código se divide en capas. Cada capa tiene una única responsabilidad y solo habla con la capa que tiene justo debajo.

| Capa | Carpeta | Qué hace |
| --- | --- | --- |
| Pantallas | lib/features, en la subcarpeta presentation de cada funcionalidad | Dibujan la interfaz y responden a lo que toca el usuario |
| Estado | Providers de Riverpod | Guardan el estado de la aplicación y avisan a las pantallas cuando cambia |
| Repositorios | lib/repositories | Son el único sitio del código que lee y escribe en Firestore |
| Servicios | lib/core/services | Hablan con lo que está fuera de la aplicación, como la API de ARASAAC, la voz y el reconocimiento de voz |
| Modelos | lib/models | Las clases de datos, como Perfil, Tablero o Agenda, con métodos para convertirlas desde y hacia Firestore |

La regla más importante es que una pantalla nunca llama a Firestore directamente. Siempre pasa por un repositorio. Así, si un día cambia la forma de guardar los datos, solo hay que tocar el repositorio y las pantallas siguen igual.

Para navegar entre pantallas usamos go_router, y para el estado usamos Riverpod. Las dos son las librerías más usadas hoy en Flutter para estas tareas.

## Un ejemplo de principio a fin

Esto es lo que pasa cuando la persona pulsa Hablar.

1. La pantalla de Comunicar junta los textos de los dibujos.
2. El servicio de voz los lee en voz alta.
3. El repositorio de registros guarda la frase en Firestore. Si no hay conexión, se queda en el móvil y se envía después.
4. Firestore avisa a los dispositivos conectados.
5. El panel del profesional se actualiza solo.
6. La próxima vez, las sugerencias tienen en cuenta esa frase.

## Cómo se guardan los datos

![Las colecciones de Firestore. Todo lo de una persona cuelga de su perfil.](img/datos.png)

Usamos Cloud Firestore, una base de datos en la nube que guarda la información en colecciones de documentos. Esta es la estructura.

| Colección | Qué guarda | Campos principales |
| --- | --- | --- |
| usuarios | Una ficha por cada cuenta, ya sea de familia, profesional o administrador | nombre, email, rol, perfiles vinculados y fecha de creación |
| perfiles | La persona que se comunica con Nakama | nombre, foto, lista de cuidadores, quién lo creó y ajustes de accesibilidad |
| invitaciones | Los códigos para unirse a un perfil | perfil al que pertenece, quién lo creó y fecha de caducidad |
| perfiles, subcolección tableros | Los tableros de pictogramas de cada perfil | nombre, contexto, horario, orden y lista de pictogramas |
| perfiles, subcolección agenda | La agenda de cada día | fecha y lista de pasos con su pictograma, su hora y si ya se ha hecho |
| perfiles, subcolección emociones | Cada registro del termómetro emocional | emoción, nota, fecha y quién lo apuntó |
| perfiles, subcolección registros | Cada frase que dice la persona | palabras, pictogramas usados, tablero y fecha |
| perfiles, subcolección notas | Los mensajes entre cuidadores | autor, texto y fecha |
| perfiles, subcolección fotos | Las fotos propias de la familia | la imagen comprimida y la fecha |

## Decisiones que hemos tomado y por qué

La agenda usa la fecha como identificador del documento, por ejemplo 2026-02-10. Así, para leer la agenda de hoy basta con pedir ese documento directamente, sin buscar entre todos.

Las invitaciones van en su propia colección. Una persona que todavía no es cuidadora no puede leer el perfil, pero sí puede leer una invitación si conoce el código exacto. Las reglas de seguridad le dejan pedir un código concreto pero no ver la lista de todos.

Las fotos propias se guardan comprimidas dentro de Firestore. El servicio pensado para archivos, Firebase Storage, exige un plan de pago desde 2024 y nosotros trabajamos con todo gratis. Al elegir la foto se reduce a 400 píxeles de ancho con calidad del 70, lo que deja unos 30 a 60 kilobytes, y se rechaza cualquier foto que pase de 200 kilobytes. Por el mismo motivo hemos descartado que la familia grabe su propia voz.

El rol de administrador no se guarda en la base de datos. Se asigna desde fuera con una herramienta de Firebase, para que nadie pueda hacerse administrador desde la propia aplicación.

## Las piezas que piensan

### Sugerencias

Nakama cuenta, en las últimas 200 frases del perfil, qué palabra viene después de cada otra. Si coinciden las dos últimas palabras, la pista vale el triple. Si la frase se dijo a una hora parecida, vale el doble. Se calcula en el dispositivo y no se envía a ningún servicio de inteligencia artificial.

Se limita a 200 frases para no gastar las lecturas gratuitas.

### Voz a pictogramas

El dispositivo convierte la voz en texto. Nakama quita los signos y las palabras sin dibujo, como el, la o de, y busca un pictograma para cada palabra que queda.

### Juegos

Las reglas están separadas de las pantallas, para poder probarlas solas. Usan los pictogramas de los tableros del perfil, sin repetir.

### Ayudante

Tiene una lista de temas con palabras clave. Quita las tildes de la pregunta, compara y elige el tema con más coincidencias. Antes de buscar, comprueba si es una urgencia o una pregunta de salud. Si no encuentra nada, lo dice.

## Seguridad

Las reglas de seguridad están en el archivo firestore.rules del repositorio y ya están publicadas en el proyecto VEU-DAM de Firebase. Firebase las comprueba en sus servidores, así que se cumplen aunque alguien modifique la aplicación.

Cada usuario solo puede leer y modificar su propia ficha, y no puede cambiarse el rol.

Un perfil y todo lo que contiene solo lo pueden ver y modificar las personas de su lista de cuidadores.

Para unirse a un perfil hace falta un código de invitación válido y que no haya caducado. La regla solo deja que cada uno se añada a sí mismo, sin tocar nada más del perfil.

Las fotos solo las pueden subir los cuidadores del perfil y no pueden pasar de 200 kilobytes.
