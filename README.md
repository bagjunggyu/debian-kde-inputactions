# Debian 14 KDE Plasma 6 Wayland - InputActions 백업

데비안 14(Forky) KDE Plasma 6 Wayland 환경에서 **[InputActions(구 kwin-gestures)](https://github.com/gbytedev/kwin-gestures)** 를 `.deb` 패키지로 빌드해서 개인적인 멀티 터치 제스처 설정(`config.yaml`)과 함께 보관하는 곳입니다.제미나이와 함께 만들었습니다.

## 📦 폴더 및 파일 구성
* `debs/`: 빌드된 `inputactions-kwin` 및 `inputactions-ctl` `.deb` 패키지
* `config.yaml`: 3손가락·4손가락 터치패드 멀티터치 제스처 설정 파일
* `install.sh`: `.deb` 패키지 설치 + 설정 복원 + `input` 그룹 권한 등록 원클릭 스크립트
* `make-inputactions-deb.sh`: KWin 판올림 시 소스에서 재빌드 및 `.deb` 재생성 스크립트

---

## ⚠️ 사전 준비: 단축키 등록 먼저 확인하기
`config.yaml`의 제스처는 키보드 단축키 입력을 대신 실행하는 방식으로 동작합니다. 원활한 작동을 위해 **KDE 시스템 설정(단축키)** 및 **파일/웹 브라우저**에서 아래 단축키들이 먼저 등록되어 있는지 확인하세요.

* **KDE 시스템 설정 → 단축키 (KWin):**
  * 창 닫기: `Alt + Q` (세 손가락 아래로)
  * 창 최대화: `Alt + W` (세 손가락 위로)
  * 창 최소화: `Alt + E`
  * 전체화면 보기: `Super(Meta) + W` (네 손가락 위로, 한 번 더 하면 제자리)
  * 바탕화면 보기: `Show Desktop` (네 손가락 탭)
* **파일 브라우저 단축키:**
  * 뒤로 가기: `Alt + ←` (세 손가락 왼쪽)
  * 앞으로 가기: `Alt + →` (세 손가락 오른쪽)
* **웹 브라우저 단축키:**
  * 현재 탭 닫기: `Ctrl + W` (네 손가락 아래로)
  * 다음 탭 이동: `Ctrl + Tab` (네 손가락 오른쪽)
  * 이전 탭 이동: `Ctrl + PageUp` (네 손가락 왼쪽, 브라우저에서 `Ctrl + Shift + Tab`과 동일하게 동작)

---

## 🚀 새 환경에서 원클릭 설치 및 복원하기

터미널을 열고 아래 명령어를 순서대로 실행합니다.

```bash
git clone https://github.com/bagjunggyu/debian-kde-inputactions.git
cd debian-kde-inputactions
chmod +x install.sh make-inputactions-deb.sh
./install.sh
