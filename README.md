# debian-kde-inputactions
데비안 KDE용 멀티터치 제스처 패키지랑 설정을 설치하기 쉽게 올렸습니다.
mkdir -p ~/debian-kde-inputactions/debs
cp ~/inputactions-debs/*.deb ~/debian-kde-inputactions/debs/
cp ~/make-inputactions-deb.sh ~/debian-kde-inputactions/
cp ~/.config/inputactions/config.yaml ~/debian-kde-inputactions/

cat << 'EOF' > ~/debian-kde-inputactions/install.sh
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
EOF
chmod +x ~/debian-kde-inputactions/install.sh

cat << 'EOF' > ~/debian-kde-inputactions/README.md
# Debian 14 KDE Plasma 6 Wayland - InputActions 백업

데비안 14(Forky) KDE Plasma 6 Wayland 환경에서 빌드한 InputActions `.deb` 패키지와 개인 터치패드 제스처 설정(`config.yaml`) 보관소입니다.

## 폴더 구성
* `debs/`: 빌드된 `inputactions-kwin` 및 `inputactions-ctl` `.deb` 패키지
* `config.yaml`: 3손가락·4손가락 터치패드 제스처 설정 파일
* `install.sh`: `.deb` 설치 + 설정 복원 + `input` 그룹 권한 등록 원클릭 스크립트
* `make-inputactions-deb.sh`: KWin 판올림 시 소스에서 재빌드 및 `.deb` 재생성 스크립트

## 새 환경에서 복원하기
1. 저장소 클론 후 `install.sh` 실행
2. 재부팅 후 **KDE 시스템 설정 → 창 관리 → 바탕 화면 효과 → Input Actions** 체크 및 적용
EOF
