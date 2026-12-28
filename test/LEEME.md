# Pruebas automáticas

Aleix

Comprueban solas que la lógica funciona. Se ejecutan con flutter test antes de cada pull request.

## Archivos

| Archivo | Qué hace |
| --- | --- |
| prediccion_test.dart | Las sugerencias |
| juegos_test.dart | Las reglas de los juegos |
| ayuda_test.dart | El buscador del ayudante |
| frases_test.dart | La limpieza de frases |
| fechas_test.dart | Las fechas |
| modelos_test.dart | Convertir desde y hacia Firestore |

## Qué necesita

Solo la lógica. No necesitan móvil ni internet.

## Cómo hacerlo

### Quince pruebas automáticas de la lógica

Días 13-18. Rama: test/aleix/automaticas.

1. Prueba lo que no necesita pantalla ni internet.
2. Cada prueba comprueba una sola cosa y su nombre dice cuál.
3. Ejecuta flutter test antes de cada pull request.

Terminada cuando: flutter test pasa entero.

## Cómo se prueba

Todas en verde.
