# I Ching — Libro de las Mutaciones

App de Android libre y sin internet para consultar el I Ching, el Libro de
las Mutaciones. Hecha por **El Alquimista Informático**
([YouTube](https://youtube.com/@elalquimistainformatico)).

## Funciones

- Consulta con el método de las tres monedas, con la pregunta guardada.
- Hexagrama principal y mutado, con juicio e imagen.
- Lectura tradicional: solo se leen las líneas que mutan (las 6 y las 9 del
  hexagrama principal), con un comentario breve de cada una. Las líneas del
  hexagrama mutado no se leen.
- Biblioteca de los 64 hexagramas con buscador por nombre o número: juicio,
  imagen y las seis líneas con su comentario.
- Consulta manual: introduce las líneas a mano (6/7/8/9) si tiras monedas
  físicas.
- Hexagrama del día y recordatorio diario opcional.
- Historial de consultas, con exportar e importar.
- Compartir y copiar la lectura.

## Privacidad

La app no pide permiso de internet, no lleva anuncios ni rastreadores y no
usa Google Play Services, Firebase ni AdMob. Los únicos permisos son
`POST_NOTIFICATIONS` (solo si activas el recordatorio diario) y
`RECEIVE_BOOT_COMPLETED` (para reprogramar ese recordatorio tras reiniciar).
Todo queda guardado en tu móvil.

## Sobre los textos de esta edición

Los textos de juicio, imagen, líneas y comentarios de esta edición pública
son **resúmenes originales en español escritos para esta app**, basados en el
sentido general del I Ching clásico, que es una obra de dominio público. No
reproducen ninguna traducción moderna protegida por derechos de autor.

> Nota: existe una versión personal anterior con textos de una traducción
> comercial. Esa versión es solo para uso privado y **no se publica**; la
> edición publicable en F-Droid, GitHub o GitLab es esta, con textos libres.

## Cómo compilar

Requisitos: JDK 17 y el SDK de Android (plataforma 34).

Con Gradle (lo que usa F-Droid):

```bash
./gradlew assembleRelease
```

El APK sin firmar queda en `app/build/outputs/apk/release/`.

### Compilación manual sin Gradle (alternativa)

Con las herramientas del SDK (`aapt2`, `d8`, `zipalign`, `apksigner`) y un
JDK, desde la raíz del repo:

```bash
bash compilar-manual.sh
```

El script usa las variables `ANDROID_SDK_ROOT` o `ANDROID_HOME` si están
definidas; si no, busca el SDK en `~/workspace/android-sdk` y en
`~/Android/Sdk`. Genera `build/I-Ching.apk` firmado con una clave de prueba
que crea al vuelo (no uses esa clave para publicar).

## Licencia

Código y textos de esta edición: **GNU General Public License v3.0**
(ver [LICENSE](LICENSE)).

## Autor

El Alquimista Informático — esoterismo, hermetismo, cábala y alquimia en
castellano: https://youtube.com/@elalquimistainformatico
