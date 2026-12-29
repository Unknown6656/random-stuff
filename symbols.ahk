#Requires AutoHotkey v2.0
#SingleInstance Force

altGrDown := false
comboFired := false

; ---------- AltGr (Right Alt) watcher ----------
; ~ = non-blocking, so normal AltGr+key combos (@, {, }, \, etc. on a Swiss layout)
; keep working exactly as before. We only ever ADD a Context Menu press on top.
~RAlt::
{
    global altGrDown, comboFired
    altGrDown := true
    if GetKeyState("RCtrl", "P") && !comboFired {
        comboFired := true
        Send("{Blind}{RCtrl Up}")   ; cancel the ctrl-hold started by the Copilot key
        Send("{AppsKey}")
    }
}

~RAlt Up::
{
    global altGrDown, comboFired
    altGrDown := false
    comboFired := false
}

; ---------- Copilot key (physically sends Shift+Win+F23) ----------
*<+<#F23::
{
    global altGrDown, comboFired
    if (altGrDown && !comboFired) {
        comboFired := true
        Send("{Blind}{LShift Up}{LWin Up}")
        Send("{AppsKey}")
    } else {
        Send("{Blind}{LShift Up}{LWin Up}{RCtrl Down}")
    }
}

*<+<#F23 Up::
{
    global comboFired
    if !comboFired
        Send("{RCtrl Up}")
    comboFired := false
}


; AltGr (Right Alt) + s -> ß, AltGr+Shift+s -> ẞ
<^>!s::Send "ß"
<^>!+s::Send "ẞ"
<^>!t::Send "™"
<^>!c::Send "©"
<^>!r::Send "®"
