# Modelos

Responsable: Julen. Revisa: una persona distinta en cada bloque: Evi, Manel y Aleix.

La forma que tienen los datos. Cada modelo sabe leerse de Firestore y volver a guardarse.

Esta carpeta está vacía a propósito. Lo que sigue es lo que hay que crear.

## Archivos

| Archivo | Qué hace |
| --- | --- |
| usuario.dart | La cuenta: nombre, email y rol |
| perfil.dart | La persona que se comunica, sus cuidadores y sus ajustes |
| pictograma.dart | Un dibujo de ARASAAC o una foto propia |
| tablero.dart | Un grupo de dibujos |
| agenda.dart | De Evi. Los pasos de un día |
| emocion.dart | De Evi. Un registro de ánimo |
| registro_uso.dart | Una frase dicha |
| nota.dart | De Aleix. Un mensaje entre cuidadores |

## Qué necesita

Nada. Los campos exactos están en docs/ARQUITECTURA.md.

## Cómo hacerlo

### Tarea 3 de Julen: Constantes y modelos: usuario, perfil, pictograma, tablero y registro

Días 2. Rama: feature/julen/setup.

1. Escribe las constantes con los nombres de las colecciones de Firestore.
2. Crea un archivo por modelo con sus campos, el método fromMap para leer y toMap para guardar.
3. Añade copyWith en los que se editan, como tablero.
4. Avisa por el grupo cuando esté en develop, porque todos lo esperan.

Terminada cuando: Los modelos se convierten desde y hacia Firestore.

### Tarea 1 de Evi: Modelos y repositorios de agenda y de emociones

Días 1-6. Rama: feature/evi/modelos-agenda.

1. Crea las clases de la agenda, con sus pasos, y de la emoción, con los métodos fromMap para leer y toMap para guardar.
2. AgendaRepository tiene tres funciones: leer el día, guardar el día y marcar un paso.
3. EmocionRepository guarda una emoción y lee las de los últimos siete días.
4. Pruébalos mirando en la consola de Firebase que los datos aparecen.

Terminada cuando: Se guarda y se lee una agenda y una emoción en Firestore.

### Tarea 5 de Aleix: Modelo y repositorio de notas

Días 3-4. Rama: feature/aleix/datos-notas.

1. Crea la clase Nota con sus campos, el método fromMap para leer y toMap para guardar.
2. NotaRepository lee las notas en tiempo real, añade una y borra las propias.
3. Pruébalo mirando en la consola de Firebase que la nota aparece.

Terminada cuando: Una nota se guarda y se lee en Firestore.

## Cómo se prueba

Las pruebas automáticas de modelos.
