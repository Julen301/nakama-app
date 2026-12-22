# Mis tareas, Evi

Evi, aquí está todo lo que tienes que hacer, en orden y explicado paso a paso. Tu parte de Nakama es esta: inicio, menú del perfil, agenda, cómo me siento, panel y el juego Parejas.

## Antes de empezar

1. Prepara el ordenador con la Guía de instalación, en 04 Desarrollo.
2. Lee las Normas de trabajo en GitHub y ten a mano los Comandos de Git.
3. Lee la Guía de usuario, para saber cómo tiene que funcionar la app terminada.
4. Mira en Arquitectura cómo se organizan las carpetas y los datos.

El repositorio Julen301/nakama-app empieza vacío y cada uno programa su parte. En el repositorio Julen301/veu, de cuando la app se llamaba VEU, la rama version-completa tiene una versión de referencia para resolver dudas. No la copies sin más: tendrás que explicar tu código al jurado.

Tus pull requests los revisa Manel y tú revisas los de Aleix.

## Tus archivos

- lib/features/perfiles
- lib/features/agenda
- lib/features/emociones
- lib/features/panel
- lib/features/juegos/parejas
- lib/repositories/agenda_repository.dart y lib/repositories/emocion_repository.dart

Si necesitas cambiar algo fuera de esta lista, avisa antes a su dueño.

## Resumen de tus tareas

| Número | Tarea | Días |
| --- | --- | --- |
| 1 | Repositorios de agenda y de emociones | 1-6 |
| 2 | Pantalla de inicio | 4-6 |
| 3 | Menú del perfil con un botón de color por función e invitar con código | 4-6 |
| 4 | Requisitos de la app y diagrama de casos de uso | 1-6 |
| 5 | Agenda: añadir pasos con dibujo y hora, cambiar la hora y quitar | 7-12 |
| 6 | Agenda: destacar lo que toca, marcar como hecho y cambiar de día | 7-12 |
| 7 | Cómo me siento: seis emociones, nota opcional e historial de la semana | 7-12 |
| 8 | Revisar los pull requests de Aleix | 7-12 |
| 9 | Panel: frases por día, palabras más usadas y estado de ánimo | 13-18 |
| 10 | Juego Parejas, con tres niveles | 13-18 |
| 11 | Diez casos de prueba de sus pantallas, TalkBack y corregir los errores | 13-18 |
| 12 | Enseñar Nakama a un logopeda o profesor | 13-18 |
| 13 | Memoria: requisitos y capítulo de agenda, emociones y panel | 19-24 |
| 14 | Manual de usuario: inicio, agenda, emociones y panel | 19-24 |
| 15 | Preguntas difíciles del jurado con sus respuestas | 19-24 |
| 16 | Ensayar su parte de la demo | 23-24 |

## Bloque 1, días 1 a 6, la base

### Tarea 1. Repositorios de agenda y de emociones

Rama: feature/evi/modelos-agenda. Van en lib/repositories. El identificador de cada agenda es la fecha, por ejemplo 2026-02-10.

1. AgendaRepository tiene tres funciones: leer el día, guardar el día y marcar un paso.
2. EmocionRepository guarda una emoción y lee las de los últimos siete días.
3. Pruébalos mirando en la consola de Firebase que los datos aparecen.

Terminada cuando: Se guarda y se lee una agenda y una emoción en Firestore.

### Tarea 2. Pantalla de inicio

Rama: feature/evi/inicio-perfil. Va en lib/features/perfiles. Usa el repositorio de perfiles de Julen, listo el día 4.

1. Lee los perfiles del usuario y enséñalos en tarjetas de colores.
2. Añade los botones Crear perfil y Unirme con código.
3. Cuida tres casos: no hay perfiles, el código no existe y el código ha caducado.

Terminada cuando: Se ven los perfiles, se crea uno y se entra en otro con un código.

### Tarea 3. Menú del perfil con un botón de color por función e invitar con código

Rama: feature/evi/inicio-perfil. Va en lib/features/perfiles. Los colores salen del tema de Manel.

1. Haz una cuadrícula con un botón de color por función.
2. Arriba, pon los iconos de ayuda, invitar y cambiar el nombre.
3. Al invitar, enseña el código en grande con un botón para copiarlo.

Terminada cuando: Desde el menú se llega a todas las pantallas.

### Tarea 4. Requisitos de la app y diagrama de casos de uso

Rama: docs/evi/requisitos. El diagrama se hace con draw.io.

1. Separa lo que hace la app (funcionales) de cómo tiene que ser (no funcionales).
2. Dibuja tres actores: la persona, la familia y el profesional.
3. Une cada actor con lo que puede hacer.

Terminada cuando: Documento en 07 Documentación.

