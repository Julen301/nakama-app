# Plan de 24 días y reparto

Este documento reparte toda la app de Nakama entre los cuatro. El repositorio Julen301/nakama-app empieza vacío: solo tiene las carpetas, las normas y la configuración. Cada uno programa su parte desde cero en su rama.

En el Drive, dentro de 11 Equipo, cada uno tiene el código de consulta de su parte. Sirve para resolver dudas y ver cómo tiene que quedar. No se copia sin más: en la presentación cada uno explica su código, y eso solo sale bien si lo ha escrito y lo entiende.

El estado de cada tarea se apunta en la hoja Seguimiento de tareas Nakama, en esta misma carpeta. El detalle de cada uno está en su documento Mis tareas, en 11 Equipo.

## Qué parte hace cada uno

| Persona | Su parte de la app |
| --- | --- |
| Julen | Firebase, modelos, cuentas, perfiles, sugerencias, modo sin conexión y publicación |
| Evi | Inicio, menú del perfil, agenda y emociones con sus datos, mensajes y fechas, panel, menú de juegos y el juego Parejas |
| Manel | Tema y componentes, entrada y registro, servicio de ARASAAC, comunicar, tableros con sus datos y el juego Encuentra |
| Aleix | Ajustes, notas con sus datos, servicios de voz, datos de ejemplo, hablar en pictogramas, ayudante y el juego Haz la frase |

Evi, Manel y Aleix programan pantallas, hacen un juego, escriben un documento, prueban, enseñan la app a alguien de fuera y preparan una pieza de la presentación. Los tres tienen 18 tareas y Julen, 15. El 23 de diciembre se repartieron mejor los archivos: Julen pasó diez a los demás y Manel pasó cuatro a Evi.

## Archivos que cambian de responsable

| Archivo | Antes | Ahora |
| --- | --- | --- |
| lib/models/nota.dart | Julen | Aleix |
| lib/repositories/nota_repository.dart | Julen | Aleix |
| lib/core/services/tts_service.dart | Julen | Aleix |
| lib/core/services/voz_service.dart | Julen | Aleix |
| lib/core/services/arasaac_service.dart | Julen | Manel |
| lib/repositories/tablero_repository.dart | Julen | Manel |
| lib/repositories/foto_repository.dart | Julen | Manel |
| lib/models/agenda.dart | Julen | Evi |
| lib/models/emocion.dart | Julen | Evi |
| lib/features/juegos/menu/juegos_page.dart | Manel | Evi |
| lib/features/juegos/menu/piezas_juego.dart | Manel | Evi |
| lib/features/juegos/menu/logica_juegos.dart | Manel | Evi |
| lib/core/utils/fechas.dart | Julen | Evi |
| lib/widgets/estados.dart | Manel | Evi |

Lo que ya está hecho sigue a nombre de quien lo hizo. El proyecto de Firebase y sus reglas son de Julen.

## Qué tiene que estar listo antes

Estas entregas desbloquean al resto, así que no se pueden retrasar.

| Día | Quién | Qué entrega | Para quién |
| --- | --- | --- | --- |
| 2 | Julen | Constantes y modelos | Todos |
| 3 | Evi | Modelos de agenda y de emociones | Aleix |
| 3 | Evi | Mensajes de vacío, carga y error, y fechas | Todos |
| 3 | Manel | Tema y colores | Todos |
| 3 | Julen | Router con pantallas provisionales | Todos |
| 4 | Julen | Repositorios de cuentas, perfiles y registros | Todos |
| 4 | Manel | Servicio de ARASAAC | Aleix |
| 4 | Aleix | Servicios de voz | Evi y Manel |
| 5 | Manel | Repositorios de tableros y fotos | Aleix |
| 14 | Evi | Piezas comunes de los juegos | Manel y Aleix |

Hasta el día 4, Evi avanza con sus modelos, sus repositorios y los requisitos, Manel con el tema y el servicio de ARASAAC, y Aleix con los servicios de voz y el estudio de mercado.

## Bloque 1, días 1 a 6, la base

