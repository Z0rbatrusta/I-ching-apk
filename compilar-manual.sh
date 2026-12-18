#!/bin/bash
# Compilación manual sin Gradle, solo con herramientas libres del SDK.
set -e
cd "$(dirname "$0")"
SDK="${ANDROID_SDK_ROOT:-${ANDROID_HOME:-}}"
[ -z "$SDK" ] && [ -d "$HOME/workspace/android-sdk" ] && SDK="$HOME/workspace/android-sdk"
[ -z "$SDK" ] && [ -d "$HOME/Android/Sdk" ] && SDK="$HOME/Android/Sdk"
[ -z "$SDK" ] && { echo "No encuentro el SDK de Android. Define ANDROID_SDK_ROOT."; exit 1; }
BT=$(ls -d "$SDK"/build-tools/*/ | sort -V | tail -1)
AJ="$SDK/platforms/android-34/android.jar"
rm -rf build && mkdir -p build/compiled build/gen build/classes build/dex
"$BT/aapt2" compile --dir app/src/main/res -o build/compiled/res.zip
"$BT/aapt2" link -o build/unsigned.apk -I "$AJ" \
  --manifest app/src/main/AndroidManifest.xml \
  --rename-manifest-package com.elalquimista.iching \
  --version-code 4 --version-name 1.3 \
  -A app/src/main/assets --java build/gen build/compiled/res.zip
javac -parameters -source 8 -target 8 -bootclasspath "$AJ" -d build/classes \
  $(find app/src/main/java build/gen -name '*.java')
"$BT/d8" --min-api 24 --lib "$AJ" --output build/dex $(find build/classes -name '*.class')
(cd build && zip -q unsigned.apk -j dex/classes.dex)
"$BT/zipalign" -f 4 build/unsigned.apk build/aligned.apk
if [ ! -f build/prueba.keystore ]; then
  keytool -genkeypair -keystore build/prueba.keystore -alias prueba \
    -keyalg RSA -keysize 2048 -validity 3650 \
    -storepass prueba123 -keypass prueba123 \
    -dname "CN=Prueba, O=Prueba, C=ES" >/dev/null 2>&1
fi
"$BT/apksigner" sign --ks build/prueba.keystore \
  --ks-pass pass:prueba123 --key-pass pass:prueba123 \
  --out build/I-Ching.apk build/aligned.apk
echo "APK de prueba: build/I-Ching.apk"
