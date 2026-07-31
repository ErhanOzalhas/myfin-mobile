#!/bin/sh

set -eu

cd "$CI_PRIMARY_REPOSITORY_PATH"

: "${TWELVE_DATA_API_KEY:?Missing TWELVE_DATA_API_KEY Xcode Cloud secret}"
: "${NOSY_API_KEY:?Missing NOSY_API_KEY Xcode Cloud secret}"
: "${COINGECKO_API_KEY:?Missing COINGECKO_API_KEY Xcode Cloud secret}"
: "${REVENUECAT_IOS_API_KEY:?Missing REVENUECAT_IOS_API_KEY Xcode Cloud secret}"

umask 077
printf '%s\n' \
  "TWELVE_DATA_API_KEY=$TWELVE_DATA_API_KEY" \
  "NOSY_API_KEY=$NOSY_API_KEY" \
  "COINGECKO_API_KEY=$COINGECKO_API_KEY" \
  "REVENUECAT_IOS_API_KEY=$REVENUECAT_IOS_API_KEY" \
  > .env.client

FLUTTER_SDK_DIR="$CI_PRIMARY_REPOSITORY_PATH/.ci_flutter"
git clone \
  --depth 1 \
  --branch 3.44.4 \
  https://github.com/flutter/flutter.git \
  "$FLUTTER_SDK_DIR"

export PATH="$FLUTTER_SDK_DIR/bin:$PATH"

flutter config --no-analytics
flutter config --no-enable-swift-package-manager
flutter precache --ios
flutter pub get

if ! command -v pod >/dev/null 2>&1; then
  HOMEBREW_NO_AUTO_UPDATE=1 brew install cocoapods
fi

cd ios
pod install
