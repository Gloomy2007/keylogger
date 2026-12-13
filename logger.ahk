#Requires AutoHotkey v2.0

logPath := "C:\Users\68725\Documents\testhello.txt"

keys := [
    "a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m",
    "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z",
    "0", "1", "2", "3", "4", "5", "6", "7", "8", "9",
    "Space", "Enter", "BackSpace", "Tab", "Escape"
]

RecordKey(keyName, *) {
    global logPath
    timestamp := FormatTime(, "yyyy-MM-dd HH:mm:ss")
    FileAppend(timestamp " | " keyName "`n", logPath, "UTF-8")
}

for k in keys {
    Hotkey("~*" . k, RecordKey.Bind(k))
}

^Esc::ExitApp()