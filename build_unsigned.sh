#!/bin/bash
set -e
cd "$(dirname "$0")"
ROOT="$(pwd)"
echo "== build root: $ROOT =="

# 未签名归档：彻底跳过签名与校验，避免 CodeSign 步骤失败
xcodebuild -project "$ROOT/智慧村务管理/智慧村务管理.xcodeproj" \
  -scheme 智慧村务管理 \
  -configuration Release \
  -sdk iphoneos \
  -destination 'generic/platform=iOS' \
  -archivePath "$ROOT/build/智慧村务管理.xcarchive" \
  CODE_SIGN_IDENTITY="" \
  CODE_SIGNING_REQUIRED=NO \
  CODE_SIGNING_ALLOWED=NO \
  VALIDATE_PRODUCT=NO \
  archive

APP="$ROOT/build/智慧村务管理.xcarchive/Products/Applications/智慧村务管理.app"
if [ ! -d "$APP" ]; then
  echo "ERROR: 归档产物不存在: $APP"
  find "$ROOT/build" -maxdepth 4 -type d || true
  exit 1
fi

rm -rf "$ROOT/build/Payload" "$ROOT/智慧村务管理-未签名.ipa"
mkdir -p "$ROOT/build/Payload"
cp -R "$APP" "$ROOT/build/Payload/"
cd "$ROOT/build"
zip -qry "$ROOT/智慧村务管理-未签名.ipa" Payload
echo "未签名 IPA 已生成：$ROOT/智慧村务管理-未签名.ipa"
ls -lh "$ROOT/智慧村务管理-未签名.ipa"
