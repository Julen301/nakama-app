# Repositorios

Responsable: Julen. Revisa: una persona distinta en cada bloque: Evi, Manel y Aleix.

El único sitio del código que lee y escribe en Firestore. Las pantallas siempre pasan por aquí.

Esta carpeta está vacía a propósito. Lo que sigue es lo que hay que crear.

## Archivos

| Archivo | Qué hace |
| --- | --- |
| auth_repository.dart | Registro, entrada y salida |
| perfil_repository.dart | Perfiles e invitaciones con código |
| tablero_repository.dart | De Manel. Tableros |
| foto_repository.dart | De Manel. Fotos comprimidas, de 200 kilobytes como mucho |
| registro_repository.dart | Frases dichas |
| nota_repository.dart | De Aleix. Notas |
| agenda_repository.dart | De Evi |
| emocion_repository.dart | De Evi |

## Qué necesita

Los modelos y firebase_providers.dart.

## Cómo hacerlo

### Tarea 5 de Julen: Repositorios de cuentas, perfiles con invitaciones y registros

Días 3-4. Rama: feature/julen/datos.

1. Empieza por las cuentas: registrarse, entrar, salir y leer los datos del usuario.
2. Sigue con los perfiles: crear, listar los propios, invitar con código y unirse.
3. Termina con los registros, que guardan cada frase dicha y leen las últimas.

Terminada cuando: Dos cuentas comparten un perfil y una tercera sin código no lo ve.

### Tarea 6 de Manel: Repositorios de tableros y de fotos

Días 4-5. Rama: feature/manel/datos-tableros.

1. TableroRepository lee los tableros en tiempo real y permite crear, guardar, ordenar y borrar.
2. FotoRepository guarda la foto comprimida en Firestore, con un máximo de 200 KB, y la vuelve a leer.
3. Pruébalos mirando en la consola de Firebase que los datos aparecen.

Terminada cuando: Un tablero y una foto se guardan y se leen en Firestore.

### Tarea 5 de Aleix: Modelo y repositorio de notas

Días 3-4. Rama: feature/aleix/datos-notas.

1. Crea la clase Nota con sus campos, el método fromMap para leer y toMap para guardar.
2. NotaRepository lee las notas en tiempo real, añade una y borra las propias.
3. Pruébalo mirando en la consola de Firebase que la nota aparece.

Terminada cuando: Una nota se guarda y se lee en Firestore.

### Tarea 1 de Evi: Modelos y repositorios de agenda y de emociones

Días 1-6. Rama: feature/evi/modelos-agenda.

1. Crea las clases de la agenda, con sus pasos, y de la emoción, con los métodos fromMap para leer y toMap para guardar.
2. AgendaRepository tiene tres funciones: leer el día, guardar el día y marcar un paso.
3. EmocionRepository guarda una emoción y lee las de los últimos siete días.
4. Pruébalos mirando en la consola de Firebase que los datos aparecen.

Terminada cuando: Se guarda y se lee una agenda y una emoción en Firestore.

## Cómo se prueba

Casos del documento Casos de prueba: G04 a G09.
