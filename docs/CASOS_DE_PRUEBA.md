# Casos de prueba

Aquí se apuntan las pruebas de Nakama. Hay 40 casos: diez generales y diez de la parte de cada uno. Cada caso se hace dos veces, en Android y en web, y se escribe lo que ha pasado de verdad. Si algo falla, se dice: las pruebas sirven para encontrar los fallos antes que el jurado.

## Cómo se hace una prueba

1. Prepara la app con la última versión de develop y un perfil con nombre inventado.
2. Sigue los pasos del caso tal como están escritos.
3. Compara lo que ves con el resultado esperado.
4. Escribe el resultado en la columna de Android o de Web.
5. Guarda una captura en esta carpeta, con el código del caso como nombre, por ejemplo E04 Android.

| Qué escribir | Cuándo |
| --- | --- |
| Correcto | Hace exactamente lo esperado |
| Con problemas | Funciona, pero hay algo raro. Explícalo en las notas |
| Falla | No hace lo esperado. Abre un issue en GitHub y apunta su número |

## Cuándo se hacen

Los casos generales, cada vez que se cierra un bloque. Los de cada parte, en el bloque 3, entre los días 13 y 18. Después de corregir un fallo, se repite ese caso.

## General, cuentas y seguridad

Los hace Julen.

| Caso | Qué hay que hacer | Resultado esperado | Android | Web | Notas |
| --- | --- | --- | --- | --- | --- |
| G01 | Crear cuenta de familia con un email nuevo | Entra en el inicio y saluda por su nombre |  |  |  |
| G02 | Crear cuenta con un email ya usado | Avisa de que ya existe una cuenta |  |  |  |
| G03 | Entrar con la contraseña equivocada | Avisa del error y no entra |  |  |  |
| G04 | Cerrar sesión y entrar con otra cuenta | No queda nada de la cuenta anterior |  |  |  |
| G05 | Abrir un perfil con una cuenta que no es cuidadora | No se ven los datos |  |  |  |
| G06 | Unirse con un código correcto | El perfil aparece en el inicio |  |  |  |
| G07 | Unirse con un código inventado y con uno de más de 48 horas | Un aviso distinto en cada caso y no entra |  |  |  |
| G08 | Cambiar un tablero en un móvil con el perfil abierto en otro | El cambio aparece en unos segundos |  |  |  |
| G09 | Poner modo avión, decir una frase y marcar la agenda. Quitar el modo avión | Funciona sin conexión y se sincroniza después |  |  |  |
| G10 | Abrir la versión web en un iPhone | Se ven los dibujos y la voz suena tras tocar la pantalla |  |  |  |

## Inicio, agenda, emociones y panel

Los hace Evi.

| Caso | Qué hay que hacer | Resultado esperado | Android | Web | Notas |
| --- | --- | --- | --- | --- | --- |
| E01 | Entrar sin tener perfiles | Explica qué hacer, sin pantalla en blanco |  |  |  |
| E02 | Crear un perfil | Se abre su menú |  |  |  |
| E03 | Invitar a alguien desde el menú | Sale un código de 6 caracteres que se puede copiar |  |  |  |
| E04 | Añadir tres pasos a la agenda en desorden | Se ordenan solos por la hora |  |  |  |
| E05 | Marcar el primer paso como hecho | Nakama lo dice y se destaca el siguiente |  |  |  |
| E06 | Cambiar la hora de un paso y quitar otro | Los dos cambios se guardan |  |  |  |
| E07 | Pasar al día siguiente y volver | Cada día enseña su agenda |  |  |  |
| E08 | Guardar una emoción con nota y otra sin nota | Las dos salen en el historial |  |  |  |
| E09 | Abrir el panel después de decir cinco frases | La gráfica de hoy marca cinco |  |  |  |
| E10 | Terminar una partida de Parejas en cada nivel | Sale la pantalla final las tres veces |  |  |  |

## Entrada, comunicar y tableros

Los hace Manel.

| Caso | Qué hay que hacer | Resultado esperado | Android | Web | Notas |
| --- | --- | --- | --- | --- | --- |
| M01 | Abrir la app en un móvil pequeño y en una tableta | Nada se corta ni se monta |  |  |  |
| M02 | Leer los textos sobre todos los colores | Se leen bien, con contraste de 4,5 a 1 o más |  |  |  |
| M03 | Formar una frase de tres dibujos y pulsar Hablar | Se oye entera y en orden |  |  |  |
| M04 | Borrar el último dibujo y después todos | La frase queda como se espera |  |  |  |
| M05 | Decir varias veces la misma frase y empezarla de nuevo | Aparece la sugerencia correcta |  |  |  |
| M06 | Pulsar Sí, No, Ayuda y Para | Cada uno se oye con un toque |  |  |  |
| M07 | Crear un tablero y añadir un pictograma de ARASAAC | Aparece en Comunicar |  |  |  |
| M08 | Añadir una foto de la galería y otra de la cámara | Se ven y dicen su texto |  |  |  |
| M09 | Mover, renombrar y quitar un dibujo | Los tres cambios se guardan |  |  |  |
| M10 | Fallar a propósito en Encuentra | Dice qué era y deja seguir, sin perder estrellas |  |  |  |

## Voz, notas, ajustes y ayudante

Los hace Aleix.

| Caso | Qué hay que hacer | Resultado esperado | Android | Web | Notas |
| --- | --- | --- | --- | --- | --- |
| A01 | Decir quiero comer una manzana en Hablar en pictogramas | Salen quiero, comer y manzana |  |  |  |
| A02 | Negar el permiso del micrófono | Explica qué pasa y deja escribir |  |  |  |
| A03 | Corregir el texto y convertir otra vez | Los dibujos cambian |  |  |  |
| A04 | Escribir una nota en un móvil | Aparece en el otro con el nombre |  |  |  |
| A05 | Cambiar el tamaño de los dibujos | Se nota en Comunicar, también en otro móvil |  |  |  |
| A06 | Activar el alto contraste y cambiar la velocidad | Los dos cambios se notan en Comunicar |  |  |  |
| A07 | Crear ejemplos en un perfil vacío | Salen tres tableros y la agenda de hoy |  |  |  |
| A08 | Preguntar al ayudante cómo invito a mi hermana | Lo explica y ofrece ir al perfil |  |  |  |
| A09 | Preguntar al ayudante por una medicina y por la liga | Deriva al médico en la primera y dice que no lo sabe en la segunda |  |  |  |
| A10 | Terminar una partida de Haz la frase | Usa frases de la persona y sale la pantalla final |  |  |  |

## Accesibilidad

Cada uno lo comprueba en sus pantallas.

| Comprobación | Cómo |
| --- | --- |
| Los botones dicen su nombre | Activa TalkBack y recorre la pantalla con el dedo |
| El texto grande no rompe nada | Pon la letra del móvil al máximo |
| No depende solo del color | Mírala con la pantalla en blanco y negro |
| Se puede pulsar con dificultad | Los botones principales miden 64 píxeles o más |

## Resumen para la memoria

| Grupo | Correctos | Con problemas | Fallan | Corregidos |
| --- | --- | --- | --- | --- |
| Generales |  |  |  |  |
| Evi |  |  |  |  |
| Manel |  |  |  |  |
| Aleix |  |  |  |  |
