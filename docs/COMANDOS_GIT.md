# Comandos de Git del equipo

Esta guía reúne los comandos de Git que cada uno va a usar durante el proyecto, en el orden en que los va a necesitar. No hace falta saber más para trabajar bien. Las normas de por qué se hace así están en el documento Normas de trabajo en GitHub.

El repositorio es https://github.com/Julen301/nakama-app

## Lo que se hace una sola vez

Lo primero es decirle a Git quién eres, para que tus commits salgan con tu nombre. Después se descarga el proyecto y te cambias a tu rama.

```
git config --global user.name "Tu Nombre"
git config --global user.email "tu-email@ejemplo.com"
git clone https://github.com/Julen301/nakama-app.git
cd nakama-app
git switch tu-rama
```

Las ramas del primer bloque son estas.

| Persona | Rama |
| --- | --- |
| Julen | feature/julen/setup |
| Evi | feature/evi/modelos-agenda |
| Manel | feature/manel/identidad-visual |
| Aleix | feature/aleix/ajustes-notas para el código y docs/aleix/negocio-y-pruebas para el estudio de mercado |

## Cada día, antes de empezar

Te pones en tu rama, descargas lo último que hay en ella y traes también lo que los demás ya han juntado en develop. Así trabajas siempre sobre la versión más reciente y evitas conflictos grandes al final.

```
git switch tu-rama
git pull
git pull origin develop
```

## Mientras trabajas

git status te dice qué archivos has cambiado y git diff te enseña los cambios línea a línea. Cuando tengas algo que funciona, lo guardas con un commit y lo subes a GitHub.

```
git status
git diff
git add -A
git commit -m "feat(agenda): crear pantalla de agenda"
git push
```

El mensaje del commit sigue el formato tipo, ámbito entre paréntesis y una frase corta. Los tipos son feat, fix, ui, test, docs y chore. Sube tus cambios al menos una vez cada día que trabajes.

## Cuando terminas una tarea

Antes de pedir que revisen tu trabajo, traes lo último de develop, compruebas que el código no tiene errores y lo subes.

```
git pull origin develop
flutter analyze
git push
```

Después, en la web de GitHub, entras en Pull requests y pulsas New pull request. Eliges develop como base y tu rama como la que se compara, rellenas la plantilla y asignas a tu revisor. Cuando te lo aprueben, pulsas Merge.

## Para empezar la siguiente tarea

Cada tarea nueva va en una rama nueva que sale de develop. El nombre sigue el formato feature, tu nombre y la tarea, separados por barras.

```
git switch develop
git pull
git switch -c feature/tu-nombre/tu-tarea
git push -u origin feature/tu-nombre/tu-tarea
```

## Si algo sale mal

| Comando | Para qué sirve |
| --- | --- |
| git branch | Ver en qué rama estás |
| git log --oneline -10 | Ver los diez últimos commits |
| git restore archivo | Deshacer los cambios de un archivo que todavía no has guardado con commit |
| git stash | Apartar los cambios que tienes a medias |
| git stash pop | Recuperar los cambios que habías apartado |
| git commit --amend -m "mensaje" | Corregir el mensaje del último commit, solo si todavía no lo has subido |

Un conflicto aparece cuando tú y otra persona habéis cambiado las mismas líneas. Git marca la zona en el archivo con unas líneas de símbolos menor que, igual y mayor que. Abre el archivo, deja solo el código correcto, borra esas marcas y termina con git add -A, git commit y git push. Si el archivo con conflicto no es de tu zona, no lo toques y avisa a su responsable.

## Lo que no se hace nunca

No se sube nada directamente a main ni a develop.

No se usa git push --force.

No se hacen commits en la rama de otro compañero.

No se suben contraseñas ni claves.

## Solo para Julen, el día 18 y el día 24

Para cerrar un hito se junta develop con main y se marca la versión. El día 18 es la v0.9 y el día 24 la v1.0.

```
git switch main
git pull
git merge develop
git tag v0.9
git push
git push origin --tags
```
