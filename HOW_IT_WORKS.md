# How it works / 동작 원리

`IMECheckHangul()`([IMECheck.ahk](IMECheck.ahk))이 한글/영문을 판정하는 방법과 사용할 때 알아둘 점. / How `IMECheckHangul()` in [IMECheck.ahk](IMECheck.ahk) tells Hangul from English, and things to know when using it.

## How it works

1. Using [`ImmGetDefaultIMEWnd`](https://learn.microsoft.com/en-us/windows/win32/api/imm/nf-imm-immgetdefaultimewnd), get the handle of the IME window of the current active window.
2. Send [`WM_IME_CONTROL`](https://learn.microsoft.com/en-us/windows/win32/intl/wm-ime-control) (0x0283) messages to that handle to read two values: the open status (`IMC_GETOPENSTATUS`, 0x0005) and the conversion mode (`IMC_GETCONVERSIONMODE`, 0x0001).
3. If the open status is 0, the IME is closed and the input is English. The conversion mode may still hold an old value in this state, so it is not looked at.
4. The conversion mode is a set of [bit flags](https://learn.microsoft.com/en-us/windows/win32/intl/ime-conversion-mode-values). The Korean IME only uses native (0x01), full shape (0x08) and Hanja conversion (0x40). A value with any other bit set (0xFBB, 0xFFFF, ...) is not a real state and is treated as English.
5. Otherwise the `IME_CMODE_NATIVE` (0x0001) bit decides: 1 is Hangul, 0 is English.
6. `IMECheckHangul()` returns 1 for Hangul and 0 for everything else, including a window with no IME window or an IME window that does not answer.
7. In the example, if the result is 1, the \<ESC\> keystroke is mapped to <한/영> -> \<ESC\>.

Values measured with the new Microsoft IME (Windows 11), compared with what was actually typed:

| open status | conversion mode | actual input | result |
| --- | --- | --- | --- |
| 0 | 0 | English (Han/Eng key never pressed) | 0 |
| 1 | 1 | Hangul | 1 |
| 1 | 0 | English (after switching back) | 0 |
| 1 | 9 | Hangul, full shape | 1 |
| 1 | 8 | English, full shape | 0 |
| 0 | 9 | English (IME closed, old value left over) | 0 |
| 1 | 4027 (0xFBB) | English according to the taskbar indicator | 0 |

Neither value is enough on its own. The open status stays 1 after switching back to English, and the conversion mode can keep the native bit while the IME is closed. [The guide this script is based on](https://github.com/johngrib/simple_vim_guide/blob/master/md/with_korean.md) uses one value at a time (open status for the legacy IME, conversion mode for the new one); this script uses both.

## 동작 원리

1. [`ImmGetDefaultIMEWnd`](https://learn.microsoft.com/en-us/windows/win32/api/imm/nf-imm-immgetdefaultimewnd) API로 현재 활성 창의 IME 창 핸들을 가져온다.
2. 그 핸들에 [`WM_IME_CONTROL`](https://learn.microsoft.com/en-us/windows/win32/intl/wm-ime-control)(0x0283) 메시지를 보내 두 값을 읽는다. 열림 상태(`IMC_GETOPENSTATUS`, 0x0005)와 변환 모드(`IMC_GETCONVERSIONMODE`, 0x0001)이다.
3. 열림 상태가 0이면 IME가 닫힌 상태이고 입력은 영문이다. 이때 변환 모드에는 이전 값이 남아 있을 수 있으므로 보지 않는다.
4. 변환 모드는 [비트 플래그](https://learn.microsoft.com/en-us/windows/win32/intl/ime-conversion-mode-values)의 조합이다. 한국어 IME는 한글(0x01), 전자(0x08), 한자 변환(0x40) 비트만 쓴다. 그 밖의 비트가 켜진 값(0xFBB, 0xFFFF 등)은 실제 상태가 아니므로 영문으로 취급한다.
5. 그 외에는 `IME_CMODE_NATIVE`(0x0001) 비트로 판정한다. 1이면 한글, 0이면 영문이다.
6. `IMECheckHangul()`은 한글이면 1, 그 밖의 모든 경우에 0을 돌려준다. IME 창이 없거나 응답하지 않을 때도 0이다.
7. 예제에서는 결과가 1이면 \<ESC\> 입력을 \<한/영\> -> \<ESC\>로 매핑한다.

새 Microsoft IME(Windows 11)에서 측정한 값과 실제 입력을 대조한 결과:

| 열림 상태 | 변환 모드 | 실제 입력 | 결과 |
| --- | --- | --- | --- |
| 0 | 0 | 영문 (한/영 키를 누른 적 없음) | 0 |
| 1 | 1 | 한글 | 1 |
| 1 | 0 | 영문 (한글에서 되돌아온 뒤) | 0 |
| 1 | 9 | 한글, 전자 | 1 |
| 1 | 8 | 영문, 전자 | 0 |
| 0 | 9 | 영문 (IME 닫힘, 이전 값이 남음) | 0 |
| 1 | 4027 (0xFBB) | 작업 표시줄 표시기 기준 영문 | 0 |

두 값 중 하나만으로는 판정할 수 없다. 열림 상태는 영문으로 되돌아와도 1로 남고, 변환 모드는 IME가 닫힌 상태에서도 한글 비트가 켜져 있을 수 있다. [이 스크립트가 참고한 글](https://github.com/johngrib/simple_vim_guide/blob/master/md/with_korean.md)은 한 번에 한 값만 쓴다(이전 버전 IME는 열림 상태, 새 IME는 변환 모드). 이 스크립트는 두 값을 모두 본다.

## Notes / 참고 사항

- 관리자 권한으로 실행 중인 창에서는 단축키와 IME 조회가 동작하지 않는다. 그런 창에서도 쓰려면 스크립트를 관리자 권한으로 실행한다. ([AutoHotkey FAQ](https://www.autohotkey.com/docs/v2/FAQ.htm#uac)) / Hotkeys and IME detection do not work while a window running as administrator is active, unless the script itself runs as administrator.
- `example_vim.ahk`의 대상 프로그램 목록과 키 매핑은 브랜치마다 다르다. / The target programs and key mappings in `example_vim.ahk` differ between branches.
- `example_vim.ahk`는 `IMECheck.ahk`를 `#Include`로 가져온다. 스크립트로 직접 실행할 때는 두 파일이 같은 폴더에 있어야 한다. 컴파일한 실행 파일은 단독으로 실행된다. / `example_vim.ahk` pulls in `IMECheck.ahk` with `#Include`. To run it as a script, keep both files in the same folder. A compiled executable runs on its own.
- AutoHotkey v2.0 이상이 필요하다. v1에서는 동작하지 않는다. / Requires AutoHotkey v2.0 or later. It does not run on v1.
- Windows 11 26H2 (build 26300) + AutoHotkey 2.0.34, 새 Microsoft IME에서 일반 입력 창, Alacritty, Edge를 대상으로 조회 값과 실제 입력 글자를 대조했다. / Last checked on Windows 11 26H2 (build 26300) with AutoHotkey 2.0.34 and the new Microsoft IME, comparing the values with the characters actually typed in a plain edit control, Alacritty and Edge.

## References / 참고

1. Microsoft Learn: [ImmGetDefaultIMEWnd](https://learn.microsoft.com/en-us/windows/win32/api/imm/nf-imm-immgetdefaultimewnd), [WM_IME_CONTROL](https://learn.microsoft.com/en-us/windows/win32/intl/wm-ime-control), [IME Conversion Mode Values](https://learn.microsoft.com/en-us/windows/win32/intl/ime-conversion-mode-values)
2. AutoHotkey v2 문서: [SendMessage](https://www.autohotkey.com/docs/v2/lib/SendMessage.htm), [#Requires](https://www.autohotkey.com/docs/v2/lib/_Requires.htm), [Changes & New Features](https://www.autohotkey.com/docs/v2/ChangeLog.htm)
3. [kimch0627/windows-ime-badge PR #116](https://github.com/kimch0627/windows-ime-badge/pull/116) - 한/영 키를 누르지 않은 입력란이 0xFFFF, 0xFBB 같은 변환 모드를 돌려준다는 기록. / A record of input fields reporting 0xFFFF or 0xFBB before the Han/Eng key is pressed.
