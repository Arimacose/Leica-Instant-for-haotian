#!/bin/sh
# 把图标资源复制进 apktool 解包目录 / copy icon resources into an apktool project
# 用法: sh apply.sh /path/to/apktool-project [图标资源名]
set -eu
DIR="${1:?用法: sh apply.sh <apktool-project-dir> [icon-resource-name]}"
NAME="${2:-fb6}"
HERE="$(cd "$(dirname "$0")" && pwd)"

[ -d "$DIR/res" ] || { echo "不是 apktool 解包目录: $DIR" >&2; exit 1; }

mkdir -p "$DIR/res/mipmap-anydpi-v26"
cp "$HERE/res/drawable/leica_bg.xml" "$HERE/res/drawable/leica_fg.xml" "$HERE/res/drawable/leica_mono.xml" "$DIR/res/drawable/"
cp "$HERE/res/mipmap-anydpi-v26/fb6.xml" "$DIR/res/mipmap-anydpi-v26/$NAME.xml"
echo "已写入:"
echo "  $DIR/res/drawable/leica_{bg,fg,mono}.xml"
echo "  $DIR/res/mipmap-anydpi-v26/$NAME.xml"
echo "之后执行: apktool b \"$DIR\" -o out.apk 并按原流程签名"
