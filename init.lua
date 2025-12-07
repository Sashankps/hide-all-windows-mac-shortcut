local restoreList = {}

local function anyWindowVisible()
    for _, win in ipairs(hs.window.visibleWindows()) do
        if win:isStandard() and not win:isMinimized() then
            return true
        end
    end
    return false
end

local function handleDesktopToggle()
    if anyWindowVisible() then
        for _, win in ipairs(hs.window.visibleWindows()) do
            if win:isStandard() and not win:isMinimized() then
                win:minimize()
                table.insert(restoreList, win)
            end
        end
    else
        for _, win in ipairs(restoreList) do
            if win:isMinimized() then
                win:unminimize()
            end
        end
        restoreList = {}
    end
end

hs.hotkey.bind({ "alt" }, "D", handleDesktopToggle)


