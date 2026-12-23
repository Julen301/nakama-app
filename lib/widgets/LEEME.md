# Componentes comunes

Responsable: Manel. Revisa: Aleix.

Piezas que se repiten en muchas pantallas. Antes de crear un botón nuevo, mirad si ya está aquí.

Esta carpeta está vacía a propósito. Lo que sigue es lo que hay que crear.

## Archivos

| Archivo | Qué hace |
| --- | --- |
| fondo_app.dart | El degradado de fondo |
| boton_grande.dart | Botón de 64 píxeles o más |
| picto_card.dart | Tarjeta con dibujo y texto |
| buscador_pictogramas.dart | Buscar un dibujo en ARASAAC |
| dialogos.dart | Avisos y confirmaciones |
| estados.dart | De Evi. Mensajes de vacío, de carga y de error |

## Qué necesita

El tema y el servicio de ARASAAC.

## Cómo hacerlo

### Tarea 2 de Manel: Componentes comunes: tarjeta de pictograma, buscador, botón grande y diálogos

Días 3-6. Rama: feature/manel/identidad-visual.

1. La tarjeta de pictograma enseña la imagen de ARASAAC, una foto propia o, si no hay, el texto.
2. El buscador pide una palabra y devuelve el dibujo elegido.
3. El botón grande y los diálogos tienen el mismo aspecto en toda la app.

Terminada cuando: Los demás los usan en sus pantallas.

### Tarea 5 de Evi: Mensajes de vacío, carga y error, y funciones de fechas

Días 1-3. Rama: feature/evi/base.

1. Haz tres mensajes que se puedan usar en cualquier pantalla: no hay nada todavía, cargando y algo ha fallado.
2. El de error se explica con palabras normales y lleva un botón para volver a intentarlo.
3. Escribe las funciones que convierten una fecha en texto y calculan el identificador del día.
4. Pruébalas con el cambio de mes y de año.

Terminada cuando: Los demás los usan en sus pantallas.

## Cómo se prueba

Casos del documento Casos de prueba: M01 y M02.
