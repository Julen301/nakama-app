# Mis tareas, Aleix

Aleix, aquí está todo lo que tienes que hacer, en orden y explicado paso a paso. Tu parte de Nakama es esta: ajustes, notas con sus datos, servicios de voz, datos de ejemplo, hablar en pictogramas, ayudante y el juego Haz la frase.

## Antes de empezar

1. Prepara el ordenador con la Guía de instalación, en 04 Desarrollo.
2. Lee las Normas de trabajo en GitHub y ten a mano los Comandos de Git.
3. Lee la Guía de usuario, para saber cómo tiene que funcionar la app terminada.
4. Mira en Arquitectura cómo se organizan las carpetas y los datos.

El repositorio Julen301/nakama-app empieza vacío y cada uno programa su parte. Para resolver dudas tienes el código de consulta de tu parte en el Drive, en tu carpeta de 11 Equipo. No lo copies sin más: tendrás que explicar tu código al jurado.

Tus pull requests los revisa Evi y tú revisas los de Manel.

## Tus archivos

- lib/features/ajustes
- lib/features/notas
- lib/features/voz
- lib/features/ayuda
- lib/features/juegos/frase
- lib/core/services/datos_ejemplo.dart y lib/core/utils/frases.dart
- lib/models/nota.dart y lib/repositories/nota_repository.dart
- lib/core/services/tts_service.dart y lib/core/services/voz_service.dart
- test

Si necesitas cambiar algo fuera de esta lista, avisa antes a su dueño.

## Resumen de tus tareas

| Número | Tarea | Días |
| --- | --- | --- |
| 1 | Ajustes: tamaño, velocidad de la voz y alto contraste | 4-6 |
| 2 | Notas entre cuidadores, con borrado de las propias | 4-6 |
| 3 | Tableros y agenda de ejemplo con un botón | 5-6 |
| 4 | Estudio de mercado de cinco apps de CAA y modelo Canvas | 1-6 |
| 5 | Modelo y repositorio de notas | 3-4 |
| 6 | Servicios de voz: leer y escuchar | 3-4 |
| 7 | Hablar en pictogramas | 7-12 |
| 8 | Ayudante: los temas y el buscador de respuestas | 7-12 |
| 9 | Ayudante: pantalla de chat y visita guiada | 7-12 |
| 10 | Revisar los pull requests de Manel | 7-12 |
| 11 | Quince pruebas automáticas de la lógica | 13-18 |
| 12 | Juego Haz la frase | 13-18 |
| 13 | Diez casos de prueba de sus pantallas, TalkBack y corregir los errores | 13-18 |
| 14 | Enseñar Nakama a una asociación o centro | 13-18 |
| 15 | Memoria: ODS, mercado, pruebas, licencias y capítulo de voz y ayudante | 19-24 |
| 16 | Manual de usuario: voz, notas, ajustes, ayudante y preguntas frecuentes | 19-24 |
| 17 | Diapositivas de la presentación con las partes de todos | 19-24 |
| 18 | Ensayar su parte de la demo | 23-24 |

## Bloque 1, días 1 a 6, la base

### Tarea 1. Ajustes: tamaño, velocidad de la voz y alto contraste

Rama: feature/aleix/ajustes-notas. Va en lib/features/ajustes.

1. Pon tres tamaños, una barra de velocidad y un interruptor de alto contraste.
2. Añade un botón para probar la voz.
3. Se guardan en el perfil, no en el móvil, y por eso valen en todos los dispositivos.

Terminada cuando: El cambio se guarda y se ve en el otro móvil.

### Tarea 2. Notas entre cuidadores, con borrado de las propias

Rama: feature/aleix/ajustes-notas. Va en lib/features/notas. Usa tu modelo y tu repositorio de notas, así que haz antes la tarea 5.

1. Haz una lista con aspecto de chat, con las tuyas a la derecha.
2. Cada nota lleva el nombre, el día y la hora.
3. Al mantener pulsada una nota tuya, se puede borrar con confirmación.

