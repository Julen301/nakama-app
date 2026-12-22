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
| agenda.dart | Los pasos de un día |
| emocion.dart | Un registro de ánimo |
| registro_uso.dart | Una frase dicha |
| nota.dart | Un mensaje entre cuidadores |

## Qué necesita

Nada. Los campos exactos están en docs/ARQUITECTURA.md.

## Cómo hacerlo

### Tarea 3 de Julen: Constantes y modelos: usuario, perfil, pictograma, tablero, agenda, emoción, registro y nota

Días 2. Rama: feature/julen/setup.

1. Escribe las constantes con los nombres de las colecciones de Firestore.
2. Crea un archivo por modelo con sus campos, el método fromMap para leer y toMap para guardar.
3. Añade copyWith en los que se editan, como tablero y paso de agenda.
4. Avisa por el grupo cuando esté en develop, porque todos lo esperan.

Terminada cuando: Los modelos se convierten desde y hacia Firestore.

## Cómo se prueba

Las pruebas automáticas de modelos.
