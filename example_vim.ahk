#Requires AutoHotkey v2.0
#SingleInstance Force
#Include IMECheck.ahk   ; IMECheckHangul()

; VimApps: <esc>, <ctrl-[> 입력시 영문으로 전환할 프로그램
GroupAdd "VimApps", "ahk_exe Code.exe"              ; Visual Studio Code
GroupAdd "VimApps", "ahk_exe Obsidian.exe"          ; Obsidian (vim editor key setting)
GroupAdd "VimApps", "ahk_exe devenv.exe"            ; Visual Studio
GroupAdd "VimApps", "ahk_exe OpenConsole.exe"       ; Windows Terminal
GroupAdd "VimApps", "ahk_exe WindowsTerminal.exe"   ; Windows Terminal
GroupAdd "VimApps", "ahk_exe stm32cubeide.exe"      ; STM32CubeIDE
GroupAdd "VimApps", "ahk_exe alacritty.exe"         ; Alacritty
GroupAdd "VimApps", "ahk_exe rscode.exe"            ; RSCode

; BackslashApps: <\> 입력시 영문으로 전환할 프로그램 (Obsidian은 제외)
GroupAdd "BackslashApps", "ahk_exe Code.exe"
GroupAdd "BackslashApps", "ahk_exe devenv.exe"
GroupAdd "BackslashApps", "ahk_exe OpenConsole.exe"
GroupAdd "BackslashApps", "ahk_exe WindowsTerminal.exe"
GroupAdd "BackslashApps", "ahk_exe stm32cubeide.exe"
GroupAdd "BackslashApps", "ahk_exe alacritty.exe"
GroupAdd "BackslashApps", "ahk_exe rscode.exe"

#HotIf WinActive("ahk_group VimApps")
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
;!h::
;{
;	Send "{Left}"
;	Return
;}
;!j::
;{
;	Send "{Down}"
;	Return
;}
;!k::
;{
;	Send "{Up}"
;	Return
;}
;!l::
;{
;	Send "{Right}"
;	Return
;}

#HotIf WinActive("ahk_group BackslashApps")
$\::
{
	if(IMECheckHangul()){
		Send "{VK15}"
	}
	Send "\"
	return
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
