# Mis tareas, Manel

Manel, aquí está todo lo que tienes que hacer, en orden y explicado paso a paso. Tu parte de Nakama es esta: tema y componentes, entrada y registro, servicio de ARASAAC, comunicar, tableros con sus datos y el juego Encuentra.

## Antes de empezar

1. Prepara el ordenador con la Guía de instalación, en 04 Desarrollo.
2. Lee las Normas de trabajo en GitHub y ten a mano los Comandos de Git.
3. Lee la Guía de usuario, para saber cómo tiene que funcionar la app terminada.
4. Mira en Arquitectura cómo se organizan las carpetas y los datos.

El repositorio Julen301/nakama-app empieza vacío y cada uno programa su parte. Para resolver dudas tienes el código de consulta de tu parte en el Drive, en tu carpeta de 11 Equipo. No lo copies sin más: tendrás que explicar tu código al jurado.

Tus pull requests los revisa Aleix y tú revisas los de Evi.

## Tus archivos

- lib/app/theme
- lib/widgets, salvo estados.dart, y assets
- lib/features/auth
- lib/features/comunicador
- lib/features/tableros
- lib/features/juegos/encuentra
- lib/core/services/arasaac_service.dart
- lib/repositories/tablero_repository.dart y lib/repositories/foto_repository.dart

Si necesitas cambiar algo fuera de esta lista, avisa antes a su dueño.

## Resumen de tus tareas

| Número | Tarea | Días |
| --- | --- | --- |
| 1 | Tema, colores y fondo de la app | 1-3 |
| 2 | Componentes comunes: tarjeta de pictograma, buscador, botón grande y diálogos | 3-6 |
| 3 | Pantallas de entrada y de registro | 4-6 |
| 4 | Logo, paleta con contraste comprobado y pantallas principales en Figma | 1-6 |
| 5 | Servicio de ARASAAC | 3-4 |
| 6 | Repositorios de tableros y de fotos | 4-5 |
| 7 | Comunicar: tablero, barra de frase, hablar y borrar | 7-12 |
| 8 | Comunicar: barra de sugerencias y botones Sí, No, Ayuda y Para | 7-12 |
| 9 | Tableros: crear, ordenar, borrar y editar, con pictogramas y fotos | 7-12 |
| 10 | Revisar los pull requests de Evi | 7-12 |
| 11 | Logo e icono definitivos y pantalla Acerca de Nakama con los créditos | 13-18 |
| 12 | Juego Encuentra | 13-18 |
| 13 | Diez casos de prueba de sus pantallas, TalkBack y corregir los errores | 13-18 |
| 14 | Enseñar Nakama a una familia | 13-18 |
| 15 | Memoria: capítulo de diseño, comunicador y tableros | 19-24 |
| 16 | Manual de usuario: entrada, comunicar, tableros y juegos | 19-24 |
| 17 | Vídeo de la demo, de unos tres minutos | 19-24 |
| 18 | Ensayar su parte de la demo | 23-24 |

## Bloque 1, días 1 a 6, la base

### Tarea 1. Tema, colores y fondo de la app

Rama: feature/manel/identidad-visual. Va en lib/app/theme y lib/widgets. Todos lo necesitan, por eso va el primero.

1. Define los colores en un solo archivo, con nombre.
2. Haz una función que elija texto blanco u oscuro según el fondo, para que siempre se lea.
3. Crea el tema normal y el de alto contraste.
4. Pon el fondo con degradado detrás de todas las pantallas.

Terminada cuando: Tema en develop el día 3.

### Tarea 2. Componentes comunes: tarjeta de pictograma, buscador, botón grande y diálogos

Rama: feature/manel/identidad-visual. Va en lib/widgets. Los mensajes de vacío, carga y error los hace Evi. El buscador usa tu servicio de ARASAAC, así que haz antes la tarea 5.

1. La tarjeta de pictograma enseña la imagen de ARASAAC, una foto propia o, si no hay, el texto.
2. El buscador pide una palabra y devuelve el dibujo elegido.
3. El botón grande y los diálogos tienen el mismo aspecto en toda la app.

Terminada cuando: Los demás los usan en sus pantallas.

### Tarea 3. Pantallas de entrada y de registro

Rama: feature/manel/entrada. Va en lib/features/auth. La lógica de la cuenta es del repositorio de Julen.

1. En la entrada, email, contraseña y botón Entrar.
2. En el registro, además, nombre y elegir familia o profesional.
3. Los errores se explican con palabras normales, nunca con el código técnico.

Terminada cuando: Se crea una cuenta y se entra con ella.

### Tarea 4. Logo, paleta con contraste comprobado y pantallas principales en Figma

Rama: docs/manel/diseno. El contraste mínimo es 4,5 a 1.

1. Haz el logo en color, en blanco y negro y como icono de 512 píxeles.
2. Comprueba cada color con WebAIM.
3. Diseña las pantallas principales en Figma y guarda las capturas.

Terminada cuando: Figma compartido y capturas en 03 Diseño.

### Tarea 5. Servicio de ARASAAC

Rama: feature/manel/servicio-arasaac. Va en lib/core/services/arasaac_service.dart. Usa el paquete http y el modelo de pictograma de Julen. Aleix también lo necesita.

1. Haz una función que pida a la API de ARASAAC los pictogramas de una palabra.
2. Guarda el resultado en memoria para no repetir la petición.
3. Haz otra función que dé la dirección de la imagen de un pictograma.
4. Si no hay internet, devuelve una lista vacía y no dejes que la app falle.

