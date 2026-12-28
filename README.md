# Debian 14 KDE Plasma 6 Wayland - InputActions 백업

데비안 14(Forky) KDE Plasma 6 Wayland 환경에서 빌드한 **InputActions(구 kwin-gestures)** `.deb` 패키지와 개인 터치패드 제스처 설정(`config.yaml`) 보관소입니다.

## 📦 폴더 및 파일 구성
* `debs/`: 빌드된 `inputactions-kwin` 및 `inputactions-ctl` `.deb` 패키지
* `config.yaml`: 3손가락·4손가락 터치패드 멀티터치 제스처 설정 파일
* `install.sh`: `.deb` 패키지 설치 + 설정 복원 + `input` 그룹 권한 등록 원클릭 스크립트
* `make-inputactions-deb.sh`: KWin 판올림 시 소스에서 재빌드 및 `.deb` 재생성 스크립트

---

## ⚠️ 사전 준비: 단축키 등록 먼저 확인하기
`config.yaml`의 제스처는 대부분 키보드 단축키 입력을 대신 실행하는 방식으로 동작합니다. 원활한 작동을 위해 **KDE 시스템 설정(단축키)** 및 **사용 중인 브라우저/앱**에서 아래 단축키들이 먼저 등록되어 있는지 확인하세요.

* **KDE 시스템 설정 → 단축키:**
  * 창 닫기 (`Window Close`) / 바탕화면 보기 (`Show Desktop`)
  * `Alt + W`, `Super(Meta) + W` (사용자 지정 단축키 또는 창 관리 단축키로 사용 시)
* **브라우저 및 일반 앱 단축키:**
  * 뒤로 가기 (`Alt + ←`) / 앞으로 가기 (`Alt + →`)
  * 현재 탭 닫기 (`Ctrl + W`)
  * 이전 탭 이동 (`Ctrl + Shift + Tab`) / 다음 탭 이동 (`Ctrl + Tab`)

---

## 🚀 새 환경에서 원클릭 설치 및 복원하기

터미널을 열고 아래 명령어를 순서대로 실행합니다.

```bash
git clone https://github.com/bagjunggyu/debian-kde-inputactions.git
cd debian-kde-inputactions
chmod +x install.sh make-inputactions-deb.sh
./install.sh
