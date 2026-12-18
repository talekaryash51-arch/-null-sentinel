#!/bin/bash
set -e
mkdir -p www
cp index.html www/index.html
npm install
npx cap add android
M=android/app/src/main/AndroidManifest.xml
sed -i 's|<activity|<activity android:screenOrientation="sensorLandscape"|' "$M"
S=android/app/src/main/res/values/styles.xml
sed -i 's|<style name="AppTheme.NoActionBar" parent="Theme.AppCompat.DayNight.NoActionBar">|&\n        <item name="android:windowFullscreen">true</item>\n        <item name="android:windowLayoutInDisplayCutoutMode">shortEdges</item>|' "$S"
npx cap sync android
cd android
chmod +x gradlew
./gradlew assembleDebug
