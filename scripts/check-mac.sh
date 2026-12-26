#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
for tool in git go make clang tclsh xcrun; do
  command -v "$tool" || { echo "不足: $tool" >&2; exit 1; }
done
uname -sm
git --version
go version
xcrun --sdk macosx --show-sdk-path
echo 'puts [info patchlevel]' | tclsh
test "$(uname -sm)" = "Darwin arm64" && test "$(go env GOOS)/$(go env GOARCH)" = darwin/arm64 || {
  echo "Apple Silicon ネイティブ環境と Go のターゲットを確認してください" >&2; exit 1;
}
tmp=$(mktemp -d "${TMPDIR:-/tmp}/sqlite-port.XXXXXXXX")
trap 'rm -rf "$tmp"' EXIT
printf 'int main(void){return 0;}\n' | clang -x c - -o "$tmp/check"
"$tmp/check"
echo 'Mac 基本環境 OK。SQLite 固有のビルドは Goal 1 で検証します。'