Terminada cuando: Buscar agua devuelve pictogramas.

### Tarea 6. Repositorios de tableros y de fotos

Rama: feature/manel/datos-tableros. Van en lib/repositories/tablero_repository.dart y lib/repositories/foto_repository.dart. Usan el modelo de tablero de Julen, listo el día 2.

1. TableroRepository lee los tableros en tiempo real y permite crear, guardar, ordenar y borrar.
2. FotoRepository guarda la foto comprimida en Firestore, con un máximo de 200 KB, y la vuelve a leer.
3. Pruébalos mirando en la consola de Firebase que los datos aparecen.

Terminada cuando: Un tablero y una foto se guardan y se leen en Firestore.

## Bloque 2, días 7 a 12, la comunicación

### Tarea 7. Comunicar: tablero, barra de frase, hablar y borrar

Rama: feature/manel/comunicador. Va en lib/features/comunicador. Cada frase dicha se guarda con el repositorio de registros.

1. Al tocar un dibujo se dice su palabra y se añade a la frase.
2. Pon botones para hablar, borrar el último y borrar todo.
3. Al pulsar Hablar se guarda la frase en los registros.
4. Si no hay tableros, ofrece crear los de ejemplo.

Terminada cuando: Se forma una frase y se oye.

### Tarea 8. Comunicar: barra de sugerencias y botones Sí, No, Ayuda y Para

Rama: feature/manel/comunicador. La lógica de las sugerencias la hace Julen. La barra ocupa siempre el mismo alto.

1. Enseña hasta cuatro sugerencias encima de los tableros.
2. La barra no cambia de alto, para que los dibujos no se muevan de sitio.
3. Sí, No, Ayuda y Para van abajo, siempre en el mismo sitio.

Terminada cuando: Las sugerencias cambian al escribir y los botones hablan con un toque.

### Tarea 9. Tableros: crear, ordenar, borrar y editar, con pictogramas y fotos

Rama: feature/manel/tableros. Va en lib/features/tableros.

1. Haz la lista de tableros con crear, subir, bajar y borrar.
2. En el editor, añade desde ARASAAC, la galería o la cámara.
3. Al tocar un dibujo se puede cambiar su texto, moverlo o quitarlo.

Terminada cuando: Un tablero nuevo aparece en el otro móvil.

### Tarea 10. Revisar los pull requests de Evi

Descarga su rama y pruébala, no mires solo el código.

1. Descarga su rama y sigue los casos de prueba de esa pantalla.
2. Escribe un comentario claro si algo falla, con los pasos para que ocurra.

Terminada cuando: Probados y contestados en menos de 48 horas.

## Bloque 3, días 13 a 18, juegos, panel y pruebas

### Tarea 11. Logo e icono definitivos y pantalla Acerca de Nakama con los créditos

Rama: feature/manel/logo-icono. Los créditos de ARASAAC son obligatorios.

1. Pon tu logo en la entrada.
2. Genera el icono con flutter_launcher_icons. La librería la añade Julen.
3. La pantalla Acerca de lleva el equipo, la versión y el texto de ARASAAC.

Terminada cuando: El icono de Nakama sale en el móvil.

### Tarea 12. Juego Encuentra

Rama: feature/manel/juego-encuentra. Va en lib/features/juegos/encuentra. Usa las piezas comunes de Evi, listas el día 14. Al fallar no se quita nada.

1. Nakama dice una palabra y se toca su dibujo.
2. Empieza con dos opciones y sube hasta cuatro.
3. Con cinco aciertos sale la pantalla final.

Terminada cuando: Se juega entero con los pictogramas del perfil.

### Tarea 13. Diez casos de prueba de sus pantallas, TalkBack y corregir los errores

Rama: test/manel/pruebas. Se prueban en Android y en web.

1. Haz los casos M01 a M10 del documento Casos de prueba, en Android y en web.
2. Activa TalkBack y comprueba que todos los botones dicen su nombre.
3. Corrige cada error en una rama fix.

Terminada cuando: Resultados y capturas en 05 Pruebas.

### Tarea 14. Enseñar Nakama a una familia

Pide permiso antes de copiar sus palabras.

1. Prepara un perfil de ejemplo antes de ir.
2. Déjales usar la app sin explicar nada al principio y apunta dónde se atascan.
3. Pregunta qué cambiarían y si la usarían.

Terminada cuando: Opinión escrita en 06 Negocio y Emprèn.

## Bloque 4, días 19 a 24, documentación y presentación

### Tarea 15. Memoria: capítulo de diseño, comunicador y tableros

Rama: docs/manel/memoria. Explica también por qué lo has hecho así.

1. Cuenta cómo ha cambiado el diseño desde Figma hasta la app.
2. Explica las decisiones de accesibilidad con capturas.

Terminada cuando: Capítulo en 07 Documentación.

### Tarea 16. Manual de usuario: entrada, comunicar, tableros y juegos

Una captura en cada paso.

1. El texto base ya está en la Guía de usuario.
2. Tu trabajo es revisarlo con la app delante, corregirlo y poner las capturas.

Terminada cuando: Capítulos con capturas en 07 Documentación.

### Tarea 17. Vídeo de la demo, de unos tres minutos

Es el plan B si falla la conexión.

1. Sigue el Guion de la demo.
2. Graba la pantalla con OBS y móntalo con DaVinci Resolve o CapCut.
3. Usa música sin obligación de citar y pon subtítulos.

Terminada cuando: Vídeo en 08 Presentación.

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
