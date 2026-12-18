# Cómo publicar esta app en F-Droid (pasos para Dani)

Esta carpeta es el repositorio completo y libre de la app. F-Droid no acepta
que subas la APK hecha: compila la app desde el código fuente público. Por
eso hay que subir primero el código a GitHub o GitLab.

> Importante: esta edición lleva textos originales libres. Tu versión
> personal con los textos de Wilhelm no se sube a ningún sitio público.

## 1. Crea tu cuenta y el repositorio

1. Crea una cuenta gratuita en GitHub (github.com) o GitLab (gitlab.com),
   si no tienes. GitLab es la casa de F-Droid; cualquiera de los dos vale.
2. Crea un repositorio público nuevo llamado `iching`, sin README ni
   licencia automáticos (ya van dentro).
3. Sube todo el contenido de esta carpeta al repositorio. Si no usas git en
   el ordenador, en la web del repo puedes arrastrar los archivos con
   «Upload files» / «Subir archivos», manteniendo las carpetas.
4. Crea una etiqueta (tag) llamada `v1.3` sobre esa versión. En GitHub:
   Releases → Create a new release → tag `v1.3`. En GitLab: Repository →
   Tags → New tag.

## 2. Ajusta los datos de ejemplo

En `metadata/com.elalquimista.iching.yml` sustituye:

- `TU-USUARIO` por tu usuario de GitHub/GitLab.
- `TU-CORREO@ejemplo.com` por un correo tuyo de contacto.

## 3. Pide la inclusión en F-Droid

Tienes dos vías; la segunda es más rápida:

**Vía A — Solicitud sencilla (sin tocar código de F-Droid):**
Abre una incidencia en el rastreador de solicitudes de empaquetado:
https://gitlab.com/fdroid/rfp/-/issues — título «I Ching» y en el texto pega
la URL de tu repositorio, la licencia (GPL-3.0) y que es una app del I Ching
sin internet ni rastreadores. Un voluntario la empaquetará cuando pueda;
puede tardar semanas o meses.

**Vía B — Merge request tú mismo (más rápido):**
1. Crea cuenta en GitLab si elegiste GitHub antes (F-Droid vive en GitLab).
2. Haz un fork de https://gitlab.com/fdroid/fdroiddata
3. Añade el archivo `metadata/com.elalquimista.iching.yml` de esta carpeta
   (con tus datos ya sustituidos) a la carpeta `metadata/` del fork.
4. Abre un merge request contra fdroiddata. Los revisores comprueban que
   compila y que cumple la política de inclusión; responde a lo que pidan.

Opcional pero recomendado: añade 2-4 capturas reales de la app en tu móvil
en `fastlane/metadata/android/es-ES/images/phoneScreenshots/`
(`1.png`, `2.png`…). F-Droid las mostrará en la ficha.

## 4. Después de publicada

- Cada versión nueva: sube el código, crea una etiqueta nueva (`v1.4`, …) y
  actualiza `versionCode`/`versionName` en `app/build.gradle` y el changelog
  en `fastlane/metadata/android/es-ES/changelogs/`. Con `AutoUpdateMode:
  Version` y etiquetas, F-Droid detecta las versiones nuevas casi solo.
- Donaciones: F-Droid no vende apps, pero puedes añadir un enlace de
  donación (Ko-fi, Liberapay…) en tu perfil y en el README. Si quieres que
  salga en la ficha de F-Droid, se añade el campo `Donate:` en el YAML.

## Requisitos que ya cumple esta app

- Código libre GPL-3.0, compilable con Gradle y herramientas libres.
- Sin dependencias privativas: nada de Google Play Services, Firebase,
  AdMob ni rastreadores.
- Sin permiso de internet.
- Textos originales libres (no reproducen traducciones protegidas).
- Metadatos fastlane en español con icono, descripción y changelog.
