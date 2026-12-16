#Requires AutoHotkey v2.0
#SingleInstance Force
#Include IMECheck.ahk   ; IMECheckHangul()

#HotIf WinActive("ahk_exe Code.exe") || WinActive("ahk_exe Obsidian.exe") || WinActive("ahk_exe devenv.exe") || WinActive("ahk_exe OpenConsole.exe") || WinActive("ahk_exe WindowsTerminal.exe") || WinActive("ahk_exe stm32cubeide.exe") || WinActive("ahk_exe alacritty.exe")
; Code.exe = Visual Studio Code
; Obsidian.exe = Obsidian (vim editor key setting)
; devenv.exe = Visual Studio
; OpenConsole.exe, WindowsTerminal.exe = Windows Terminal
; stm32cubeide.exe = STM32CubeIDE
; alacritty.exe = Alacritty
$Esc::
{
    if(IMECheckHangul()){
        Send "{VK15}"    ; 한글 -> esc 입력시 한영전환 버튼 추가 입력
	}
    Send "{Escape}"
    return
}

$^[::
{
	if(IMECheckHangul()){
		Send "{VK15}"
	}
	Send "^["
	return
}

$\::
{
	if(IMECheckHangul()){
		Send "{VK15}"
	}
	Send "\"
	return
}

; change IME state to English mode on <"> key input
;$+'::
;{
;	if(IMECheckHangul()){
;		Send "{VK15}"
;	}
;	Send "+'"
;	return
;}

; arrowkeys -> Alt + j k l ;
!h::
{
	Send "{Left}"
	Return
}
!j::
{
	Send "{Down}"
	Return
}
!k::
{
	Send "{Up}"
	Return
}
!l::
{
	Send "{Right}"
	Return
}
#HotIf

; left ctrl <-> capslock
;CapsLock::LControl
;LControl::CapsLock

; PRTSC <-> DEL
;PrintScreen::Delete
;Delete::PrintScreen

; mouse back -> pgdown
; mouse forward -> pgup
; when bluestack is on
; #HotIf WinActive("ahk_exe HD-Player.exe") || WinActive("ahk_exe MuMuPlayer.exe")
; XButton1::PgDn
; XButton2::PgUp
; #HotIf
