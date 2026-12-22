# Arranque de la app

Responsable: Julen. Revisa: una persona distinta en cada bloque: Evi, Manel y Aleix.

Une todas las piezas: arranca Firebase, aplica el tema y decide qué pantalla se abre.

Esta carpeta está vacía a propósito. Lo que sigue es lo que hay que crear.

## Archivos

| Archivo | Qué hace |
| --- | --- |
| app.dart | El componente principal, con el tema y las rutas |
| routes/app_router.dart | Todas las rutas. Si no hay sesión, manda a la entrada |
| constants/app_constants.dart | Textos, límites y direcciones que usan varias pantallas |

## Qué necesita

El tema de Manel y los repositorios.

## Cómo hacerlo

### Tarea 3 de Julen: Constantes y modelos: usuario, perfil, pictograma, tablero, agenda, emoción, registro y nota

Días 2. Rama: feature/julen/setup.

1. Escribe las constantes con los nombres de las colecciones de Firestore.
2. Crea un archivo por modelo con sus campos, el método fromMap para leer y toMap para guardar.
3. Añade copyWith en los que se editan, como tablero y paso de agenda.
4. Avisa por el grupo cuando esté en develop, porque todos lo esperan.

Terminada cuando: Los modelos se convierten desde y hacia Firestore.

### Tarea 4 de Julen: Router con todas las rutas y pantallas provisionales

Días 3. Rama: feature/julen/setup.

1. Define una ruta por pantalla con go_router.
2. Haz que sin sesión se vaya a la entrada y con sesión al inicio.
3. Pon en cada ruta una pantalla provisional con su nombre y el de su responsable.

Terminada cuando: Se llega a todas las pantallas, aunque estén vacías.

## Cómo se prueba

Casos del documento Casos de prueba: G01 a G05.
