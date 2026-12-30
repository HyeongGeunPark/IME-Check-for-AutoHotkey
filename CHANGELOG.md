# Changelog / 변경 내역

## 2026-12-30
코드 / Code

- example_vim.ahk에서 <esc> 키 입력시 현재 포커스가 어떤 응용프로그램에 있는지 감지하는 부분에 "rscode.exe"를 추가로 감지하도록 함
- AutoHotKey 2.0.36으로 바이너리를 재컴파일함
- `example_vim.ahk`의 대상 프로그램 확인을 `||`로 이은 `WinActive` 대신 창 그룹(`GroupAdd`)으로 처리한다.
- `\` 키의 영문 전환 대상을 별도 그룹(`BackslashApps`)으로 나누고 Obsidian을 뺐다.
- `Alt` + `h`/`j`/`k`/`l` 방향키 매핑을 주석 처리했다.


## 2026-12-16

코드 / Code

- `IMECheckHangul()`이 열림 상태와 변환 모드를 함께 보고 0 또는 1을 돌려준다. 이전에는 변환 모드 값을 그대로 돌려줘서 영문 상태를 한글로 잘못 판정하는 경우가 있었다. IME가 닫힌 채 변환 모드 9가 남아 있는 창, 영문 전자 상태(8), 0xFBB 같은 비정상 값이 그 경우다. 이런 창에서 `Esc`를 누르면 영문이 한글로 바뀌었다.
- IME 창을 찾지 못하거나 메시지 전송이 실패하면(응답 없음, 권한 부족 등) 오류 창이 뜨고 키 입력이 사라지던 것을 고쳤다. 이제 이런 경우 0(영문)으로 취급하고 키는 그대로 전달한다. 응답 대기 시간은 5초에서 0.5초로 줄였다.
- 창 핸들을 `UInt`가 아닌 `Ptr` 타입으로 주고받는다.
- 창 핸들을 숫자 그대로 넘겨서 `DetectHiddenWindows` 설정을 바꿨다 되돌리는 과정을 없앴다.
- `IMECheck.ahk`에서 전역 변수와 `OnExit` 등록을 없애 함수 하나만 남겼다. `example_vim.ahk`는 같은 함수를 복사해 두지 않고 `#Include IMECheck.ahk`로 가져온다.
- `#Requires AutoHotkey v2.0`과 `#SingleInstance Force`를 추가했다. v1으로 실행하면 알 수 없는 문법 오류가 아니라 버전 안내가 나오고, 다시 실행하면 묻지 않고 이전 인스턴스를 교체한다.
- `example_vim.ahk`의 대상 프로그램 주석을 실제 코드에 맞췄다.

문서 / Docs

- README의 삭제된 soooprmx.com 글 링크를 Internet Archive 사본으로 바꿨다.
- README에 soen.kr 링크를 넣었다. https 인증서가 유효하지 않아 http 주소로 연결한다.
- README의 예제 설명(동작 원리)을 `HOW_IT_WORKS.md`로 분리하고, 코드 변경에 맞게 고쳤다. 열림 상태와 변환 모드 값을 실제 입력과 대조한 측정 표, 참고 사항(관리자 권한 창 등), 공식 문서 링크를 추가했다.
- 변경 내역을 이 파일(`CHANGELOG.md`)에 기록한다.
