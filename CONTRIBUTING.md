# Normas de trabajo en GitHub

Somos cuatro personas trabajando sobre el mismo código durante 24 días. Estas normas sirven para que nadie pise el trabajo de otro, para que lo que entra en la aplicación esté revisado y para que siempre haya una versión que funcione.

El repositorio es Julen301/nakama-app en GitHub. Los comandos concretos están en el documento Comandos de Git del equipo.

## Las ramas

Una rama es una copia del proyecto en la que puedes trabajar sin afectar a los demás. Usamos cuatro tipos.

| Rama | Para qué sirve |
| --- | --- |
| main | La versión estable. Solo se toca al cerrar un hito, el día 18 y el día 24 |
| develop | La rama donde se junta el trabajo terminado de todos |
| feature/persona/tarea | Una rama para cada tarea nueva, por ejemplo feature/evi/agenda-y-emociones |
| fix/persona/error | Una rama para corregir un error concreto |
| docs/persona/tema | Una rama para documentación, por ejemplo docs/aleix/negocio-y-pruebas |

Nadie sube cambios directamente a main ni a develop. Todo entra mediante un pull request, que es una petición para juntar tu rama con develop y que alguien la revise antes.

Cada rama corresponde a una tarea del plan y dura como mucho un bloque de seis días. Antes de pedir que se junte, trae a tu rama lo último de develop y resuelve tú los conflictos si los hay. Cuando la rama se ha juntado, se borra.

## Quién toca cada parte del código

Cada carpeta del código tiene un responsable. Si necesitas cambiar algo fuera de tu zona, avisa antes a su responsable por el grupo y pídele que lo revise.

| Carpeta | Responsable |
| --- | --- |
| lib/main.dart y lib/app, salvo lib/app/theme | Julen |
| lib/models, salvo nota.dart, agenda.dart y emocion.dart | Julen |
| lib/core/services/firebase_providers.dart y lib/core/utils/prediccion.dart | Julen |
| lib/repositories/auth_repository.dart, lib/repositories/perfil_repository.dart y lib/repositories/registro_repository.dart | Julen |
| firestore.rules y pubspec.yaml | Julen |
| lib/features/perfiles | Evi |
| lib/features/agenda | Evi |
| lib/features/emociones | Evi |
| lib/features/panel | Evi |
| lib/features/juegos/menu y lib/features/juegos/parejas | Evi |
| lib/repositories/agenda_repository.dart y lib/repositories/emocion_repository.dart | Evi |
| lib/models/agenda.dart y lib/models/emocion.dart | Evi |
| lib/widgets/estados.dart y lib/core/utils/fechas.dart | Evi |
| lib/app/theme | Manel |
| lib/widgets, salvo estados.dart, y assets | Manel |
| lib/features/auth | Manel |
| lib/features/comunicador | Manel |
| lib/features/tableros | Manel |
| lib/features/juegos/encuentra | Manel |
| lib/core/services/arasaac_service.dart | Manel |
| lib/repositories/tablero_repository.dart y lib/repositories/foto_repository.dart | Manel |
| lib/features/ajustes | Aleix |
| lib/features/notas | Aleix |
| lib/features/voz | Aleix |
| lib/features/ayuda | Aleix |
| lib/features/juegos/frase | Aleix |
| lib/core/services/datos_ejemplo.dart y lib/core/utils/frases.dart | Aleix |
| lib/models/nota.dart y lib/repositories/nota_repository.dart | Aleix |
| lib/core/services/tts_service.dart y lib/core/services/voz_service.dart | Aleix |
| test | Aleix |

Hay tres archivos que usa todo el mundo y que solo cambia Julen, que son pubspec.yaml, app_router.dart y app_constants.dart. Si necesitas una librería nueva, una pantalla nueva en el menú o una constante, pídeselo a él.

## Los mensajes de commit

Un commit es un guardado de tus cambios con un mensaje que explica qué has hecho. Todos seguimos el mismo formato, que es el tipo, el ámbito entre paréntesis y una frase corta en presente.

Los tipos son feat para una funcionalidad nueva, fix para corregir un error, ui para cambios de diseño, test para pruebas, docs para documentación y chore para configuración.

Algunos ejemplos.

```
feat(auth): registro con elección de rol
ui(comunicador): barra de frase con botones de 64 px
fix(agenda): el paso actual no se actualizaba al cambiar de hora
test(tableros): prueba de crear y borrar tablero
docs(manual): sección de primeros pasos para familias
```

Es mejor hacer commits pequeños y a menudo. Como mínimo, sube tus cambios a GitHub una vez cada día que trabajes, aunque la tarea no esté terminada.

## Los pull requests

Cuando terminas una tarea, abres un pull request de tu rama hacia develop y rellenas la plantilla que aparece. Después lo asignas a tu revisor.

El revisor descarga tu rama, la prueba en su móvil o en el emulador y no se limita a leer el código. Tiene como mucho 48 horas para revisarlo. Con su aprobación y sin conflictos, quien abrió el pull request lo junta con develop.

| Quien escribe el código | Quien lo revisa |
| --- | --- |
| Julen | Evi en el bloque 1, Manel en el 2 y Aleix en el 3 |
| Evi | Manel |
| Manel | Aleix |
| Aleix | Evi |

## Tareas y errores

Cada tarea del plan puede tener su issue en GitHub, con una etiqueta con el nombre de la persona y otra con el bloque. El estado del día a día se lleva en la hoja Seguimiento de tareas Nakama del Drive.

Cuando alguien encuentra un error, abre un issue con la plantilla de error y explica los pasos para que ocurra, qué esperaba que pasara, qué pasa en realidad y una captura.

## Reuniones

Los lunes hacemos una reunión de quince minutos para ver qué hizo cada uno, qué va a hacer esa semana y si algo le bloquea.

Los jueves, otra de quince minutos para revisar los pull requests pendientes y las tareas que dependen de otros.

Los domingos, cada uno actualiza su pestaña en la hoja de seguimiento.

## Copias de seguridad y versiones

GitHub es nuestra copia principal. Nada se queda solo en un ordenador más de un día.

Al cerrar cada hito se marca una versión en main, la v0.9 el día 18 y la v1.0 el día 24.

Los datos de Firestore no tienen copia, porque las copias automáticas son de pago. Por eso la demo usa un perfil de ejemplo que se puede volver a crear con un botón.

## Un ejemplo completo

Aleix va a hacer la pantalla de notas.

1. Trae lo último de develop y se pone en feature/aleix/ajustes-notas.
2. Programa la lista, comprueba que funciona y hace un commit con el mensaje feat(notas): lista de notas en tiempo real.
3. Repite con el formulario y con el borrado. Sube los cambios al acabar el día.
4. Ejecuta flutter analyze, trae otra vez develop y abre el pull request.
5. Evi lo descarga, lo prueba y pide un cambio: falta confirmar antes de borrar.
6. Aleix lo corrige en la misma rama. Evi aprueba.
7. Julen lo prueba y se junta con develop. La rama se borra.
8. Aleix marca la tarea como Hecho en la hoja de seguimiento.
