#!/bin/bash
# Pasang ikon kustom + splash polos hijau ke project Android hasil `cap add android`
set -e
RES=android/app/src/main/res
rm -rf $RES/mipmap-anydpi-v26
for d in resources/mipmap-*; do
  n=$(basename $d)
  mkdir -p $RES/$n
  cp $d/*.png $RES/$n/
done

# Splash bawaan Android: polos hijau (tanpa logo Capacitor) supaya mulus ke animasi pembuka aplikasi
for f in $(find $RES -name 'splash*.png' 2>/dev/null); do
  cp resources/splash.png "$f"
done
STYLES=$RES/values/styles.xml
if [ -f "$STYLES" ] && grep -q 'name="AppTheme.NoActionBarLaunch" parent="Theme.SplashScreen"' "$STYLES" && ! grep -q windowSplashScreenBackground "$STYLES"; then
  sed -i '/name="AppTheme.NoActionBarLaunch" parent="Theme.SplashScreen"/a\        <item name="windowSplashScreenBackground">#065f46</item>' "$STYLES"
fi
