local cursorVisible = false

bindKey("m", "down", function()
    cursorVisible = not cursorVisible
    showCursor(cursorVisible)
end)