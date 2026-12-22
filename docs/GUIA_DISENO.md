# Guía de diseño

Este documento explica qué hay que diseñar, para quién y con qué reglas. Las personas que van a usar Nakama pueden tener dificultades de movimiento, de vista o de atención, así que cada decisión de diseño tiene que pensar primero en ellas.

## Qué hay que entregar

Un logo de Nakama en tres versiones, a color, en blanco y negro, y como icono de la aplicación de 512 por 512 píxeles.

Una paleta de colores con el contraste comprobado. El texto tiene que cumplir como mínimo el nivel AA, que equivale a una relación de 4,5 a 1 entre el color del texto y el del fondo.

Una tipografía de Google Fonts, gratuita, que se lea bien y tenga las letras redondeadas.

Las pantallas principales en Figma: entrada, registro, inicio, menú del perfil, comunicar, editor de tableros, agenda, emociones, juegos y panel.

Los componentes que se repiten en toda la aplicación, como el botón grande, la tarjeta de pictograma, la barra de frase y los mensajes de lista vacía, de carga y de error.

Las capturas exportadas, guardadas en esta carpeta.

## Reglas de accesibilidad

Los botones principales de la pantalla del comunicador miden como mínimo 64 píxeles, para que se puedan pulsar aunque cueste controlar el dedo.

El texto de la pantalla del comunicador tiene un tamaño de 18 píxeles o más.

La pantalla del comunicador no lleva menús ni nada que distraiga. Solo los pictogramas, la frase y los botones para hablar y borrar.

Nunca se transmite una información solo con el color. Siempre va acompañado de un icono o de un texto, porque hay personas que no distinguen bien algunos colores.

Hay un modo de alto contraste que se activa desde los ajustes.

## Estilo

Buscamos un estilo alegre, cercano y claro. Los fondos llevan un degradado suave de rosa a lila y menta, y cada función tiene su propio color, para reconocerla sin leer. Las esquinas van redondeadas.

En la pantalla de Comunicar el color se queda en los bordes y en los botones. Los pictogramas van siempre sobre blanco.

## Colores de partida

Manel puede cambiarlos al cerrar la paleta. El texto de cada color es el que cumple el contraste.

| Color | Código | Se usa en | Texto encima |
| --- | --- | --- | --- |
| Violeta | 6A4CE0 | Barra superior y Comunicar | Blanco |
| Coral | FF6F59 | Botón Hablar y Tableros | Oscuro |
| Turquesa | 0FA3A3 | Agenda | Oscuro |
| Rosa | E84393 | Hablar en pictogramas | Oscuro |
| Amarillo | FFC23C | Cómo me siento | Oscuro |
| Azul | 2F80ED | Notas | Oscuro |
| Verde | 27AE60 | Panel | Oscuro |
| Naranja | F2994A | Ajustes | Oscuro |
| Ciruela | 9B2FAE | Juegos | Blanco |
| Tinta | 1B1330 | Texto oscuro | No se aplica |

Los pictogramas de ARASAAC son lo más importante de la pantalla y el diseño tiene que dejarles sitio. Fondos limpios, pocos adornos y mucho espacio entre elementos.

## Herramientas

Todas son gratuitas. Figma en su plan gratuito para las pantallas, Google Fonts para la tipografía y el comprobador de contraste de WebAIM para revisar los colores.

## Comportamiento en los juegos

Nada parpadea ni hace ruidos fuertes de repente, porque a muchas personas con autismo les resulta molesto. Los aciertos se celebran con una estrella y la voz. Los fallos no quitan nada.

## Lista para dar una pantalla por buena

- Se entiende para qué sirve en tres segundos.
- El texto cumple el contraste de 4,5 a 1.
- Los botones principales miden 64 píxeles o más.
- Tiene mensaje de vacío, de carga y de error.
- Se ve bien en un móvil pequeño y en una tableta.
