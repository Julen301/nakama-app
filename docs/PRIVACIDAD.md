# Privacidad y protección de datos

Nakama guarda información sobre personas con discapacidad, muchas veces menores. Este documento dice qué datos se guardan, para qué, quién los ve y qué normas sigue el equipo para cuidarlos.

> **Importante.** es un documento de trabajo hecho por estudiantes, no un texto legal. Antes de que Nakama se use fuera de clase con datos reales, tiene que revisarlo un profesional de protección de datos.

## Por qué es un tema serio

Usar Nakama ya dice algo sobre la salud de una persona. Lo mismo pasa con sus emociones o con una nota que diga que ha tenido una crisis. El Reglamento General de Protección de Datos trata la información de salud como una categoría especial, con más protección que un nombre o un email.

## Qué datos se guardan

| Dato | Para qué | Quién lo ve |
| --- | --- | --- |
| Nombre, email y rol de la cuenta | Entrar y saber quién es | Esa persona. En las notas se ve su nombre |
| Nombre de la persona comunicadora | Distinguir los perfiles | Los cuidadores del perfil |
| Tableros y fotos | Comunicarse | Los cuidadores del perfil |
| Agenda | Seguir la rutina | Los cuidadores del perfil |
| Emociones y notas de cada una | Ver cómo está | Los cuidadores del perfil |
| Frases dichas con Nakama | Sugerencias y panel | Los cuidadores del perfil |
| Notas | Coordinarse | Los cuidadores del perfil |

Los administradores del proyecto en Firebase también pueden acceder a estos datos. Solo deben hacerlo para resolver un problema.

La contraseña la gestiona Firebase y el equipo no puede verla.

## Qué no se guarda

- Diagnósticos, tratamientos ni datos médicos. La app no los pide en ningún sitio.
- Grabaciones de voz. Nakama no guarda el audio, solo usa el texto para buscar los dibujos.
- Lo que se pregunta al ayudante. La conversación desaparece al cerrarla.
- La ubicación, los contactos o datos para publicidad.

## Con quién se comparten

| Servicio | Qué recibe | Para qué |
| --- | --- | --- |
| Firebase, de Google | Las cuentas y los datos de la app | Guardarlos y sincronizarlos |
| ARASAAC | Las palabras que se buscan, sin nombre ni cuenta | Devolver los dibujos |
| El servicio de voz del dispositivo | El audio mientras se dicta | Convertirlo en texto |

El reconocimiento de voz lo hace el sistema del móvil o el navegador, y puede enviar el audio a su fabricante. Quien no quiera usarlo puede escribir la frase.

La base de datos está en la región europea de Firestore llamada eur3.

## Por qué el ayudante no usa inteligencia artificial externa

Estudiamos usar Gemini, que tiene una versión gratuita. La descartamos por tres motivos que están en sus condiciones de uso: no permiten usarlo en apps dirigidas a menores de 18 años, en Europa obligan a la versión de pago, y en la gratuita otras personas pueden revisar lo que se escribe. Las condiciones están en https://ai.google.dev/gemini-api/terms.

El ayudante de Nakama funciona dentro del dispositivo, con respuestas escritas por nosotros.

## Medidas de seguridad

- Solo los cuidadores de un perfil pueden leerlo. Lo comprueba Firebase en sus servidores, no solo la app.
- Para entrar en un perfil hace falta un código que caduca en 48 horas.
- Nadie puede cambiarse el rol ni añadir a otra persona sin código.
- No hay publicidad ni herramientas para seguir al usuario.

## Normas para el equipo

1. Las pruebas se hacen con nombres inventados.
2. No se hacen capturas con datos de personas reales.
3. No se suben datos de usuarios al Drive ni a GitHub.
4. Las opiniones de las familias se recogen sin su nombre, salvo que den permiso por escrito.
5. Al acabar el proyecto se borran los datos de quienes no quieran seguir.

## Derechos de las personas

Cualquier persona, o quien la represente, puede pedir ver sus datos, corregirlos, llevárselos o borrarlos. El equipo contesta por escrito, como mucho en un mes. Los pasos para borrar están en la Guía de administrador.

## Permiso para participar en una prueba

Este texto se adapta y se firma antes de enseñar Nakama a una familia, si se van a usar datos reales o a guardar su opinión.

| Apartado | Texto |
| --- | --- |
| Quiénes somos | Un equipo de estudiantes de DAM de iLERNA que desarrolla Nakama, una app de comunicación con pictogramas |
| Qué pedimos | Probar la app durante (número) días y contarnos qué os parece |
| Qué datos se guardan | Los que escribáis en la app: un nombre, tableros, agenda, emociones y notas. Podéis usar un nombre inventado |
| Es voluntario | Podéis dejarlo cuando queráis, sin dar explicaciones |
| Qué haremos al terminar | Borrar los datos, salvo que nos pidáis conservarlos |
| Contacto | (nombre y email de la persona del equipo) |
| Firma | (nombre, fecha y firma de la persona adulta responsable) |

## Lo que falta antes de usarla fuera de clase

| Pendiente | Responsable |
| --- | --- |
| Borrar la cuenta y los datos desde la app | Julen |
| Política de privacidad pública, revisada por un profesional | Equipo |
| Decidir quién es legalmente responsable de los datos | Equipo |
| Estudiar los riesgos para menores y personas con discapacidad | Equipo, con ayuda externa |
| Permiso de los padres o tutores en el registro | Julen y Manel |
| Copias de seguridad | Julen |
