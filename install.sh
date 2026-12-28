#!/bin/bash
set -e
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "=== 1. .deb 패키지 설치 ==="
sudo apt update
sudo apt install -y "$SCRIPT_DIR"/debs/*.deb

echo "=== 2. config.yaml 설정 파일 복원 ==="
mkdir -p ~/.config/inputactions
cp "$SCRIPT_DIR/config.yaml" ~/.config/inputactions/config.yaml

echo "=== 3. input 그룹 권한 등록 ==="
sudo usermod -aG input "$USER"

echo "=== 완료! 재부팅 후 KDE 시스템 설정 -> 창 관리 -> 바탕 화면 효과에서 Input Actions를 활성화하세요. ==="
