# Utilidades

Responsable: Julen. Revisa: una persona distinta en cada bloque: Evi, Manel y Aleix.

Funciones que solo calculan, sin pantallas ni internet. Por eso son las más fáciles de probar.

Esta carpeta está vacía a propósito. Lo que sigue es lo que hay que crear.

## Archivos

| Archivo | Qué hace |
| --- | --- |
| fechas.dart | De Evi. Convierte y escribe fechas |
| prediccion.dart | Las sugerencias que aprenden |
| frases.dart | De Aleix. Limpia la frase antes de buscar dibujos |

## Qué necesita

Nada.

## Cómo hacerlo

### Tarea 7 de Julen: Lógica de las sugerencias que aprenden

Días 7-12. Rama: feature/julen/sugerencias.

1. Lee las últimas 200 frases del perfil.
2. Cuenta qué palabra viene después de cada otra. Si coinciden las dos últimas palabras, pesa más.
3. Da el doble de valor a lo dicho a una hora parecida.
4. Escríbelo sin nada de pantalla, para que Aleix lo pueda probar con pruebas automáticas.

Terminada cuando: Con frases guardadas, propone la palabra que suele venir después.

### Tarea 5 de Evi: Mensajes de vacío, carga y error, y funciones de fechas

Días 1-3. Rama: feature/evi/base.

1. Haz tres mensajes que se puedan usar en cualquier pantalla: no hay nada todavía, cargando y algo ha fallado.
2. El de error se explica con palabras normales y lleva un botón para volver a intentarlo.
3. Escribe las funciones que convierten una fecha en texto y calculan el identificador del día.
4. Pruébalas con el cambio de mes y de año.

Terminada cuando: Los demás los usan en sus pantallas.

## Cómo se prueba

Casos del documento Casos de prueba: M05 y A01.
