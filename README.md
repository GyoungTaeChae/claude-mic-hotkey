<div align="center">

# claude-mic-hotkey

**키보드 단축키 하나로 Claude 데스크톱 앱의 음성 입력을 켜고 끕니다.**

![Platform](https://img.shields.io/badge/platform-Linux-blue)
![Desktop](https://img.shields.io/badge/desktop-GNOME%20%2F%20X11-4a86cf)
![Python](https://img.shields.io/badge/python-3-3776ab)

</div>

```
Super+H   녹음 시작
Super+H   녹음 끝
```

Claude에게 말로 질문하려면 매번 마우스를 마이크 버튼까지 옮겨서 눌러야 합니다.
claude-mic-hotkey는 이 동작을 Super+H 하나로 바꿉니다. 타이핑하던 손을 그대로 둔 채 말을 시작하고 끝낼 수 있습니다.

## 하이라이트

- **커서가 제자리에 있습니다.** 마이크 버튼을 누른 뒤 마우스 커서를 원래 위치로 되돌립니다.
- **고른 창에만 말합니다.** Claude 창이 여러 개면 Alt+Tab으로 고른 창의 마이크만 누릅니다.
- **엉뚱한 곳을 누르지 않습니다.** 마이크를 찾지 못하면 클릭하지 않고 알림만 띄웁니다.
- **키를 오래 눌러도 꺼지지 않습니다.** 키 자동 반복으로 녹음이 켜졌다가 바로 꺼지는 일을 막습니다.
- **앱을 건드리지 않습니다.** 화면에 보이는 아이콘을 찾아 누르는 방식이라 Claude 앱의 설정과 파일은 그대로입니다.

## 설치

```bash
git clone https://github.com/GyoungTaeChae/claude-mic-hotkey.git
cd claude-mic-hotkey
./install.sh
```

`install.sh`는 필요한 패키지를 apt로 설치하고(`sudo` 암호를 묻습니다), 스크립트를 복사한 뒤 GNOME 단축키 Super+H를 등록합니다.
단축키는 GNOME 설정에 저장되므로 재부팅한 뒤에도 그대로 동작합니다.

## 사용법

1. Claude 데스크톱 앱 창을 클릭해 포커스를 둡니다.
2. **Super+H**를 누르고 말합니다.
3. 말을 마치면 **Super+H**를 한 번 더 누릅니다.

## 이런 분께 맞습니다

- Claude 데스크톱 앱에서 음성 입력을 자주 쓰는 분
- 코드나 문서를 쓰다가 손을 키보드에서 떼지 않고 Claude에게 말하고 싶은 분
- Claude 창을 여러 개 띄워 두고 번갈아 대화하는 분

## 이런 경우에는 동작하지 않습니다

- Wayland 세션: 화면 캡처와 가상 클릭이 X11에서만 동작합니다.
- GNOME이 아닌 데스크톱(KDE, Xfce 등): 단축키 등록을 직접 해야 합니다. 등록할 명령은 `/usr/bin/python3 ~/.local/bin/claude-mic-hold`입니다.
- macOS·Windows

## 요구 사항

| 항목 | 조건 |
|---|---|
| 운영체제 | Linux, GNOME 데스크톱 |
| 디스플레이 서버 | X11 |
| 앱 | Claude 데스크톱 앱 |
| 패키지 | `python3-opencv`, `python3-gi`, `gir1.2-gtk-3.0`, `xdotool`, `libnotify-bin` (설치 스크립트가 설치) |

## 작동 원리

1. Super+H를 누르면 GNOME이 `claude-mic-hold` 스크립트를 실행합니다.
2. 스크립트는 지금 포커스된 창을 캡처합니다.
3. OpenCV 템플릿 매칭으로 캡처 화면에서 마이크 아이콘(`mic.png`)과 가장 비슷한 위치를 찾습니다. 화면 배율 차이에 대비해 아이콘 크기를 0.8배부터 1.25배까지 바꿔 가며 비교합니다.
4. 일치도가 0.75 이상이면 `xdotool`로 그 위치를 클릭하고, 커서를 원래 자리로 돌려놓습니다.

## 자주 묻는 질문

**"mic not found" 알림이 뜹니다.**
Claude 창에 포커스가 있는지 먼저 확인하세요. 포커스가 있는데도 알림이 뜬다면 테마나 화면 배율 때문에 아이콘이 다르게 보이는 경우입니다.
화면에서 마이크 아이콘만 잘라 `~/.local/share/claude-mic/mic.png`를 교체하거나, `~/.local/bin/claude-mic-hold`의 `THRESHOLD` 값을 낮추세요.

**Super+H를 눌러도 아무 반응이 없습니다.**
`echo $XDG_SESSION_TYPE`의 출력이 `wayland`라면 Wayland 세션입니다. 로그아웃한 뒤 로그인 화면에서 "Ubuntu on Xorg"를 선택하세요.

**다른 키로 바꾸고 싶습니다.**
설정 → 키보드 → 사용자 단축키에서 "Claude mic" 항목의 키를 바꾸세요.

**Claude 앱이 업데이트된 뒤로 동작하지 않습니다.**
마이크 아이콘 모양이 바뀐 경우입니다. 새 아이콘을 잘라 `mic.png`를 교체하세요.

## 제거

1. 설정 → 키보드 → 사용자 단축키에서 "Claude mic"을 삭제합니다.
2. 설치된 파일을 지웁니다.

```bash
rm ~/.local/bin/claude-mic-hold
rm -r ~/.local/share/claude-mic
```

---

<sub>claude-mic-hotkey는 개인이 만든 도구이며 Anthropic의 공식 제품이 아닙니다. Claude는 Anthropic의 상표입니다.</sub>
