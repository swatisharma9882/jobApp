#!/bin/bash
set -e  # Stop on error

echo "=== 🧹 Clean Project ==="
fvm flutter clean
fvm flutter pub get
fvm flutter pub run build_runner build --delete-conflicting-outputs
fvm dart fix --apply

echo "=== 🧼 Cleaning iOS Pods ==="
cd ios
rm -rf Podfile.lock Pods ~/Library/Developer/Xcode/DerivedData/*
pod cache clean --all
echo "=== 📦 Installing iOS Pods ==="
pod install
cd ..

echo "✅ Cleanup and Pod reinstall complete!"
