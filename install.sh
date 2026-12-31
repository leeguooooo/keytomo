#!/bin/sh
# KeyTomo per-user installer. Never replaces another bwu or asks for vault credentials.
set -eu
umask 077
fail() { printf '%s\n' "$*" >&2; exit 1; }
repo=leeguooooo/keytomo
tag=${1:-latest}
case "$tag" in
  latest) ;;
  v[0-9]*) case "$tag" in *[!a-z0-9.-]*) fail 'Invalid tag';; esac ;;
  *) fail 'Expected a release tag such as v0.1.0-preview.1' ;;
esac
case "$(uname -s)" in
  Darwin) os=darwin ;;
  Linux) os=linux ;;
  *) fail 'Supported systems: macOS, Linux' ;;
esac
case "$(uname -m)" in
  arm64|aarch64) arch=arm64 ;;
  x86_64|amd64) arch=x64 ;;
  *) fail 'Supported architectures: arm64, x64' ;;
esac
case "${HOME:-}" in /*) ;; *) fail 'An absolute HOME is required';; esac
asset="keytomo-$os-$arch.tar.gz"
root="$HOME/.local/share/keytomo"
bin="$HOME/.local/bin"
marker='# KeyTomo managed launcher v1'
mkdir -p "$bin" "$root/releases" "$root/.local"
if [ -L "$bin/keytomo" ] || { [ -e "$bin/keytomo" ] && ! grep -qxF "$marker" "$bin/keytomo"; }; then
  fail 'Refusing to replace an unmanaged keytomo executable'
fi
tmp=$(mktemp -d "$root/releases/.stage.XXXXXXXX")
trap 'rm -r "$tmp"' EXIT
trap 'exit 1' INT HUP TERM
download() {
  if [ -n "${KEYTOMO_ASSET_DIR:-}" ]; then
    cp "$KEYTOMO_ASSET_DIR/$1" "$tmp/$1"
  else
    route="download/$tag"
    if [ "$tag" = latest ]; then route=latest/download; fi
    curl -q -fsSL --proto '=https' "https://github.com/$repo/releases/$route/$1" -o "$tmp/$1" ||
      fail "Could not download $1 from https://github.com/$repo/releases"
  fi
}
download "$asset"
download "$asset.sha256"
if command -v sha256sum >/dev/null 2>&1; then
  checksum=$(cd "$tmp" && sha256sum "$asset")
else
  checksum=$(cd "$tmp" && shasum -a 256 "$asset")
fi
[ "$checksum" = "$(cat "$tmp/$asset.sha256")" ] || fail 'Invalid release checksum'
tar -xzf "$tmp/$asset" -C "$tmp"
package="$tmp/keytomo"
[ -x "$package/bin/keytomo" ] && [ -x "$package/runtime/node" ] || fail 'Incomplete package'
version=$(sed -n '1p' "$package/RELEASE")
[ "$tag" = latest ] || [ "$version" = "$tag" ] || fail 'Wrong release version'
# Smoke test without any vault access. Do not switch versions on an incompatible OS.
"$package/bin/keytomo" help >/dev/null
# The deployment script resolves its .local/cloud data relative to the runtime.
# Retain the same directory across upgrades. Resolve both lexical and real config paths.
for dir in worker ui; do
  if [ ! -L "$root/$dir" ]; then
    [ ! -e "$root/$dir" ] || fail 'Unmanaged deployment directory'
    ln -s "current/$dir" "$root/$dir"
  fi
done
if [ -e "$root/current" ] && [ ! -L "$root/current" ]; then fail 'Invalid current directory'; fi
dir=$(mktemp -d "$root/releases/build.XXXXXXXX")
mv "$package" "$dir/app"
# app is three levels below the shared state root.
ln -s ../../../.local "$dir/app/.local"
ln -s "$dir/app" "$tmp/active"
if [ "$os" = darwin ]; then
  mv -fh "$tmp/active" "$root/current"
else
  mv -Tf "$tmp/active" "$root/current"
fi
{
  printf '#!/bin/sh\n%s\n' "$marker"
  printf '%s\n' 'exec "$HOME/.local/share/keytomo/current/bin/keytomo" "$@"'
} > "$tmp/launcher"
chmod 700 "$tmp/launcher"
mv -f "$tmp/launcher" "$bin/keytomo"
printf 'Installed KeyTomo %s\n%s\n' "$version" "$bin/keytomo setup"
