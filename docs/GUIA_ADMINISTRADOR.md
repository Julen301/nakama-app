# Guía de administrador

Esta guía es para quien mantiene Nakama por dentro: ahora, Julen. Explica cómo gestionar Firebase, ayudar a los usuarios con problemas, publicar versiones y reaccionar si algo falla. No es para familias ni profesionales, que tienen la Guía de usuario.

> **Importante.** desde aquí se ven y se borran datos de personas reales. Entra solo cuando haga falta, no hagas capturas con nombres y comprueba dos veces antes de borrar.

## Qué se administra y dónde

| Qué | Dónde está |
| --- | --- |
| Cuentas de usuario | Consola de Firebase, Authentication |
| Datos de la app | Consola de Firebase, Firestore, pestaña Datos |
| Reglas de seguridad | Consola de Firebase, Firestore, pestaña Reglas |
| Consumo del plan gratuito | Consola de Firebase, Firestore, pestaña Uso |
| Versión web | Consola de Firebase, Hosting |
| Código | GitHub, repositorio Julen301/nakama-app |
| Documentos | La carpeta del proyecto en Google Drive |

La consola está en console.firebase.google.com. El proyecto se llama VEU-DAM y su identificador es veu-dam, porque se creó cuando la app se llamaba VEU. El identificador no se puede cambiar, así que se queda así.

## Quién puede administrar

1. En la consola, abre la rueda de Configuración y entra en Usuarios y permisos.
2. Pulsa Agregar miembro, escribe su email y elige el papel.

| Papel | Para quién |
| --- | --- |
| Propietario | Solo Julen |
| Editor | Quien tenga que publicar o corregir datos |
| Lector | Quien solo necesite mirar |

Activa la verificación en dos pasos en todas las cuentas de Google que entren. Cuando alguien deje el equipo, quítale el acceso el mismo día.

## Tareas habituales con usuarios

### Alguien ha olvidado la contraseña

1. Entra en Authentication, pestaña Usuarios, y busca su email.
2. En los tres puntos de la derecha, elige restablecer la contraseña.
3. Firebase le envía un correo. Dile que mire también en spam.

Nunca pidas ni inventes contraseñas de nadie.

### Alguien entra pero la app dice que no encuentra su ficha

Le falta el documento en la colección usuarios. Créalo a mano.

1. Copia su UID en Authentication.
2. En Firestore, colección usuarios, agrega un documento con ese UID como identificador.
3. Añade tres campos de texto: nombre, email y rol. El rol solo puede ser familia o profesional, en minúsculas.

### Cambiar el rol de una persona

Cambia el campo rol de su documento en usuarios. Desde la app no se puede, porque las reglas lo impiden a propósito.

### Quitar a alguien de un perfil

1. Copia el UID de la persona en Authentication.
2. En Firestore, abre el perfil y busca la lista cuidadores.
3. Borra solo ese UID. Deja siempre al menos un cuidador, o nadie podrá abrir el perfil.

Hazlo únicamente si lo pide otro cuidador y has comprobado quién es.

### Bloquear una cuenta

En Authentication, en los tres puntos, elige inhabilitar la cuenta. Es mejor que borrarla si todavía no sabes qué ha pasado, porque se puede deshacer.

### Borrar todos los datos de una persona

Hazlo cuando lo pida el titular o su familia, y apunta la fecha de la petición y la del borrado.

1. Comprueba quién lo pide. Lo normal es que escriba desde el email de la cuenta.
2. Mira en qué perfiles aparece su UID, en la lista cuidadores.
3. Si es el único cuidador, pregunta si quiere borrar también el perfil. Al borrar el documento desde la consola se borra todo lo que cuelga de él.
4. Si hay más cuidadores, quita solo su UID. Las notas que escribió llevan su nombre: bórralas si lo pide.
5. Borra su documento de usuarios.
6. Borra su cuenta en Authentication.
7. Confírmaselo por escrito.

> **Importante.** lo borrado no se puede recuperar. El plan gratuito no tiene copias de seguridad.

## Reglas de seguridad

Las reglas deciden quién puede leer y escribir. El archivo bueno es firestore.rules, en GitHub. Nunca se cambian solo en la consola, porque entonces el repositorio deja de coincidir.

### Publicar un cambio

1. Cambia firestore.rules en una rama y pide que lo revisen.
2. Cuando esté en develop, copia el contenido en la pestaña Reglas y pulsa Publicar.
3. Haz las tres comprobaciones de abajo.

