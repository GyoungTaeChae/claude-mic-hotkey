<div align="center">

# claude-mic-hotkey

**Super+H 하나로 Claude 데스크톱 앱의 음성 입력을 켜고 끕니다.**

</div>

## 설치

```bash
git clone https://github.com/GyoungTaeChae/claude-mic-hotkey.git
cd claude-mic-hotkey
./install.sh
```

Linux GNOME(X11)에서 동작합니다. 재부팅한 뒤에도 단축키는 그대로 남아 있습니다.

## 사용법

1. Claude 창을 클릭해 포커스를 둡니다.
2. **Super+H**를 누르고 말합니다.
3. 말을 마치면 **Super+H**를 한 번 더 누릅니다.

## 제거

1. 설정 → 키보드 → 사용자 단축키에서 "Claude mic"을 삭제합니다.
2. 설치된 파일을 지웁니다.

```bash
rm ~/.local/bin/claude-mic-hold
rm -r ~/.local/share/claude-mic
```

---

<sub>개인이 만든 도구이며 Anthropic의 공식 제품이 아닙니다.</sub>
