local ADDON, ns = ...

ns.ADDON = ADDON
ns.TITLE = "Tatie Forever"
ns.ICON = "Interface\\Icons\\INV_ValentinesCandy"

-- Phrases ---------------------------------------------------------------------

ns.categories = {} -- { { name =, class =, tatie =, phrases = { text, ... } }, ... }

--- Declare a category of phrases, one per line. The syntax is in the README.
-- info.name:  how the category is listed in the menu
-- info.class: only for players of this class ("DRUID", "MAGE"...)
-- info.tatie: only for the character whose name contains this, in lowercase
function ns:AddPhrases(info, text)
	info.phrases = {}
	for line in text:gmatch("[^\r\n]+") do
		line = line:match("^%s*(.-)%s*$")
		if line ~= "" then info.phrases[#info.phrases + 1] = line end
	end
	self.categories[#self.categories + 1] = info
end

-- Helpers ---------------------------------------------------------------------

function ns:Print(message)
	print("|cffff80c0" .. self.TITLE .. " :|r " .. message)
end

-- Startup ---------------------------------------------------------------------

local loader = CreateFrame("Frame")
loader:RegisterEvent("ADDON_LOADED")
loader:SetScript("OnEvent", function(self, _, name)
	if name ~= ADDON then return end
	self:UnregisterEvent("ADDON_LOADED")

	TatieForeverDB = TatieForeverDB or {}
	ns.db = TatieForeverDB
	ns.db.said = ns.db.said or {} -- [phrase] = true, until all have been said
	if ns.db.showButton == nil then ns.db.showButton = true end

	ns.Tatie:Init()
	ns.Button:Init()
end)
