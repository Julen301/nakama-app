# Nakama a coste cero

La regla del equipo es sencilla. No se paga nada y no se introduce ninguna tarjeta en ningún servicio. Antes de añadir una librería, un servicio o un recurso nuevo, comprobad que es gratuito y apuntadlo en este documento.

## Decisiones que hemos tomado por esta regla

| Tema | Qué hemos decidido | Por qué |
| --- | --- | --- |
| Firebase | Usamos el plan Spark, que es el gratuito, y nunca pasamos al plan Blaze | Blaze pide asociar una tarjeta de crédito |
| Firebase Storage | No lo usamos. Las fotos van comprimidas dentro de Firestore | Desde 2024 Storage exige el plan Blaze |
| Cloud Functions | No las usamos. Toda la lógica va dentro de la aplicación | También exigen el plan Blaze |
| Voces grabadas por la familia | Descartadas | Habría que guardar audios y eso necesita Storage |
| Voz y reconocimiento de voz | Usamos los del propio móvil, con flutter_tts y speech_to_text | Son gratuitos y no dependen de ningún servicio externo |
| Pictogramas | API de ARASAAC | Es gratuita, con la condición de citar siempre su origen |
| Publicación en Android | Instalamos el archivo APK a mano, sin pasar por Google Play | La cuenta de desarrollador de Google Play es de pago |
| Publicación web | Firebase Hosting | Está incluido en el plan gratuito |
| Publicación en iPhone | Usamos la versión web, sin pasar por la App Store | La cuenta de desarrollador de Apple es de pago |
| Inteligencia artificial del ayudante | No la usamos. Las respuestas las escribimos nosotros | Las gratuitas no permiten menores o usan lo que se escribe |
| Copias de seguridad automáticas | No las hay | También exigen el plan Blaze |

## Herramientas que usamos

| Para qué | Herramienta |
| --- | --- |
| Programar | Flutter con Android Studio o Visual Studio Code |
| Guardar el código y organizar tareas | GitHub, con un repositorio privado y GitHub Projects |
| Base de datos e inicio de sesión | Firebase en el plan Spark, con Authentication, Cloud Firestore, Cloud Messaging y Hosting |
| Diseño | Figma en su plan gratuito y Google Fonts |
| Diagramas | draw.io, también llamado diagrams.net |
| Vídeo | OBS Studio para grabar la pantalla y DaVinci Resolve o CapCut para montarlo |
| Música del vídeo | La biblioteca de audio de YouTube, eligiendo pistas que no pidan citar al autor |
| Diapositivas | Google Slides o Canva en su plan gratuito |

## La licencia de ARASAAC

Los pictogramas de ARASAAC tienen una licencia Creative Commons de tipo BY-NC-SA. Se pueden usar gratis siempre que se cite el origen, pero no para ganar dinero con ellos. Por eso, en el plan de negocio para el premio Emprèn, presentamos Nakama como un proyecto social gratuito. Si alguien propone una forma de conseguir ingresos, antes hay que comprobar que es compatible con las condiciones de ARASAAC.

Si algún día se quiere cobrar, hay dos caminos: pedir permiso por escrito a ARASAAC o usar otra colección cuya licencia permita el uso comercial, como Mulberry, que tiene licencia CC BY-SA.

## Los límites del plan gratuito

El plan Spark tiene un número máximo de lecturas y escrituras en Firestore al día. Para un proyecto de clase sobra, pero conviene tener cuidado con tres cosas.

No hagáis bucles que lean o escriban en la base de datos sin parar.

Aprovechad la caché, que ya tienen preparada ArasaacService y FotoRepository.

Si la consola de Firebase avisa de que nos acercamos al límite, avisad por el grupo.

Las cifras exactas de cada límite están en la página de precios de Firebase, firebase.google.com/pricing.
