local function run(saved)
    METRIC8_NoTHXDB = saved
    local addon, frames, visible = {}, {}, {}
    UIParent, TalentMicroButton, UISpecialFrames, SlashCmdList = {}, {}, {}, {}
    TALENT_MICRO_BUTTON_UNSPENT_TALENTS = "Localized reminder"
    local target = TALENT_MICRO_BUTTON_UNSPENT_TALENTS
    visible[target] = true
    visible.other = true
    HelpTip = {HideAllSystem = function(_, system, text)
        assert(system == "MicroButtons" and text == target)
        visible[text] = nil
    end}
    local hook
    function hooksecurefunc(name, fn) assert(name == "MainMenuMicroButton_ShowAlert"); hook = fn end
    local widget = {}
    local meta = {__index=function(_,k) return widget[k] or function() end end}
    function CreateFrame(kind, name)
        local frame = setmetatable({shown=true, scripts={}},meta)
        frames[kind] = frame
        if name then _G[name] = frame end
        return frame
    end
    function widget:SetScript(k,fn) self.scripts[k]=fn end
    function widget:CreateFontString() return CreateFrame("FontString") end
    function widget:GetStringWidth() return 130 end
    function widget:Hide() self.shown=false end
    function widget:IsShown() return self.shown end
    function widget:SetShown(value) self.shown=value; if value then self.scripts.OnShow() end end
    function widget:SetChecked(value) self.checked=value end
    function widget:GetChecked() return self.checked end
    CORE("METRIC8_NoTHX",addon)
    OPTIONS("METRIC8_NoTHX",addon)
    local loader = frames.Frame
    loader.scripts.OnEvent(loader,"ADDON_LOADED","Other")
    assert(hook == nil)
    loader.scripts.OnEvent(loader,"ADDON_LOADED","METRIC8_NoTHX")
    local initial = METRIC8_NoTHXDB.blockUnspentTalents
    assert(initial == (saved == nil or saved.blockUnspentTalents))
    assert((visible[target] == nil) == initial)
    SlashCmdList.METRIC8NOTHX()
    local check = frames.CheckButton
    assert(frames.Frame.shown and check.checked == initial)
    for _,enabled in ipairs({false,true}) do
        visible[target] = true
        check.checked=enabled
        check.scripts.OnClick(check)
        assert((visible[target] == nil) == enabled)
        visible[target] = true
        hook({},target); hook(TalentMicroButton,"other")
        assert(visible[target])
        hook(TalentMicroButton,target)
        assert((visible[target] == nil) == enabled and visible.other)
        assert(METRIC8_NoTHXDB.blockUnspentTalents == enabled)
    end
    SlashCmdList.METRIC8NOTHX(); assert(not frames.Frame.shown)
    SlashCmdList.METRIC8NOTHX(); assert(frames.Frame.shown and check.checked)
end
run(nil)
run({blockUnspentTalents=false})
