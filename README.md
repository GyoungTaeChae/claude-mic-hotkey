# claude-mic-hotkey

**Super+H 한 번으로 Claude에게 말을 겁니다.**

Claude 데스크톱 앱에서 음성으로 말하려면 마우스를 마이크 버튼까지 옮겨서 눌러야 합니다.
claude-mic-hotkey를 설치하면 키보드에서 손을 떼지 않고 Super+H만 눌러 녹음을 시작하고, 한 번 더 눌러 끝낼 수 있습니다.

```
Super+H  →  녹음 시작
Super+H  →  녹음 끝
```

## 설치

```bash
git clone https://github.com/GyoungTaeChae/claude-mic-hotkey.git
cd claude-mic-hotkey
./install.sh
```

재부팅하거나 다시 로그인해도 단축키는 그대로 남아 있습니다.

## 사용법

1. Claude 데스크톱 앱 창을 클릭해 포커스를 둡니다.
2. **Super+H**를 누르고 말합니다.
3. 다 말했으면 **Super+H**를 한 번 더 누릅니다.

Claude 창을 여러 개 띄워 두었다면 Alt+Tab으로 말할 창을 고른 뒤 Super+H를 누릅니다. 포커스된 창의 마이크만 눌립니다.

## 특징

- **마우스 위치를 건드리지 않습니다.** 버튼을 누른 뒤 커서를 원래 자리로 즉시 되돌립니다.
- **엉뚱한 곳을 누르지 않습니다.** 포커스된 창에서 마이크를 찾지 못하면 아무 곳도 클릭하지 않고 알림만 띄웁니다.
- **키를 오래 눌러도 안전합니다.** 키 자동 반복 때문에 녹음이 켜졌다 바로 꺼지는 일이 없습니다.
- **앱을 수정하지 않습니다.** 화면에 보이는 마이크 아이콘을 찾아 누르는 방식이라 Claude 앱 설정이나 파일을 건드리지 않습니다.

## 요구 사항

| 항목 | 조건 |
|---|---|
| 운영체제 | Linux, GNOME 데스크톱 |
| 디스플레이 서버 | X11 (Wayland 미지원) |
| 앱 | Claude 데스크톱 앱 |

필요한 패키지(`python3-opencv`, `python3-gi`, `xdotool`, `libnotify-bin`)는 `install.sh`가 apt로 설치합니다.

## 작동 원리

Super+H를 누르면 포커스된 창을 캡처하고, OpenCV 템플릿 매칭으로 마이크 아이콘(`mic.png`)과 가장 비슷한 위치를 찾습니다.
화면 배율 차이에 대비해 아이콘을 0.8배부터 1.25배까지 다섯 가지 크기로 비교하고, 일치도가 0.75 이상일 때만 클릭합니다.

## 문제 해결

**"mic not found" 알림이 뜹니다**
Claude 창이 포커스되어 있는지 먼저 확인합니다. 그래도 같다면 테마나 화면 배율 때문에 아이콘이 다르게 보이는 경우입니다.
화면에서 마이크 아이콘만 잘라 `~/.local/share/claude-mic/mic.png`를 교체하거나, `~/.local/bin/claude-mic-hold`의 `THRESHOLD` 값을 낮춥니다.

**아무 반응이 없습니다**
Wayland 세션일 가능성이 큽니다. `echo $XDG_SESSION_TYPE`의 출력이 `wayland`이면 로그아웃한 뒤 로그인 화면에서 "Ubuntu on Xorg"를 선택합니다.

**Super+H가 다른 단축키와 겹칩니다**
설정 → 키보드 → 사용자 단축키에서 "Claude mic"의 키를 바꿉니다.

## 제거

1. 설정 → 키보드 → 사용자 단축키에서 "Claude mic"을 삭제합니다.
2. 파일을 지웁니다.

```bash
rm ~/.local/bin/claude-mic-hold
rm -r ~/.local/share/claude-mic
```

---

이 프로젝트는 개인이 만든 도구이며 Anthropic의 공식 제품이 아닙니다.
