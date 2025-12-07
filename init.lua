local restoreList = {}
local fullscreenList = {}

local function anyWindowVisible()
    for _, win in ipairs(hs.window.allWindows()) do
        if win:isStandard() and not win:isMinimized() then
            return true
        end
    end
    return false
end

local function handleDesktopToggle()
    if anyWindowVisible() then
        for _, win in ipairs(hs.window.allWindows()) do
            if win:isStandard() and not win:isMinimized() then
                if win:isFullScreen() then
                    table.insert(fullscreenList, win)
                    win:setFullScreen(false)
                    hs.timer.doAfter(0.5, function()
                        win:minimize()
                    end)
                else
                    win:minimize()
                end
                table.insert(restoreList, win)
            end
        end
    else
        for _, win in ipairs(restoreList) do
            if win:isMinimized() then
                win:unminimize()
            end
        end
        hs.timer.doAfter(0.3, function()
            for _, win in ipairs(fullscreenList) do
                win:setFullScreen(true)
            end
            fullscreenList = {}
        end)
        restoreList = {}
    end
end

hs.hotkey.bind({ "alt" }, "D", handleDesktopToggle)


