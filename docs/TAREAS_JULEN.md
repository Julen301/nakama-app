# Mis tareas, Julen

Julen, aquí está todo lo que tienes que hacer, en orden y explicado paso a paso. Tu parte de Nakama es esta: Firebase, modelos, cuentas, perfiles, sugerencias, modo sin conexión y publicación.

## Antes de empezar

1. Prepara el ordenador con la Guía de instalación, en 04 Desarrollo.
2. Lee las Normas de trabajo en GitHub y ten a mano los Comandos de Git.
3. Lee la Guía de usuario, para saber cómo tiene que funcionar la app terminada.
4. Mira en Arquitectura cómo se organizan las carpetas y los datos.

El repositorio Julen301/nakama-app empieza vacío y cada uno programa su parte. Para resolver dudas tienes el código de consulta de tu parte en el Drive, en tu carpeta de 11 Equipo. No lo copies sin más: tendrás que explicar tu código al jurado.

Tu trabajo lo revisa una persona distinta en cada bloque: Evi, Manel y Aleix, por ese orden.

## Tus archivos

- lib/main.dart y lib/app, salvo lib/app/theme
- lib/models, salvo nota.dart, agenda.dart y emocion.dart
- lib/core/services/firebase_providers.dart y lib/core/utils/prediccion.dart
- lib/repositories/auth_repository.dart, lib/repositories/perfil_repository.dart y lib/repositories/registro_repository.dart
- firestore.rules y pubspec.yaml

Si necesitas cambiar algo fuera de esta lista, avisa antes a su dueño.

## Resumen de tus tareas

| Número | Tarea | Días |
| --- | --- | --- |
| 1 | Crear el proyecto VEU-DAM de Firebase y publicar las reglas v2 | 1-6 |
| 2 | Crear las carpetas de Android y web en nakama-app y conectar Firebase | 1 |
| 3 | Constantes y modelos: usuario, perfil, pictograma, tablero y registro | 2 |
| 4 | Router con todas las rutas y pantallas provisionales | 3 |
| 5 | Repositorios de cuentas, perfiles con invitaciones y registros | 3-4 |
| 6 | Dar acceso a Evi, Manel y Aleix a GitHub, Firebase y Drive | 1-6 |
| 7 | Lógica de las sugerencias que aprenden | 7-12 |
| 8 | Recuperar la contraseña, borrar la cuenta y borrar o salir de un perfil | 7-12 |
| 9 | Probar y juntar los pull requests del bloque 2 | 7-12 |
| 10 | Modo sin conexión con aviso visible | 13-18 |
| 11 | Versión web en Firebase Hosting y APK para los móviles | 13-18 |
| 12 | Probar las reglas con una cuenta ajena | 13-18 |
| 13 | Juntar develop con main y crear la versión v0.9 | 18 |
| 14 | Memoria: introducción, arquitectura, base de datos, seguridad y planificación real | 19-24 |
| 15 | Versión v1.0 y coordinar los dos ensayos | 24 |

## Bloque 1, días 1 a 6, la base

### Tarea 1. Crear el proyecto VEU-DAM de Firebase y publicar las reglas v2

El proyecto ya existe y las reglas de firestore.rules están publicadas.

1. Ya está hecho desde el 16 de diciembre.
2. Si hay que repetirlo, los pasos están en la Guía de administrador.

Terminada cuando: Proyecto creado y reglas activas.

### Tarea 2. Crear las carpetas de Android y web en nakama-app y conectar Firebase

Rama: feature/julen/setup. Sigue los comandos del README. Borra el test/widget_test.dart que crea Flutter, porque no sirve para Nakama.

1. Clona nakama-app y cámbiate a tu rama.
2. Ejecuta flutter create para Android y web, flutter pub get y flutterfire configure con el proyecto veu-dam.
3. Pon minSdk = 23 y añade los permisos de internet y micrófono en AndroidManifest.xml.
4. Borra test/widget_test.dart, arranca la app en el emulador y súbelo todo con un pull request.

Terminada cuando: La app vacía arranca en el emulador.

### Tarea 3. Constantes y modelos: usuario, perfil, pictograma, tablero y registro

Rama: feature/julen/setup. Van en lib/app/constants y lib/models. Los campos están en docs/ARQUITECTURA.md. Todos los necesitan, por eso van los primeros. El modelo de nota es de Aleix y los de agenda y emoción son de Evi.

1. Escribe las constantes con los nombres de las colecciones de Firestore.
2. Crea un archivo por modelo con sus campos, el método fromMap para leer y toMap para guardar.
3. Añade copyWith en los que se editan, como tablero.
4. Avisa por el grupo cuando esté en develop, porque todos lo esperan.

Terminada cuando: Los modelos se convierten desde y hacia Firestore.

### Tarea 4. Router con todas las rutas y pantallas provisionales

Rama: feature/julen/setup. Va en lib/app/routes. Cada compañero sustituye después su pantalla provisional por la buena.

1. Define una ruta por pantalla con go_router.
2. Haz que sin sesión se vaya a la entrada y con sesión al inicio.
3. Pon en cada ruta una pantalla provisional con su nombre y el de su responsable.

Terminada cuando: Se llega a todas las pantallas, aunque estén vacías.

### Tarea 5. Repositorios de cuentas, perfiles con invitaciones y registros

Rama: feature/julen/datos. Van en lib/repositories. Los de tableros y fotos son de Manel, el de notas es de Aleix y los de agenda y emociones son de Evi.

1. Empieza por las cuentas: registrarse, entrar, salir y leer los datos del usuario.
2. Sigue con los perfiles: crear, listar los propios, invitar con código y unirse.
3. Termina con los registros, que guardan cada frase dicha y leen las últimas.