| Prueba | Resultado correcto |
| --- | --- |
| Entrar con tu cuenta | Se ven tus perfiles |
| Entrar con una cuenta sin perfiles | No se ve ninguno |
| Usar un código caducado | Sale un aviso y no se entra |

### Volver atrás

En la pestaña Reglas, a la izquierda, está el historial. Elige la versión anterior, cópiala y publícala.

> **Importante.** nunca publiques reglas que permitan leer o escribir a todo el mundo, ni siquiera para una prueba de cinco minutos.

## El papel de administrador en la app

Las reglas reconocen a un administrador que puede leerlo todo. No se elige al registrarse ni se guarda en la base de datos: se asigna con el SDK de administración de Firebase, desde un ordenador y con una clave privada del proyecto.

De momento no hace falta, porque todo se puede hacer desde la consola. Si algún día se usa, la clave privada no se sube jamás a GitHub ni al Drive.

## Vigilar el plan gratuito

Nakama usa el plan Spark, sin tarjeta. Si se pasa el límite diario, la app deja de leer o guardar hasta el día siguiente, pero no cobra nada.

| Recurso de Firestore | Límite gratuito |
| --- | --- |
| Lecturas | 50.000 al día |
| Escrituras | 20.000 al día |
| Borrados | 20.000 al día |
| Datos guardados | 1 GB |

Google puede cambiar estas cifras. Las vigentes están en firebase.google.com/pricing.

Mira la pestaña Uso una vez por semana, y a diario en las semanas de pruebas. Si las lecturas suben mucho sin más usuarios, seguramente hay una pantalla que lee en bucle: revisa el último cambio.

## Publicar una versión nueva

### Antes de publicar

1. flutter analyze no da errores.
2. flutter test pasa entero.
3. Se han hecho las pruebas G01 a G10 del documento Casos de prueba.
4. Las reglas publicadas coinciden con las del repositorio.
5. Se ha subido el número de versión en pubspec.yaml.

### Versión web

```
flutter build web
firebase deploy --only hosting
```

La primera vez hay que preparar el proyecto, como se explica en la Guía de instalación. Si la versión nueva falla, en la sección Hosting de la consola se puede volver a la anterior desde el historial.

### Versión de Android

```
flutter build apk --release
```

El archivo queda en build/app/outputs/flutter-apk. Guárdalo en 08 Presentación con el número de versión en el nombre.

> **Importante.** Android solo actualiza una app si la versión nueva está firmada con la misma clave. Genera siempre el APK en el mismo ordenador, o la gente tendrá que desinstalar la anterior.

## Copias de los datos

Las copias automáticas de Firestore son de pago, así que no las usamos. Para la demo, prepara un perfil de ejemplo con el botón Crear ejemplos y no dependas de datos que no se puedan volver a crear.

Si Nakama llega a usarse con familias de forma continuada, habrá que resolver las copias antes de seguir creciendo.

## Si algo falla

| Síntoma | Causa más probable | Qué hacer |
| --- | --- | --- |
| Nadie puede leer nada | Reglas mal publicadas o límite diario agotado | Mira la pestaña Uso. Si está bien, vuelve a las reglas anteriores |
| Una sola persona no ve su perfil | Su UID no está en cuidadores | Que un cuidador le envíe un código nuevo |
| No salen dibujos nuevos | ARASAAC no responde | Espera. Los que ya estaban siguen funcionando |
| La web no carga después de publicar | Versión defectuosa | Vuelve a la versión anterior en Hosting |
| Aparecen cuentas desconocidas | El enlace web es público | No ven datos ajenos. Inhabilítalas si abusan |

### Si se han visto datos que no debían verse

1. Corta el problema: vuelve a las reglas anteriores o inhabilita la cuenta.
2. Apunta la hora, qué datos y a cuántas personas afecta. No borres pruebas.
3. Avisa ese mismo día al equipo y al profesor.
4. Pedid consejo a un profesional. En Europa, algunos fallos de seguridad hay que notificarlos a la autoridad de protección de datos en un plazo de 72 horas.

## Revisión periódica

| Cuándo | Qué revisar |
| --- | --- |
| Cada semana | Consumo de Firestore, cuentas nuevas y errores abiertos en GitHub |
| Antes de cada demo | Versión publicada, reglas, perfil de ejemplo y conexión del aula |
| Al acabar el proyecto | Quién conserva acceso y qué datos de prueba hay que borrar |