## Bloque 2, días 7 a 12, la comunicación

### Tarea 5. Agenda: añadir pasos con dibujo y hora, cambiar la hora y quitar

Rama: feature/evi/agenda. Va en lib/features/agenda.

1. Al añadir un paso se elige el dibujo con el buscador de Manel y después la hora.
2. Los pasos se guardan ordenados por hora.
3. Tocar la hora la cambia y deslizar hacia la izquierda quita el paso.

Terminada cuando: Se prepara la rutina de un día entero.

### Tarea 6. Agenda: destacar lo que toca, marcar como hecho y cambiar de día

Rama: feature/evi/agenda. Va en lib/features/agenda.

1. El primer paso sin hacer se ve más grande y con el texto Ahora toca.
2. Al tocarlo se marca como hecho y Nakama lo dice.
3. Las flechas de arriba cambian de día.

Terminada cuando: Marcar un paso se ve en el otro móvil.

### Tarea 7. Cómo me siento: seis emociones, nota opcional e historial de la semana

Rama: feature/evi/emociones. Va en lib/features/emociones.

1. Pon seis caras grandes: contento, tranquilo, cansado, triste, asustado y enfadado.
2. Al tocar una, Nakama la dice y pregunta si se quiere añadir una nota.
3. Debajo, lista lo guardado en la última semana.

Terminada cuando: Cada emoción queda guardada con su fecha.

### Tarea 8. Revisar los pull requests de Aleix

Descarga su rama y pruébala, no mires solo el código.

1. Descarga su rama y sigue los casos de prueba de esa pantalla.
2. Escribe un comentario claro si algo falla, con los pasos para que ocurra.

Terminada cuando: Probados y contestados en menos de 48 horas.

## Bloque 3, días 13 a 18, juegos, panel y pruebas

### Tarea 9. Panel: frases por día, palabras más usadas y estado de ánimo

Rama: feature/evi/panel. Va en lib/features/panel. Las gráficas se hacen con fl_chart.

1. Haz una gráfica de barras con las frases de cada día.
2. Lista las ocho palabras más usadas.
3. Haz una línea con la media del ánimo, del 1 al 5, y el recuento de cada emoción.
4. En pantallas anchas se ponen dos tarjetas por fila.

Terminada cuando: Las gráficas se ven bien en móvil y ordenador.

### Tarea 10. Juego Parejas, con tres niveles

Rama: feature/evi/juego-parejas. Va en lib/features/juegos. Al fallar no se quita nada.

1. Usa los pictogramas de los tableros del perfil.
2. Pon tres niveles: tres, cuatro y seis parejas.
3. Al girar una carta se dice su palabra. Si no son iguales, se tapan solas.

Terminada cuando: Se juega entero con los pictogramas del perfil.

### Tarea 11. Diez casos de prueba de sus pantallas, TalkBack y corregir los errores

Rama: test/evi/pruebas. Se prueban en Android y en web.

1. Haz los casos E01 a E10 del documento Casos de prueba, en Android y en web.
2. Activa TalkBack y comprueba que todos los botones dicen su nombre.
3. Corrige cada error en una rama fix.

Terminada cuando: Resultados y capturas en 05 Pruebas.

### Tarea 12. Enseñar Nakama a un logopeda o profesor

Pide permiso antes de copiar sus palabras.

1. Prepara un perfil de ejemplo antes de ir.
2. Déjale usar la app sin explicarle nada al principio y apunta dónde se atasca.
3. Pregunta qué cambiaría y si la usaría.

Terminada cuando: Opinión escrita en 06 Negocio y Emprèn.

## Bloque 4, días 19 a 24, documentación y presentación

### Tarea 13. Memoria: requisitos y capítulo de agenda, emociones y panel

Rama: docs/evi/memoria. Explica también por qué lo has hecho así.

1. Parte del documento de requisitos y de tus pantallas.
2. Explica qué problema resuelve cada una y pon capturas.

Terminada cuando: Capítulos en 07 Documentación.

### Tarea 14. Manual de usuario: inicio, agenda, emociones y panel

Una captura en cada paso.

1. El texto base ya está en la Guía de usuario.
2. Tu trabajo es revisarlo con la app delante, corregirlo y poner las capturas.

Terminada cuando: Capítulos con capturas en 07 Documentación.

### Tarea 15. Preguntas difíciles del jurado con sus respuestas

Incluye privacidad, licencia de ARASAAC y financiación.

1. Escribe al menos diez preguntas y ponte en el papel del jurado.
2. Cada respuesta, en tres frases como máximo.
3. Ensayadlas entre los cuatro.

Terminada cuando: Documento en 08 Presentación.

### Tarea 16. Ensayar su parte de la demo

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
