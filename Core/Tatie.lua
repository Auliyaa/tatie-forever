-- Picks a phrase that suits the player in front of us, and says it.
--
-- Outdoors, the game only accepts an addon's SAY and EMOTE messages while it is
-- handling a real key press or click. So everything here starts from the button,
-- the menu, the key binding or a typed command, never from a timer or an event.
local ADDON, ns = ...

local Tatie = {}
ns.Tatie = Tatie

Tatie.COOLDOWN = 2          -- seconds between two phrases, to stay on the right side of spam
local CLASS_CHANCE = 0.3    -- how often a phrase about the class of the player comes up
local OWN_CHANCE = 0.2      -- how often one of this character's own phrases does

local lastTime

-- Who are we talking to? ------------------------------------------------------

-- The game may hide some facts about units behind "secret" values, which raise an
-- error when an addon looks at them. Treat those as unknown.
local function readable(value)
	if issecretvalue(value) then return nil end
	return value
end

--- The player under the mouse, or else the target: { name =, class =, female = }.
-- nil when there is none. Fields the game keeps secret are left out.
function Tatie:GetListener()
	for _, unit in ipairs({ "mouseover", "target" }) do
		if readable(UnitIsPlayer(unit)) and not readable(UnitIsUnit(unit, "player")) then
			return {
				name = readable((UnitName(unit))),
				class = readable((select(2, UnitClass(unit)))),
				female = readable(UnitSex(unit)) == 3,
			}
		end
	end
end

-- Phrases ---------------------------------------------------------------------

local function startsWithVowel(name)
	-- \195 starts the accented letters of Latin names; all are vowels but Ç and Ñ
	return name:find("^[AEIOUaeiou]") or name:find("^\195[^\135\145\167\177]")
end

--- Fill in a phrase for the listener. Returns the text and its channel, or nil
-- if the phrase needs a name and there is none.
function Tatie:Render(phrase, listener)
	local name = listener and listener.name
	local text = phrase:gsub("%[(.-)%]", name and "%1" or "")
	if text:find("{nom}", 1, true) and not name then return nil end
	text = text:gsub("{([^{}/]*)/([^{}/]*)}", listener and listener.female and "%2" or "%1")
	if name and startsWithVowel(name) then text = text:gsub("de {nom}", "d'{nom}") end
	text = text:gsub("{nom}", function() return name end)
	local emote = text:match("^/me%s+(.+)$")
	return emote or text, emote and "EMOTE" or "SAY"
end

local function isOurs(category)
	return (UnitName("player") or ""):lower():find(category.tatie, 1, true) ~= nil
end

--- The categories this character can use on this listener.
function Tatie:GetCategories(listener)
	local list = {}
	for _, category in ipairs(ns.categories) do
		local fits = true
		if category.class then fits = listener ~= nil and listener.class == category.class end
		if category.tatie then fits = isOurs(category) end
		if fits then list[#list + 1] = category end
	end
	return list
end

-- Draw a phrase from these categories; none repeats until all were said.
local function draw(categories, listener)
	local fresh, all = {}, {}
	for _, category in ipairs(categories) do
		for _, phrase in ipairs(category.phrases) do
			if Tatie:Render(phrase, listener) then
				all[#all + 1] = phrase
				if not ns.db.said[phrase] then fresh[#fresh + 1] = phrase end
			end
		end
	end
	if #fresh == 0 then
		for _, phrase in ipairs(all) do ns.db.said[phrase] = nil end
		fresh = all
	end
	if #fresh > 0 then return fresh[math.random(#fresh)] end
end

--- A random phrase for this listener.
function Tatie:Pick(listener)
	local general, class, own = {}, {}, {}
	for _, category in ipairs(self:GetCategories(listener)) do
		local group = category.class and class or category.tatie and own or general
		group[#group + 1] = category
	end
	local roll = math.random()
	if #class > 0 and roll < CLASS_CHANCE then return draw(class, listener) end
	if #own > 0 and roll >= 1 - OWN_CHANCE then return draw(own, listener) end
	return draw(general, listener)
end

--- A random phrase from a single category.
function Tatie:PickFrom(category, listener)
	return draw({ category }, listener)
end

-- Speaking --------------------------------------------------------------------

--- Say a phrase, or a random one. Must run from a key press or a click.
function Tatie:Speak(phrase)
	local now = GetTime()
	if lastTime and now - lastTime < self.COOLDOWN then return end
	if C_ChatInfo.InChatMessagingLockdown and C_ChatInfo.InChatMessagingLockdown() then
		ns:Print("le jeu n'autorise pas les messages d'addon ici pour le moment.")
		return
	end
	local listener = self:GetListener()
	phrase = phrase or self:Pick(listener)
	local text, channel = self:Render(phrase, listener)
	if not text then
		ns:Print("cette phrase a besoin d'un joueur ciblé.")
		return
	end
	lastTime = now
	ns.db.said[phrase] = true
	C_ChatInfo.SendChatMessage(text, channel)
	ns.Button:StartCooldown()
end

--- Show a random phrase to the player only.
function Tatie:Preview()
	local listener = self:GetListener()
	local text, channel = self:Render(self:Pick(listener), listener)
	ns:Print("|cffffffff" .. (channel == "EMOTE" and "/me " or "") .. text .. "|r")
end

function Tatie:Init()
	local events = CreateFrame("Frame")
	events:RegisterEvent("ADDON_ACTION_BLOCKED")
	events:SetScript("OnEvent", function(_, _, name)
		if name == ADDON then ns:Print("le jeu a refusé le message.") end
	end)
end

-- Key binding, see Bindings.xml
BINDING_HEADER_TATIEFOREVER = ns.TITLE
BINDING_NAME_TATIEFOREVER_SPEAK = "Lancer une réflexion de tatie"
function TatieForever_Speak()
	Tatie:Speak()
end
