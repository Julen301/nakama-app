# Repositorios

Responsable: Julen. Revisa: una persona distinta en cada bloque: Evi, Manel y Aleix.

El único sitio del código que lee y escribe en Firestore. Las pantallas siempre pasan por aquí.

Esta carpeta está vacía a propósito. Lo que sigue es lo que hay que crear.

## Archivos

| Archivo | Qué hace |
| --- | --- |
| auth_repository.dart | Registro, entrada y salida |
| perfil_repository.dart | Perfiles e invitaciones con código |
| tablero_repository.dart | Tableros |
| foto_repository.dart | Fotos comprimidas, de 200 kilobytes como mucho |
| registro_repository.dart | Frases dichas |
| nota_repository.dart | Notas |
| agenda_repository.dart | De Evi |
| emocion_repository.dart | De Evi |

## Qué necesita

Los modelos y firebase_providers.dart.

## Cómo hacerlo

### Tarea 5 de Julen: Repositorios de cuentas, perfiles con invitaciones, tableros, fotos, registros y notas

Días 3-4. Rama: feature/julen/datos.

1. Empieza por las cuentas: registrarse, entrar, salir y leer los datos del usuario.
2. Sigue con los perfiles: crear, listar los propios, invitar con código y unirse.
3. Haz tableros, fotos, registros y notas con lectura en tiempo real.
4. Las fotos se guardan comprimidas en Firestore, con un máximo de 200 KB.

Terminada cuando: Dos cuentas comparten un perfil y una tercera sin código no lo ve.

### Tarea 1 de Evi: Repositorios de agenda y de emociones

Días 1-6. Rama: feature/evi/modelos-agenda.

1. AgendaRepository tiene tres funciones: leer el día, guardar el día y marcar un paso.
2. EmocionRepository guarda una emoción y lee las de los últimos siete días.
3. Pruébalos mirando en la consola de Firebase que los datos aparecen.

Terminada cuando: Se guarda y se lee una agenda y una emoción en Firestore.

## Cómo se prueba

Casos del documento Casos de prueba: G04 a G09.
