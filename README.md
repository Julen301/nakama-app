# Nakama

Soy Julen, estudiante de segundo de DAM en iLERNA, y Nakama es el proyecto que estoy haciendo con Evi, Manel y Aleix. Es una app para personas que no pueden comunicarse hablando: tocan dibujos, forman una frase y el móvil la dice en voz alta. La familia y los profesionales que las cuidan entran en el mismo perfil y lo preparan con ellas.

El nombre sale de One Piece, donde nakama son los compañeros de tripulación. Nos pareció que encajaba, porque la idea es que nadie se quede solo por no poder hablar.

La hacemos con Flutter y Firebase, y todo lo que usamos es gratis.

## Cómo está este repositorio

Lo he dejado vacío a propósito. Están las carpetas, las normas y la configuración, pero nada de código, porque cada uno escribe su parte. En cada carpeta he puesto un LEEME.md que explica de quién es, qué archivos van dentro y cuándo está terminada. Leedlo antes de empezar.

## Quién hace qué

| Persona | Su parte | Rama para empezar |
| --- | --- | --- |
| Julen | Firebase, modelos, cuentas, perfiles, sugerencias, modo sin conexión y publicación | feature/julen/setup |
| Evi | Inicio, menú del perfil, agenda y emociones con sus datos, mensajes y fechas, panel, menú de juegos y el juego Parejas | feature/evi/modelos-agenda |
| Manel | Tema y componentes, entrada y registro, servicio de ARASAAC, comunicar, tableros con sus datos y el juego Encuentra | feature/manel/identidad-visual |
| Aleix | Ajustes, notas con sus datos, servicios de voz, datos de ejemplo, hablar en pictogramas, ayudante y el juego Haz la frase | feature/aleix/ajustes-notas para el código y docs/aleix/negocio-y-pruebas para el estudio de mercado |

Las demás ramas las creáis vosotros desde develop cuando os toque la tarea. Los nombres están en la hoja de seguimiento del Drive.

Cuando acabéis algo, abrid un pull request a develop. En main no subáis nada: la toco yo el día 18, con la v0.9, y el día 24, con la v1.0.

## Lo primero lo hago yo

Antes de que la app os arranque tengo que crear las carpetas de Android y web y conectar Firebase. Lo hago en mi rama y luego lo junto con develop. Dejo aquí los comandos por si hay que repetirlo:

```bash
flutter create . --platforms=android,web
flutter pub get
flutterfire configure --project=veu-dam --platforms=android,web
```

Después quedan tres cosas a mano:

- Poner minSdk = 23 en android/app/build.gradle.kts, porque Firebase lo pide.
- Añadir los permisos de internet y de micrófono en android/app/src/main/AndroidManifest.xml.
- Borrar test/widget_test.dart, que lo crea Flutter y aquí no sirve.

## Para empezar vosotros

Cambiad tu-rama por la vuestra:

```bash
git clone https://github.com/Julen301/nakama-app.git
cd nakama-app
git switch tu-rama
git pull origin develop
flutter pub get
```

Hasta que yo junte mi primer pull request no hay código y la app no arranca. Es normal, podéis ir avanzando con vuestros archivos.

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

## Las guías

Vuestras tareas están explicadas paso a paso: [Julen](docs/TAREAS_JULEN.md), [Evi](docs/TAREAS_EVI.md), [Manel](docs/TAREAS_MANEL.md) y [Aleix](docs/TAREAS_ALEIX.md). El calendario completo está en el [plan de 24 días](docs/REPARTO.md).

Para programar necesitaréis la [guía de instalación](docs/GUIA_INSTALACION.md), las [normas de trabajo](CONTRIBUTING.md) y los [comandos de Git](docs/COMANDOS_GIT.md). Si no sabéis dónde se guarda un dato, mirad la [arquitectura](docs/ARQUITECTURA.md). Los colores están en la [guía de diseño](docs/GUIA_DISENO.md).

El resto es para cuando la app funcione:

- [Guía de usuario](docs/GUIA_USUARIO.md)
- [Guía de administrador](docs/GUIA_ADMINISTRADOR.md)
- [Casos de prueba](docs/CASOS_DE_PRUEBA.md), que son 40. Los resultados se apuntan en el Drive
- [Privacidad y protección de datos](docs/PRIVACIDAD.md)
- [Nakama a coste cero](docs/COSTE_CERO.md), con lo que usamos y por qué es gratis

En el Drive están los mismos documentos con portada. Si cambiáis uno, cambiad también el otro.

Si os atascáis más de media hora, preguntad en el grupo. Prefiero que me aviséis el mismo día a enterarme en la reunión del lunes.

## Pictogramas

Los pictogramas son de Sergio Palao para ARASAAC (https://arasaac.org), propiedad del Gobierno de Aragón, con licencia Creative Commons BY-NC-SA.
