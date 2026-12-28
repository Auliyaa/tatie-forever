-- The floating button and its menu.
local _, ns = ...

local Button = {}
ns.Button = Button

local SIZE = 48
local frame

local function savePosition(self)
	self:StopMovingOrSizing()
	local point, _, relativePoint, x, y = self:GetPoint()
	ns.db.position = { point, relativePoint, x, y }
end

local function restorePosition()
	local position = ns.db.position or { "CENTER", "CENTER", 0, -160 }
	frame:ClearAllPoints()
	frame:SetPoint(position[1], UIParent, position[2], position[3], position[4])
end

local function showTooltip(self)
	GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
	GameTooltip:SetText(ns.TITLE)
	GameTooltip:AddLine("Cliquez pour lancer une réflexion au hasard. Ciblez un joueur pour qu'elle lui soit adressée.", 1, 1, 1, true)
	GameTooltip:AddLine("Clic droit pour choisir. Glissez pour déplacer.", 0.7, 0.7, 0.7, true)
	GameTooltip:Show()
end

function Button:OpenMenu(owner)
	local listener = ns.Tatie:GetListener()
	MenuUtil.CreateContextMenu(owner, function(_, root)
		root:CreateTitle(ns.TITLE)
		for _, category in ipairs(ns.Tatie:GetCategories(listener)) do
			local submenu = root:CreateButton(category.name)
			submenu:SetScrollMode(500)
			submenu:CreateButton("|cffffd100Au hasard|r", function()
				ns.Tatie:Speak(ns.Tatie:PickFrom(category, listener))
			end)
			for _, phrase in ipairs(category.phrases) do
				local text, channel = ns.Tatie:Render(phrase, listener)
				if text then
					submenu:CreateButton((channel == "EMOTE" and "/me " or "") .. text, function()
						ns.Tatie:Speak(phrase)
					end)
				end
			end
		end
		root:CreateButton("Masquer le bouton", function()
			Button:SetShown(false)
			ns:Print("bouton masqué. Tapez /tatie bouton pour le retrouver.")
		end)
	end)
end

function Button:Init()
	frame = CreateFrame("Button", "TatieForeverButton", UIParent)
	frame:SetSize(SIZE, SIZE)
	frame:SetFrameStrata("MEDIUM")
	frame:SetClampedToScreen(true)

	local icon = frame:CreateTexture(nil, "BACKGROUND")
	icon:SetAllPoints()
	icon:SetTexture(ns.ICON)

	local border = frame:CreateTexture(nil, "ARTWORK")
	border:SetTexture("Interface\\Buttons\\UI-Quickslot2")
	border:SetPoint("CENTER")
	border:SetSize(SIZE * 1.75, SIZE * 1.75)

	frame:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")

	frame.cooldown = CreateFrame("Cooldown", nil, frame, "CooldownFrameTemplate")
	frame.cooldown:SetAllPoints()

	frame:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	frame:SetScript("OnClick", function(self, mouseButton)
		if mouseButton == "RightButton" then
			Button:OpenMenu(self)
		else
			ns.Tatie:Speak()
		end
	end)

	frame:SetMovable(true)
	frame:RegisterForDrag("LeftButton")
	frame:SetScript("OnDragStart", frame.StartMoving)
	frame:SetScript("OnDragStop", savePosition)
	frame:SetScript("OnEnter", showTooltip)
	frame:SetScript("OnLeave", function() GameTooltip:Hide() end)

	restorePosition()
	frame:SetShown(ns.db.showButton)
end

function Button:SetShown(shown)
	ns.db.showButton = shown
	frame:SetShown(shown)
end

function Button:ResetPosition()
	ns.db.position = nil
	restorePosition()
end

function Button:StartCooldown()
	frame.cooldown:SetCooldown(GetTime(), ns.Tatie.COOLDOWN)
end
