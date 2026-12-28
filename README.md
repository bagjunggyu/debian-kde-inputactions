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
