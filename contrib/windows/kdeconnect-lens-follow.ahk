#Requires AutoHotkey v2.0
#SingleInstance Force
; Make the Windows 11 Magnifier lens follow pointer moves made by KDE Connect.
;
; KDE Connect for Windows moves the pointer with SetCursorPos, which does not
; create a "mouse moved" input event, so Magnifier does not notice the move.
; This script checks the pointer position 30 times a second. When it changed,
; it sends a real "move to the same spot" mouse event, which Magnifier sees.
; It never moves the pointer anywhere new.
;
; To stop it: right-click the green "H" icon in the taskbar tray and choose Exit.

CoordMode "Mouse", "Screen"
SendMode "Input"

global lastX := -1, lastY := -1

SetTimer CheckPointer, 30

CheckPointer() {
    global lastX, lastY
    MouseGetPos &x, &y
    if (x = lastX && y = lastY)
        return
    MouseMove x, y, 0          ; real input event, same position
    MouseGetPos &lastX, &lastY ; remember where it really is now (avoids loops)
}
