# Servicios

Responsable: Julen. Revisa: una persona distinta en cada bloque: Evi, Manel y Aleix.

Aquí se habla con lo que está fuera de la app: Firebase, los pictogramas de ARASAAC y la voz.

Esta carpeta está vacía a propósito. Lo que sigue es lo que hay que crear.

## Archivos

| Archivo | Qué hace |
| --- | --- |
| firebase_providers.dart | Acceso a Auth y a Firestore |
| arasaac_service.dart | Busca pictogramas y da la dirección de cada imagen |
| tts_service.dart | Lee en voz alta |
| voz_service.dart | Escucha y devuelve texto |
| datos_ejemplo.dart | De Aleix. Crea los tableros y la agenda de ejemplo |

## Qué necesita

Los paquetes http, flutter_tts y speech_to_text.

## Cómo hacerlo

### Tarea 6 de Julen: Servicios de ARASAAC y de voz (leer y escuchar)

Días 4. Rama: feature/julen/servicios.

1. ArasaacService busca una palabra y guarda el resultado en memoria para no repetir la petición.
2. TtsService lee un texto en español con la velocidad del perfil. En la web la velocidad normal es 1,0 y en el móvil 0,5.
3. VozService escucha por el micrófono y devuelve el texto.

Terminada cuando: Buscar agua devuelve pictogramas y el móvil dice una frase.

### Tarea 3 de Aleix: Tableros y agenda de ejemplo con un botón

Días 5-6. Rama: feature/aleix/ejemplos.

1. Prepara tres tableros: Básico, Comida y Cómo estoy.
2. Añade una agenda de siete pasos para hoy.
3. Si no hay internet, el dibujo se queda con su texto y no falla.

Terminada cuando: Un perfil nuevo queda listo para usar en unos segundos.

## Cómo se prueba

Casos del documento Casos de prueba: A01, A02 y A07.
