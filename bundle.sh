#!/bin/bash
# Собирает "Квартиры Брянск.app" из готового бинарника. Запускать на Mac после cargo build --release.
set -e
APP="Квартиры Брянск.app"
rm -rf "$APP" icon.iconset
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources" icon.iconset
cp target/release/avito-bryansk "$APP/Contents/MacOS/AvitoBryansk"
cp Info.plist "$APP/Contents/"
for s in 16 32 128 256 512; do
  sips -z $s $s assets/icon.png --out icon.iconset/icon_${s}x${s}.png >/dev/null
  sips -z $((s*2)) $((s*2)) assets/icon.png --out icon.iconset/icon_${s}x${s}@2x.png >/dev/null
done
iconutil -c icns icon.iconset -o "$APP/Contents/Resources/AppIcon.icns"
rm -rf icon.iconset
codesign --force --deep -s - "$APP"
echo "Готово: $APP"