Terminada cuando: Una nota escrita en un móvil aparece en el otro.

### Tarea 3. Tableros y agenda de ejemplo con un botón

Rama: feature/aleix/ejemplos. Va en lib/core/services. Usa el servicio de ARASAAC y el repositorio de tableros de Manel, y el repositorio de agenda de Evi.

1. Prepara tres tableros: Básico, Comida y Cómo estoy.
2. Añade una agenda de siete pasos para hoy.
3. Si no hay internet, el dibujo se queda con su texto y no falla.

Terminada cuando: Un perfil nuevo queda listo para usar en unos segundos.

### Tarea 4. Estudio de mercado de cinco apps de CAA y modelo Canvas

Rama: docs/aleix/negocio-y-pruebas. Los datos salen de la web o la tienda de cada app.

1. Elige cinco apps y saca los datos de su web o de su tienda.
2. Apunta el enlace y la fecha en que lo miraste.
3. Escribe una conclusión corta y rellena el Canvas.

Terminada cuando: Documento relleno en 06 Negocio y Emprèn.

### Tarea 5. Modelo y repositorio de notas

Rama: feature/aleix/datos-notas. Van en lib/models/nota.dart y lib/repositories/nota_repository.dart. Los campos están en docs/ARQUITECTURA.md.

1. Crea la clase Nota con sus campos, el método fromMap para leer y toMap para guardar.
2. NotaRepository lee las notas en tiempo real, añade una y borra las propias.
3. Pruébalo mirando en la consola de Firebase que la nota aparece.

Terminada cuando: Una nota se guarda y se lee en Firestore.

### Tarea 6. Servicios de voz: leer y escuchar

Rama: feature/aleix/servicios-voz. Van en lib/core/services/tts_service.dart y lib/core/services/voz_service.dart. Usan flutter_tts y speech_to_text. Evi y Manel también los necesitan.

1. TtsService lee un texto en español con la velocidad del perfil. En la web la velocidad normal es 1,0 y en el móvil 0,5.
2. VozService escucha por el micrófono y devuelve el texto.
3. Prueba los dos en el móvil y en Chrome, porque no funcionan igual.

Terminada cuando: El móvil dice una frase y escribe lo que oye.

## Bloque 2, días 7 a 12, la comunicación

### Tarea 7. Hablar en pictogramas

Rama: feature/aleix/voz. Va en lib/features/voz. La limpieza de la frase va en lib/core/utils.

1. El botón grande empieza y para de escuchar.
2. Quita las palabras sin dibujo, como el, la o de.
3. Busca un pictograma para cada palabra que queda.
4. El texto se puede corregir o escribir a mano.

Terminada cuando: Se dice una frase y aparece en dibujos, y se puede corregir a mano.

### Tarea 8. Ayudante: los temas y el buscador de respuestas

Rama: feature/aleix/ayudante. Va en lib/features/ayuda. No contesta preguntas de salud.

1. Escribe unos veinte temas con sus palabras clave y su respuesta.
2. El buscador elige el tema con más coincidencias.
3. Las preguntas de salud se envían al médico o al logopeda, y las urgencias al 112 o al 024.
4. Si no lo sabe, lo dice y ofrece otras preguntas.

Terminada cuando: Responde a las preguntas de la lista y dice que no lo sabe cuando no lo sabe.

### Tarea 9. Ayudante: pantalla de chat y visita guiada

Rama: feature/aleix/ayudante. Va en lib/features/ayuda.

1. Haz un chat con un campo para escribir y un botón para ver todas las preguntas.
2. La visita guiada tiene seis pasos, con el botón Siguiente.
3. Si se abre desde un perfil, la respuesta lleva a la pantalla de la que habla.

Terminada cuando: La visita recorre la app y los botones llevan a cada pantalla.

### Tarea 10. Revisar los pull requests de Manel

Descarga su rama y pruébala, no mires solo el código.