Terminada cuando: Dos cuentas comparten un perfil y una tercera sin código no lo ve.

### Tarea 6. Dar acceso a Evi, Manel y Aleix a GitHub, Firebase y Drive

Cuando tengas sus usuarios de GitHub, ponlos en .github/CODEOWNERS.

1. Invita a cada uno en GitHub, en Settings y Collaborators.
2. Comparte la carpeta del Drive como editores.
3. Añádelos en Firebase, en Configuración del proyecto, Usuarios y permisos.

Terminada cuando: Los tres entran en los tres sitios.

## Bloque 2, días 7 a 12, la comunicación

### Tarea 7. Lógica de las sugerencias que aprenden

Rama: feature/julen/sugerencias. Va en lib/core/utils. Cuenta qué palabra sigue a cada otra y da más peso a lo dicho a la misma hora. Manel hace la parte que se ve.

1. Lee las últimas 200 frases del perfil.
2. Cuenta qué palabra viene después de cada otra. Si coinciden las dos últimas palabras, pesa más.
3. Da el doble de valor a lo dicho a una hora parecida.
4. Escríbelo sin nada de pantalla, para que Aleix lo pueda probar con pruebas automáticas.

Terminada cuando: Con frases guardadas, propone la palabra que suele venir después.

### Tarea 8. Recuperar la contraseña, borrar la cuenta y borrar o salir de un perfil

Rama: feature/julen/cuenta. Es necesario antes de que lo prueben familias de verdad.

1. Recuperar la contraseña se hace con sendPasswordResetEmail, que envía Firebase.
2. Borrar la cuenta tiene que quitar a la persona de sus perfiles, borrar su ficha y borrar el usuario.
3. Salir de un perfil quita tu identificador de la lista de cuidadores.
4. Borrar un perfil entero solo lo puede hacer quien lo creó, y hay que borrar también lo que cuelga de él.

Terminada cuando: Las cuatro acciones funcionan y piden confirmación.

### Tarea 9. Probar y juntar los pull requests del bloque 2

Prueba cada uno en el emulador antes de juntarlo.

1. Descarga la rama y ejecútala.
2. Comprueba que cumple el Está terminada cuando de su tarea.
3. Lánzale flutter analyze. Si sale limpio y el revisor ha dado el visto bueno, júntala.

Terminada cuando: Todos juntados en develop.

## Bloque 3, días 13 a 18, juegos, panel y pruebas

### Tarea 10. Modo sin conexión con aviso visible

Rama: feature/julen/sin-conexion. Al volver la conexión, los cambios se sincronizan solos.

1. Activa la copia local de Firestore al arrancar.
2. Muestra una franja arriba cuando no hay conexión.
3. Prueba en modo avión: hablar, marcar la agenda y escribir una nota. Al volver, tiene que aparecer en el otro móvil.

Terminada cuando: En modo avión funciona lo ya cargado y aparece el aviso.

### Tarea 11. Versión web en Firebase Hosting y APK para los móviles

Rama: feature/julen/publicar. Son lo que se usará en las pruebas y en la demo.

1. Para la web, flutter build web y firebase deploy.
2. Para Android, flutter build apk con la opción release.
3. Instala el APK en dos móviles y abre la web en un iPhone. Los comandos están en la Guía de instalación.

Terminada cuando: Enlace web y APK instalado en dos móviles.

### Tarea 12. Probar las reglas con una cuenta ajena

Rama: test/julen/seguridad. Apunta el resultado en 05 Pruebas.

1. Crea una cuenta nueva que no esté en ningún perfil.
2. Intenta leer un perfil ajeno, cambiarte el rol y usar un código caducado.
3. Las tres cosas tienen que fallar. Guarda las capturas.

Terminada cuando: Sin código no se ve nada de un perfil ajeno.

### Tarea 13. Juntar develop con main y crear la versión v0.9

Rama: main. Es el hito de la app completa.

1. Comprueba que no quedan pull requests abiertos.
2. Junta develop con main y crea la etiqueta, con los comandos del documento Comandos de Git.

Terminada cuando: Etiqueta v0.9 en GitHub.

## Bloque 4, días 19 a 24, documentación y presentación

### Tarea 14. Memoria: introducción, arquitectura, base de datos, seguridad y planificación real

Rama: docs/julen/memoria. Cuenta también lo que se retrasó y cómo se resolvió.

1. Reutiliza los documentos de Arquitectura y Privacidad.
2. Añade los diagramas y explica por qué se eligió cada tecnología.
3. Compara el plan con lo que pasó de verdad, usando la hoja de seguimiento y las actas.

Terminada cuando: Capítulos en 07 Documentación.

### Tarea 15. Versión v1.0 y coordinar los dos ensayos

Rama: main. El día 22 se congela el código.

1. El día 22 avisa de que se congela el código.
2. Haz la prueba final con la lista del Guion de la demo.
3. Crea la etiqueta v1.0 y organiza los dos ensayos.

Terminada cuando: Etiqueta v1.0 y dos ensayos hechos.

## Cada vez que termines una tarea

1. Ejecuta flutter analyze y corrige los errores.
2. Prueba tu pantalla en Android y en web.
3. Abre el pull request y avisa a tu revisor.
4. Márcala como Hecho en la hoja de seguimiento y apunta la fecha.

## Si te atascas

Dedica media hora a intentarlo. Después, pregunta en el grupo y di qué has probado y qué mensaje sale. Pedir ayuda el mismo día no retrasa a nadie; esperar a la reunión del lunes, sí.