| Persona | Tarea | Terminada cuando |
| --- | --- | --- |
| Julen | Crear el proyecto VEU-DAM de Firebase y publicar las reglas v2 | Proyecto creado y reglas activas |
| Julen | Crear las carpetas de Android y web en nakama-app y conectar Firebase | La app vacía arranca en el emulador |
| Julen | Constantes y modelos: usuario, perfil, pictograma, tablero y registro | Los modelos se convierten desde y hacia Firestore |
| Julen | Router con todas las rutas y pantallas provisionales | Se llega a todas las pantallas, aunque estén vacías |
| Julen | Repositorios de cuentas, perfiles con invitaciones y registros | Dos cuentas comparten un perfil y una tercera sin código no lo ve |
| Julen | Dar acceso a Evi, Manel y Aleix a GitHub, Firebase y Drive | Los tres entran en los tres sitios |
| Evi | Modelos y repositorios de agenda y de emociones | Se guarda y se lee una agenda y una emoción en Firestore |
| Evi | Pantalla de inicio | Se ven los perfiles, se crea uno y se entra en otro con un código |
| Evi | Menú del perfil con un botón de color por función e invitar con código | Desde el menú se llega a todas las pantallas |
| Evi | Requisitos de la app y diagrama de casos de uso | Documento en 07 Documentación |
| Evi | Mensajes de vacío, carga y error, y funciones de fechas | Los demás los usan en sus pantallas |
| Manel | Tema, colores y fondo de la app | Tema en develop el día 3 |
| Manel | Componentes comunes: tarjeta de pictograma, buscador, botón grande y diálogos | Los demás los usan en sus pantallas |
| Manel | Pantallas de entrada y de registro | Se crea una cuenta y se entra con ella |
| Manel | Logo, paleta con contraste comprobado y pantallas principales en Figma | Figma compartido y capturas en 03 Diseño |
| Manel | Servicio de ARASAAC | Buscar agua devuelve pictogramas |
| Manel | Repositorios de tableros y de fotos | Un tablero y una foto se guardan y se leen en Firestore |
| Aleix | Ajustes: tamaño, velocidad de la voz y alto contraste | El cambio se guarda y se ve en el otro móvil |
| Aleix | Notas entre cuidadores, con borrado de las propias | Una nota escrita en un móvil aparece en el otro |
| Aleix | Tableros y agenda de ejemplo con un botón | Un perfil nuevo queda listo para usar en unos segundos |
| Aleix | Estudio de mercado de cinco apps de CAA y modelo Canvas | Documento relleno en 06 Negocio y Emprèn |
| Aleix | Modelo y repositorio de notas | Una nota se guarda y se lee en Firestore |
| Aleix | Servicios de voz: leer y escuchar | El móvil dice una frase y escribe lo que oye |

## Bloque 2, días 7 a 12, la comunicación

| Persona | Tarea | Terminada cuando |
| --- | --- | --- |
| Julen | Lógica de las sugerencias que aprenden | Con frases guardadas, propone la palabra que suele venir después |
| Julen | Recuperar la contraseña, borrar la cuenta y borrar o salir de un perfil | Las cuatro acciones funcionan y piden confirmación |
| Julen | Probar y juntar los pull requests del bloque 2 | Todos juntados en develop |
| Evi | Agenda: añadir pasos con dibujo y hora, cambiar la hora y quitar | Se prepara la rutina de un día entero |
| Evi | Agenda: destacar lo que toca, marcar como hecho y cambiar de día | Marcar un paso se ve en el otro móvil |
| Evi | Cómo me siento: seis emociones, nota opcional e historial de la semana | Cada emoción queda guardada con su fecha |
| Evi | Revisar los pull requests de Aleix | Probados y contestados en menos de 48 horas |
| Manel | Comunicar: tablero, barra de frase, hablar y borrar | Se forma una frase y se oye |
| Manel | Comunicar: barra de sugerencias y botones Sí, No, Ayuda y Para | Las sugerencias cambian al escribir y los botones hablan con un toque |
| Manel | Tableros: crear, ordenar, borrar y editar, con pictogramas y fotos | Un tablero nuevo aparece en el otro móvil |
| Manel | Revisar los pull requests de Evi | Probados y contestados en menos de 48 horas |
| Aleix | Hablar en pictogramas | Se dice una frase y aparece en dibujos, y se puede corregir a mano |
| Aleix | Ayudante: los temas y el buscador de respuestas | Responde a las preguntas de la lista y dice que no lo sabe cuando no lo sabe |
| Aleix | Ayudante: pantalla de chat y visita guiada | La visita recorre la app y los botones llevan a cada pantalla |
| Aleix | Revisar los pull requests de Manel | Probados y contestados en menos de 48 horas |

