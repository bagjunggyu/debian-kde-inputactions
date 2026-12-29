cat << 'EOF' > ~/make-inputactions-deb.sh
#!/bin/bash
set -e

REPO_DIR="$HOME/inputactions-src"
CONFIG_FILE="$HOME/.config/inputactions/config.yaml"
BACKUP_DIR="$HOME/.config/inputactions/backups"
DEB_OUT_DIR="$HOME/inputactions-debs"

if [ -f "$CONFIG_FILE" ]; then
  mkdir -p "$BACKUP_DIR"
  BACKUP_PATH="$BACKUP_DIR/config.yaml.$(date +%Y%m%d_%H%M%S).bak"
  cp "$CONFIG_FILE" "$BACKUP_PATH"
  echo "=== 기존 설정 백업 완료: $BACKUP_PATH ==="
fi

if [ ! -d "$REPO_DIR/.git" ]; then
  rm -rf "$REPO_DIR"
  echo "=== 공식 통합 저장소 클론 중 ==="
  git clone --recursive https://github.com/InputActions/discussions "$REPO_DIR"
fi

cd "$REPO_DIR"
git submodule update --init --recursive

mkdir -p "$DEB_OUT_DIR"
rm -f "$DEB_OUT_DIR"/*.deb

for MODULE in kwin ctl; do
  echo "=== Building & Packaging $MODULE ==="
  BUILD_DIR="$REPO_DIR/$MODULE/build"
  PKG_DIR="$BUILD_DIR/pkg_root"
  mkdir -p "$BUILD_DIR"
  cd "$BUILD_DIR"
  rm -rf *

  cmake .. -DCMAKE_INSTALL_PREFIX=/usr
  make -j$(nproc)
  DESTDIR="$PKG_DIR" make install

  mkdir -p "$PKG_DIR/DEBIAN"
  printf "Package: inputactions-%s\nVersion: 0.9.0-%s\nSection: utils\nPriority: optional\nArchitecture: amd64\nDepends: kwin-wayland, libyaml-cpp0.9\nMaintainer: %s\nDescription: InputActions (%s) for KDE Plasma 6 Wayland\n" \
    "$MODULE" "$(date +%Y%m%d)" "$USER" "$MODULE" > "$PKG_DIR/DEBIAN/control"

  DEB_FILE="$DEB_OUT_DIR/inputactions-${MODULE}_0.9.0-$(date +%Y%m%d)_amd64.deb"
  dpkg-deb --build "$PKG_DIR" "$DEB_FILE"
  sudo apt install -y --reinstall "$DEB_FILE"
done

if [ -n "$BACKUP_PATH" ] && [ -f "$BACKUP_PATH" ]; then
  mkdir -p "$(dirname "$CONFIG_FILE")"
  cp "$BACKUP_PATH" "$CONFIG_FILE"
  echo "=== 설정 파일 복원 완료: $CONFIG_FILE ==="
fi

echo "=== 완료! 생성된 .deb 파일 목록: ==="
ls -lh "$DEB_OUT_DIR"/*.deb
EOF
chmod +x ~/make-inputactions-deb.sh
~/make-inputactions-deb.sh
