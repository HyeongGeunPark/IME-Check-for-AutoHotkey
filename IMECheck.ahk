#Requires AutoHotkey v2.0

; IMECheckHangul([hWnd])
;   창(생략하면 현재 활성 창)의 IME가 한글 입력 상태이면 1, 아니면 0을 돌려준다.
;   IME 창이 없거나 응답하지 않을 때, 값을 믿을 수 없을 때도 0(영문)을 돌려준다.
;   Returns 1 if the IME of the window (default: the active window) is in
;   Hangul mode, otherwise 0. Also returns 0 if the IME window is missing,
;   does not respond, or reports a value that cannot be trusted.
IMECheckHangul(hWnd := 0)
{
  static WM_IME_CONTROL := 0x0283
  static IMC_GETCONVERSIONMODE := 0x0001
  static IMC_GETOPENSTATUS := 0x0005
  static IME_CMODE_NATIVE := 0x0001   ; 변환 모드 비트 중 한글(native) 비트
  ; 한국어 IME가 쓰는 변환 모드 비트: 한글(0x1), 전자(0x8), 한자 변환(0x40)
  static KOREAN_CMODE_BITS := 0x0049
  ; imm32.dll을 한 번만 로드해 둔다 (DllCall이 호출마다 로드/언로드하지 않도록).
  static hImm32 := DllCall("LoadLibrary", "Str", "imm32.dll", "Ptr")

  if !hWnd
    hWnd := WinExist("A")
  if !hWnd
    return 0

  hIME := DllCall("imm32\ImmGetDefaultIMEWnd", "Ptr", hWnd, "Ptr")
  if !hIME
    return 0

  ; hIME는 숨겨진 창이지만, 창 핸들을 숫자 그대로 넘기면
  ; DetectHiddenWindows 설정과 무관하게 찾을 수 있다.
  try {
    isOpen := SendMessage(WM_IME_CONTROL, IMC_GETOPENSTATUS, 0, , hIME, , , , 500)
    mode := SendMessage(WM_IME_CONTROL, IMC_GETCONVERSIONMODE, 0, , hIME, , , , 500)
  } catch {
    return 0   ; 시간 초과, 권한 부족(관리자 권한 창) 등
  }

  ; IME가 닫혀 있으면 영문이다. 이때 변환 모드에는 이전 값이 남아 있을 수 있다
  ; (예: 열림 0, 변환 모드 9 -> 실제 입력은 영문).
  if !isOpen
    return 0
  ; 한국어 IME가 쓰지 않는 비트가 켜진 값(0xFBB, 0xFFFF 등)은 한/영 키를 한 번도
  ; 누르지 않은 입력란에서 나오는 값으로, 실제 상태가 아니다.
  if mode & ~KOREAN_CMODE_BITS
    return 0
  return mode & IME_CMODE_NATIVE
}
