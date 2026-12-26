-- Run from addons/nothx. The original mock expects two preloaded chunks.
local root = "src/METRIC8_NoTHX/"
local files = {}
for line in io.lines(root .. "METRIC8_NoTHX.toc") do
    local file = line:match("^%s*([^#%s].-%.lua)%s*$")
    if file then files[#files + 1] = file end
end
assert(#files == 2 and files[1] == "NoTHX.lua" and files[2] == "Options.lua",
    "NoTHX load order changed. Review the test harness against the TOC.")
CORE = assert(loadfile(root .. files[1]))
OPTIONS = assert(loadfile(root .. files[2]))
dofile("tests/mock.lua")

-- The mock compares against a mutable settings table. Check the persisted
-- opt-out separately, including the absence of a startup dismissal.
local loader
CreateFrame = function()
    loader = {
        RegisterEvent = function() end,
        UnregisterEvent = function() end,
        SetScript = function(_, _, fn) loader.onEvent = fn end,
    }
    return loader
end
METRIC8_NoTHXDB = {blockUnspentTalents = false}
HelpTip.HideAllSystem = function() error("unexpected dismissal") end
CORE("METRIC8_NoTHX", {})
loader:onEvent("ADDON_LOADED", "METRIC8_NoTHX")
assert(METRIC8_NoTHXDB.blockUnspentTalents == false, "saved opt-out lost")
for _, message in ipairs({false, ""}) do
    TALENT_MICRO_BUTTON_UNSPENT_TALENTS = message or nil
    METRIC8_NoTHXDB = {}
    CORE("METRIC8_NoTHX", {})
    loader:onEvent("ADDON_LOADED", "METRIC8_NoTHX")
    assert(METRIC8_NoTHXDB.blockUnspentTalents == true)
end
print("NoTHX mock checks passed")