## Bloque 3, días 13 a 18, juegos, panel y pruebas

| Persona | Tarea | Terminada cuando |
| --- | --- | --- |
| Julen | Modo sin conexión con aviso visible | En modo avión funciona lo ya cargado y aparece el aviso |
| Julen | Versión web en Firebase Hosting y APK para los móviles | Enlace web y APK instalado en dos móviles |
| Julen | Probar las reglas con una cuenta ajena | Sin código no se ve nada de un perfil ajeno |
| Julen | Juntar develop con main y crear la versión v0.9 | Etiqueta v0.9 en GitHub |
| Evi | Panel: frases por día, palabras más usadas y estado de ánimo | Las gráficas se ven bien en móvil y ordenador |
| Evi | Menú de Juegos y piezas comunes de los juegos | Los tres juegos se abren desde el menú |
| Evi | Juego Parejas, con tres niveles | Se juega entero con los pictogramas del perfil |
| Evi | Diez casos de prueba de sus pantallas, TalkBack y corregir los errores | Resultados y capturas en 05 Pruebas |
| Evi | Enseñar Nakama a un logopeda o profesor | Opinión escrita en 06 Negocio y Emprèn |
| Manel | Logo e icono definitivos y pantalla Acerca de Nakama con los créditos | El icono de Nakama sale en el móvil |
| Manel | Juego Encuentra | Se juega entero con los pictogramas del perfil |
| Manel | Diez casos de prueba de sus pantallas, TalkBack y corregir los errores | Resultados y capturas en 05 Pruebas |
| Manel | Enseñar Nakama a una familia | Opinión escrita en 06 Negocio y Emprèn |
| Aleix | Quince pruebas automáticas de la lógica | flutter test pasa entero |
| Aleix | Juego Haz la frase | Se juega entero con las frases de la persona |
| Aleix | Diez casos de prueba de sus pantallas, TalkBack y corregir los errores | Resultados y capturas en 05 Pruebas |
| Aleix | Enseñar Nakama a una asociación o centro | Opinión escrita en 06 Negocio y Emprèn |

## Bloque 4, días 19 a 24, documentación y presentación

| Persona | Tarea | Terminada cuando |
| --- | --- | --- |
| Julen | Memoria: introducción, arquitectura, base de datos, seguridad y planificación real | Capítulos en 07 Documentación |
| Julen | Versión v1.0 y coordinar los dos ensayos | Etiqueta v1.0 y dos ensayos hechos |
| Evi | Memoria: requisitos y capítulo de agenda, emociones y panel | Capítulos en 07 Documentación |
| Evi | Manual de usuario: inicio, agenda, emociones y panel | Capítulos con capturas en 07 Documentación |
| Evi | Preguntas difíciles del jurado con sus respuestas | Documento en 08 Presentación |
| Evi | Ensayar su parte de la demo | Participa en los dos ensayos |
| Manel | Memoria: capítulo de diseño, comunicador y tableros | Capítulo en 07 Documentación |
| Manel | Manual de usuario: entrada, comunicar, tableros y juegos | Capítulos con capturas en 07 Documentación |
| Manel | Vídeo de la demo, de unos tres minutos | Vídeo en 08 Presentación |
| Manel | Ensayar su parte de la demo | Participa en los dos ensayos |
| Aleix | Memoria: ODS, mercado, pruebas, licencias y capítulo de voz y ayudante | Capítulos en 07 Documentación |
| Aleix | Manual de usuario: voz, notas, ajustes, ayudante y preguntas frecuentes | Capítulos con capturas en 07 Documentación |
| Aleix | Diapositivas de la presentación con las partes de todos | Diapositivas en 08 Presentación |
| Aleix | Ensayar su parte de la demo | Participa en los dos ensayos |

## Quién revisa a quién

Manel revisa a Evi, Aleix revisa a Manel y Evi revisa a Aleix. A Julen lo revisa uno distinto en cada bloque: Evi en el primero, Manel en el segundo y Aleix en el tercero. Todos revisan más o menos lo mismo.

## Si vamos mal de tiempo

Se recorta en este orden: las gráficas del panel, dos de los tres juegos y el alto contraste. Comunicar, los tableros, los perfiles compartidos y la agenda no se recortan nunca, porque sin ellos no hay demo.
