# claude-mic-hotkey

Ubuntu(GNOME, X11)에서 **Super+H**를 누르면 Claude 데스크톱 앱의 마이크 버튼을 한 번 클릭합니다.
한 번 더 누르면 녹음이 멈춥니다.

## 설치

```bash
git clone https://github.com/GyoungTaeChae/claude-mic-hotkey.git
cd claude-mic-hotkey
./install.sh
```

`install.sh`는 다음 작업을 합니다.

1. 의존성 패키지 설치: `python3-opencv`, `python3-gi`, `xdotool`, `libnotify-bin`
2. `claude-mic-hold`를 `~/.local/bin/`에, `mic.png`를 `~/.local/share/claude-mic/`에 복사
3. GNOME 사용자 단축키 Super+H 등록 (재부팅 후에도 유지됩니다)

## 동작 방식

- 지금 포커스된 창만 캡처한 다음, `mic.png`와 템플릿 매칭으로 마이크 버튼 위치를 찾습니다.
  Claude 창이 여러 개면 Alt+Tab 으로 고른 창의 마이크만 눌립니다. 포커스된 창에 마이크가 없으면 "mic not found" 알림만 띄웁니다.
- 버튼을 클릭하고 나서 마우스를 원래 위치로 되돌립니다.
- 키를 누르고 있으면 자동 반복 때문에 스크립트가 다시 실행되는데, 잠금 파일(`/tmp/claude-mic.lock`)로 두 번째 클릭을 막습니다.

## 문제 해결

- **"mic not found" 알림이 뜹니다:** 화면 배율이나 테마가 달라 아이콘이 다르게 보이는 경우입니다.
  자신의 화면에서 마이크 아이콘만 잘라 `~/.local/share/claude-mic/mic.png`를 교체하거나,
  스크립트의 `THRESHOLD`를 낮춥니다.
- **Wayland 세션에서는 동작하지 않습니다:** 로그인 화면에서 "Ubuntu on Xorg"를 선택합니다.
- **단축키 제거:** 설정 → 키보드 → 사용자 단축키에서 "Claude mic"을 삭제합니다.
