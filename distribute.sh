#!/bin/bash
set -e  # Stop on error

# === CONFIGURATION ===
ANDROID_APP_ID="1:745975364943:android:281d95f07a2d2d1b21d93a"
IOS_APP_ID="1:745975364943:ios:560ee2d6f6f18ea521d93a"
TESTER_GROUP="Xenelsoft_Qa"
IOS_EXPORT_OPTIONS_PLIST="ios/ExportOptions.plist"

#echo "=== BUILDING ANDROID APK ==="
#fvm flutter clean
#fvm flutter build apk --release --flavor production
#export GOOGLE_APPLICATION_CREDENTIALS="$PWD/service-account.json"

echo "=== UPLOADING ANDROID APK TO FIREBASE ==="
firebase appdistribution:distribute build/app/outputs/flutter-apk/app-production-release.apk \
  --app "$ANDROID_APP_ID" \
  --groups "$TESTER_GROUP"

echo "✅ APK UPLOADED SUCCESSFULLY"

#echo "=== BUILDING IOS IPA ==="
#fvm flutter clean
#fvm flutter build ios --release
#
#echo "=== ARCHIVING IOS APP ==="
#xcodebuild -workspace ios/Runner.xcworkspace \
#  -scheme Runner \

#  -configuration Release \
#  -archivePath build/Runner.xcarchive archive
#
#echo "=== EXPORTING IPA ==="
#xcodebuild -exportArchive \
#  -archivePath build/Runner.xcarchive \
#  -exportOptionsPlist $IOS_EXPORT_OPTIONS_PLIST \
#  -exportPath build/ipa
#
#echo "=== UPLOADING IOS IPA TO FIREBASE ==="
#firebase appdistribution:distribute build/ipa/Runner.ipa \
#  --app $IOS_APP_ID \
#  --groups $TESTER_GROUP

echo "✅ BUILD AND DISTRIBUTION COMPLETE"