1. Descarga su rama y sigue los casos de prueba de esa pantalla.
2. Escribe un comentario claro si algo falla, con los pasos para que ocurra.

Terminada cuando: Probados y contestados en menos de 48 horas.

## Bloque 3, días 13 a 18, juegos, panel y pruebas

### Tarea 11. Quince pruebas automáticas de la lógica

Rama: test/aleix/automaticas. Van en test. Prueba sugerencias, juegos, ayudante, fechas y modelos.

1. Prueba lo que no necesita pantalla ni internet.
2. Cada prueba comprueba una sola cosa y su nombre dice cuál.
3. Ejecuta flutter test antes de cada pull request.

Terminada cuando: flutter test pasa entero.

### Tarea 12. Juego Haz la frase

Rama: feature/aleix/juego-frase. Va en lib/features/juegos. Al fallar no se quita nada.

1. Usa frases que la persona ya ha dicho. Si no hay, unas sencillas como quiero agua.
2. Nakama dice la frase y se tocan los dibujos en orden.
3. Si se equivoca, dice cuál toca ahora.

Terminada cuando: Se juega entero con las frases de la persona.

### Tarea 13. Diez casos de prueba de sus pantallas, TalkBack y corregir los errores

Rama: test/aleix/pruebas. Se prueban en Android y en web.

1. Haz los casos A01 a A10 del documento Casos de prueba, en Android y en web.
2. Activa TalkBack y comprueba que todos los botones dicen su nombre.
3. Corrige cada error en una rama fix.

Terminada cuando: Resultados y capturas en 05 Pruebas.

### Tarea 14. Enseñar Nakama a una asociación o centro

Pide permiso antes de copiar sus palabras.

1. Escribe a la asociación con tiempo, en el bloque 2.
2. Prepara un perfil de ejemplo antes de ir.
3. Apunta dónde se atascan, qué cambiarían y si la usarían.

Terminada cuando: Opinión escrita en 06 Negocio y Emprèn.

## Bloque 4, días 19 a 24, documentación y presentación

### Tarea 15. Memoria: ODS, mercado, pruebas, licencias y capítulo de voz y ayudante

Rama: docs/aleix/memoria. Explica también por qué lo has hecho así.

1. Reutiliza la propuesta, el estudio de mercado y los casos de prueba.
2. Explica por qué el ayudante no usa una inteligencia artificial externa.

Terminada cuando: Capítulos en 07 Documentación.

### Tarea 16. Manual de usuario: voz, notas, ajustes, ayudante y preguntas frecuentes

Una captura en cada paso.

1. El texto base ya está en la Guía de usuario.
2. Tu trabajo es revisarlo con la app delante, corregirlo y poner las capturas.
3. Añade las dudas reales que salgan al enseñar la app.

Terminada cuando: Capítulos con capturas en 07 Documentación.

### Tarea 17. Diapositivas de la presentación con las partes de todos

Problema, solución, demo, ODS, equipo y próximos pasos.

1. Pide a cada uno su parte antes del día 21.
2. Poco texto y capturas grandes.
3. Una diapositiva para los ODS y otra para la arquitectura.

Terminada cuando: Diapositivas en 08 Presentación.

### Tarea 18. Ensayar su parte de la demo

Explica tu código sin leerlo.

1. Prepara dos minutos sobre tu parte.
2. Ten localizados dos archivos tuyos que puedas abrir y explicar.

Terminada cuando: Participa en los dos ensayos.

## Cada vez que termines una tarea

1. Ejecuta flutter analyze y corrige los errores.
2. Prueba tu pantalla en Android y en web.
3. Abre el pull request y avisa a tu revisor.
4. Márcala como Hecho en la hoja de seguimiento y apunta la fecha.

## Si te atascas

Dedica media hora a intentarlo. Después, pregunta en el grupo y di qué has probado y qué mensaje sale. Pedir ayuda el mismo día no retrasa a nadie; esperar a la reunión del lunes, sí.
