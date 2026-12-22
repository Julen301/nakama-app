# Guía de instalación

Esta guía es para el equipo. Explica cómo preparar un ordenador con Windows para programar Nakama, cómo arrancar la app y cómo generar las versiones de Android y web. Para usar la app sin programar está la Guía de usuario.

## Qué hace falta

| Programa | Para qué | Dónde |
| --- | --- | --- |
| Flutter, versión estable | Programar y compilar la app | https://docs.flutter.dev/get-started |
| Android Studio | Editor, emulador y herramientas de Android | https://developer.android.com/studio |
| Git | Descargar y subir el código | https://git-scm.com |
| Node.js | Necesario para las herramientas de Firebase | https://nodejs.org |
| Chrome | Probar la versión web | https://www.google.com/chrome |

Todos son gratuitos.

## Preparar el ordenador

1. Instala los programas de la tabla.
2. En Android Studio, abre Plugins e instala el de Flutter. Se instala también el de Dart.
3. Crea un emulador en Device Manager, con una imagen que incluya Google Play.
4. Abre una terminal y comprueba que todo está bien.

```
flutter doctor
```

Si aparece un aviso de licencias de Android, acéptalas así.

```
flutter doctor --android-licenses
```

## Descargar el proyecto

Necesitas que Julen te haya invitado al repositorio. Cambia tu-rama por la tuya, que está en el documento Comandos de Git del equipo.

```
git clone https://github.com/Julen301/nakama-app.git
cd nakama-app
git switch tu-rama
git pull origin develop
flutter pub get
```

> **Nota.** hasta que Julen junte el primer pull request, el repositorio no tiene código y la app no arranca. Es normal.

## La primera configuración, solo Julen

Se hace una vez. Después los demás solo tienen que descargar los cambios.

```
flutter create . --platforms=android,web
flutter pub get
npm install -g firebase-tools
firebase login
dart pub global activate flutterfire_cli
dart pub global run flutterfire_cli:flutterfire configure --project=veu-dam --platforms=android,web
```

Después hay que hacer cuatro cosas.

1. En android/app/build.gradle.kts, poner minSdk = 23.
2. En android/app/src/main/AndroidManifest.xml, añadir los permisos de internet y de micrófono, y las consultas de los servicios de voz.
3. Borrar test/widget_test.dart, que crea Flutter y no sirve para Nakama.
4. Arrancar la app, comprobar que abre y subirlo todo.

## Arrancar la app

1. Abre el emulador o conecta un móvil Android con la depuración USB activada.
2. Pulsa Run en Android Studio, o ejecuta este comando.

```
flutter run
```

Para probarla en el navegador, usa este otro.

```
flutter run -d chrome
```

Al guardar un archivo, los cambios se ven casi al momento. Si has añadido una librería o un permiso, para la app y vuelve a arrancarla.

## Antes de subir cambios

```
flutter analyze
flutter test
```

El primero tiene que terminar sin errores y el segundo con todas las pruebas correctas. Los pasos para subirlos están en Comandos de Git del equipo.

## Generar la versión de Android

```
flutter build apk --release
```

El archivo queda en build/app/outputs/flutter-apk/app-release.apk. Pásalo al móvil por Drive o por cable, ábrelo y acepta instalar aplicaciones de origen desconocido.

## Publicar la versión web

La primera vez hay que preparar Hosting.

```
flutter build web
firebase init hosting --project veu-dam
```

| Pregunta | Respuesta |
| --- | --- |
| Carpeta pública | build/web |
| Aplicación de una sola página | Sí |
| Publicar automáticamente con GitHub | No |
| Sobrescribir index.html | No |

Desde entonces, cada publicación son dos comandos.

```
flutter build web
firebase deploy --only hosting
```

> **Importante.** el enlace es público. Cualquiera puede crear una cuenta, aunque las reglas impiden que vea los perfiles de los demás.

## Problemas frecuentes

| Mensaje o problema | Solución |
| --- | --- |
| flutterfire no se reconoce | Usa dart pub global run flutterfire_cli:flutterfire |
| No existe firebase_options.dart | Falta la configuración de Firebase. Trae lo último de develop |
| Error en una línea de pubspec.yaml | Revisa comillas y espacios de esa línea. El sangrado importa |
| Versión mínima de Android | Comprueba minSdk = 23 |
| No tienes permiso para ver estos datos | Las reglas publicadas no son las del repositorio. Avisa a Julen |
| El micrófono no funciona en el emulador | Actívalo en los controles extendidos del emulador, apartado Microphone |
| Avisos amarillos de librerías al compilar | No impiden que funcione. Solo importan los errores |
| Nada funciona después de cambiar de rama | Ejecuta flutter clean y después flutter pub get |
