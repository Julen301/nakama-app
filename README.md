# Nakama

Nakama es una aplicación de comunicación con pictogramas para personas que no pueden comunicarse hablando. Es el proyecto de segundo curso de DAM en iLERNA de Julen, Evi, Manel y Aleix, hecho con Flutter y Firebase.

Este repositorio empieza vacío a propósito. Solo tiene la estructura de carpetas, las normas del equipo y la configuración. Cada carpeta lleva un archivo LEEME.md que dice de quién es y qué va dentro, y el código lo escribe cada uno en su zona y en su rama.

## Qué hace cada uno

| Persona | Su parte |
| --- | --- |
| Julen | Firebase, modelos, cuentas, perfiles, sugerencias, modo sin conexión y publicación |
| Evi | Inicio, menú del perfil, agenda y emociones con sus datos, mensajes y fechas, panel, menú de juegos y el juego Parejas |
| Manel | Tema y componentes, entrada y registro, servicio de ARASAAC, comunicar, tableros con sus datos y el juego Encuentra |
| Aleix | Ajustes, notas con sus datos, servicios de voz, datos de ejemplo, hablar en pictogramas, ayudante y el juego Haz la frase |

## Ramas para empezar

| Persona | Rama del bloque 1 |
| --- | --- |
| Julen | feature/julen/setup |
| Evi | feature/evi/modelos-agenda |
| Manel | feature/manel/identidad-visual |
| Aleix | docs/aleix/negocio-y-pruebas y feature/aleix/ajustes-notas |

El resto de ramas las crea cada uno desde develop al empezar la tarea. Los nombres están en la hoja de seguimiento del Drive.

Todo se junta en develop mediante pull requests. La rama main solo se toca el día 18, con la versión v0.9, y el día 24, con la v1.0.

## Primer paso, solo Julen

Julen crea las carpetas de Android y web y conecta Firebase en su rama, y después lo junta con develop para que nadie más tenga que hacerlo.

```bash
flutter create . --platforms=android,web
flutter pub get
flutterfire configure --project=veu-dam --platforms=android,web
```

En android/app/build.gradle.kts hay que poner minSdk = 23, porque Firebase lo pide. También hay que borrar test/widget_test.dart, que lo crea Flutter y no sirve para Nakama, y añadir a android/app/src/main/AndroidManifest.xml los permisos de internet y de micrófono.

## El resto del equipo

```bash
git clone https://github.com/Julen301/nakama-app.git
cd nakama-app
git switch tu-rama
git pull origin develop
flutter pub get
```

## Dónde va cada cosa

```
lib/app            arranque, rutas y tema
lib/models         la forma de los datos
lib/repositories   lo único que lee y escribe en Firestore
lib/core           servicios y cálculos
lib/widgets        componentes que se repiten
lib/features       una carpeta por pantalla
test               pruebas automáticas
docs               guías y tareas
```

Abre el LEEME.md de la carpeta en la que vayas a trabajar. Dice qué archivos hay que crear, en qué orden y cuándo está terminado.

## Documentación

| Documento | Para qué sirve |
| --- | --- |
| [Normas de trabajo](CONTRIBUTING.md) | Ramas, commits y revisiones |
| [Guía de instalación](docs/GUIA_INSTALACION.md) | Preparar el ordenador y arrancar la app |
| [Guía de usuario](docs/GUIA_USUARIO.md) | Cómo se usa Nakama |
| [Guía de administrador](docs/GUIA_ADMINISTRADOR.md) | Mantener Firebase, publicar y resolver problemas |
| [Arquitectura y modelo de datos](docs/ARQUITECTURA.md) | Cómo está hecha la app y qué se guarda |
| [Plan de 24 días y reparto](docs/REPARTO.md) | Quién hace qué y cuándo |
| [Comandos de Git del equipo](docs/COMANDOS_GIT.md) | Los comandos de cada día |
| [Guía de diseño](docs/GUIA_DISENO.md) | Colores, estilo y accesibilidad |
| [Casos de prueba](docs/CASOS_DE_PRUEBA.md) | Las 40 pruebas. Los resultados se apuntan en el Drive |
| [Privacidad y protección de datos](docs/PRIVACIDAD.md) | Qué datos se guardan y quién los ve |
| [Nakama a coste cero](docs/COSTE_CERO.md) | Por qué todo es gratis |

Las tareas de cada uno, paso a paso: [Julen](docs/TAREAS_JULEN.md), [Evi](docs/TAREAS_EVI.md), [Manel](docs/TAREAS_MANEL.md) y [Aleix](docs/TAREAS_ALEIX.md).

Los mismos documentos están en el Drive del equipo, con portada. Si cambiáis uno, cambiad también el otro.

Los pictogramas son de Sergio Palao para ARASAAC (https://arasaac.org), propiedad del Gobierno de Aragón, con licencia Creative Commons BY-NC-SA.
