#!/bin/bash
# KeyVoice サイトをビルドし、GitHub Pages(プロジェクトサブパス /keyvoice-site/)用に
# ナビリンクを補正して docs/ へ出力する。
set -e
cd "$(dirname "$0")"
rm -rf Build
swift run
# Igniteはアセットをurlのパスでプレフィックスするが、手書きナビリンクは絶対のままなので補正
find Build -name '*.html' -exec sed -i '' -E \
  's#href="/support/"#href="/keyvoice-site/support/"#g; s#href="/privacy/"#href="/keyvoice-site/privacy/"#g; s#href="/"#href="/keyvoice-site/"#g' {} +
rm -rf docs && cp -r Build docs && touch docs/.nojekyll
echo "docs/ に出力しました。git add docs && push で反映されます。"
