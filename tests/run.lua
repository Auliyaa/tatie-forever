-- Run from the repository root: lua5.1 tests/run.lua
-- Loads the real addon files into a small fake of the game, which refuses SAY
-- and EMOTE outside a key press or click exactly as the outdoor world does.

local failures, checks = 0, 0
local function check(condition, message)
	checks = checks + 1
	if not condition then
		failures = failures + 1
		io.write("FAIL  ", message, "\n")
	end
end

-- Fake game -------------------------------------------------------------------

local game
local SECRET = setmetatable({}, { __tostring = function() error("secret value used") end })

local function newFrame()
	local frame = { scripts = {}, events = {}, shown = true }
	local methods = {}
	function methods:SetScript(name, fn) self.scripts[name] = fn end
	function methods:RegisterEvent(name) self.events[name] = true end
	function methods:UnregisterEvent(name) self.events[name] = nil end
	function methods:SetShown(shown) self.shown = shown end
	function methods:SetCooldown() game.cooldowns = game.cooldowns + 1 end
	function methods:GetPoint() return "TOP", nil, "TOP", 1, 2 end
	function methods:CreateTexture() return newFrame() end
	return setmetatable(frame, { __index = function(_, key)
		return methods[key] or function() end
	end })
end

local function newMenu(text, onClick)
	local menu = { text = text, click = onClick, children = {}, order = {} }
	function menu:CreateTitle() end
	function menu:SetScrollMode() end
	function menu:CreateButton(label, callback)
		self.children[label] = newMenu(label, callback)
		self.order[#self.order + 1] = label
		return self.children[label]
	end
	return menu
end

local function newGame(options)
	options = options or {}
	game = { time = 0, frames = {}, chat = {}, printed = {}, units = {}, blocked = 0,
		cooldowns = 0, hardware = false, lockdown = false }
	game.units.player = { name = options.player or "Tatie Crousty", class = "PALADIN", sex = 3, player = true }

	TatieForeverDB = options.db
	UIParent, GameTooltip = newFrame(), newFrame()
	SlashCmdList = {}
	function CreateFrame(_, name)
		local frame = newFrame()
		game.frames[#game.frames + 1] = frame
		if name then _G[name] = frame end
		return frame
	end
	function GetTime() return game.time end
	function issecretvalue(value) return value == SECRET end
	print = function(text) game.printed[#game.printed + 1] = text end
	local function unit(id) return game.units[id] or {} end
	function UnitIsPlayer(id) return unit(id).player or false end
	function UnitIsUnit(a, b) return unit(a) == unit(b) end
	function UnitName(id) return unit(id).name end
	function UnitClass(id) return "localized", unit(id).class end
	function UnitSex(id) return unit(id).sex end
	C_ChatInfo = {
		InChatMessagingLockdown = function() return game.lockdown end,
		SendChatMessage = function(message, channel)
			assert(channel == "SAY" or channel == "EMOTE", "unexpected channel")
			if not game.hardware then
				game.blocked = game.blocked + 1
				game.fire("ADDON_ACTION_BLOCKED", "TatieForever", "SendChatMessage()")
				return
			end
			game.chat[#game.chat + 1] = { text = message, channel = channel }
		end,
	}
	MenuUtil = { CreateContextMenu = function(owner, generator)
		game.menu = newMenu()
		generator(owner, game.menu)
	end }

	function game.fire(event, ...)
		for _, frame in ipairs(game.frames) do
			if frame.events[event] and frame.scripts.OnEvent then frame.scripts.OnEvent(frame, event, ...) end
		end
	end
	function game.press(fn, ...)
		game.hardware = true
		fn(...)
		game.hardware = false
	end
	function game.click(button)
		game.press(TatieForeverButton.scripts.OnClick, TatieForeverButton, button or "LeftButton")
	end
	function game.slash(text) game.press(SlashCmdList.TATIEFOREVER, text) end
	function game.last() return game.chat[#game.chat] end

	local ns = {}
	for line in io.lines("TatieForever.toc") do
		local path = line:match("^(%a[%w\\]*%.lua)%s*$")
		if path then assert(loadfile((path:gsub("\\", "/"))))("TatieForever", ns) end
	end
	game.fire("ADDON_LOADED", "TatieForever")
	return ns
end

-- Phrases ---------------------------------------------------------------------

local CLASSES = { "WARRIOR", "PALADIN", "HUNTER", "ROGUE", "PRIEST", "SHAMAN", "MAGE", "WARLOCK", "DRUID" }
local LISTENERS = {
	{ label = "nobody" },
	{ label = "a man", listener = { name = "Bob", female = false } },
	{ label = "a woman", listener = { name = ("É"):rep(12), female = true } },
	{ label = "a nameless player", listener = { female = false } },
}

local ns = newGame()
local seen, total = {}, 0
for _, category in ipairs(ns.categories) do
	check(#category.phrases > 0, category.name .. ": empty")
	if arg and arg[1] == "-v" then io.write("\n", category.name, "\n") end
	for _, phrase in ipairs(category.phrases) do
		total = total + 1
		check(not seen[phrase], "said twice: " .. phrase)
		seen[phrase] = true
		for _, case in ipairs(LISTENERS) do
			local text, channel = ns.Tatie:Render(phrase, case.listener)
			local name = case.listener and case.listener.name
			if not text then
				check(not name and phrase:find("{nom}", 1, true), "lost for " .. case.label .. ": " .. phrase)
			else
				check(#text <= 255, "too long for the chat: " .. text)
				check(not text:find("[%[%]{}|%%]"), "leftover markup: " .. text)
				check(not text:find("  ") and not text:find(" [%.,]") , "odd spacing: " .. text)
				check(text:match("[%.!?»*]\"?$"), "no final punctuation: " .. text)
				check((phrase:sub(1, 3) == "/me") == (channel == "EMOTE"), "wrong channel: " .. phrase)
				if arg and arg[1] == "-v" and case.label == "a man" then
					io.write("  ", channel == "EMOTE" and "/me " or "", text, "\n")
				end
			end
		end
	end
end
local classes = {}
for _, category in ipairs(ns.categories) do if category.class then classes[category.class] = true end end
for _, class in ipairs(CLASSES) do check(classes[class], "nothing for " .. class) end

local function render(phrase, listener) return (ns.Tatie:Render(phrase, listener)) end
check(render("T'es {tout/toute} maigre !") == "T'es tout maigre !", "masculine by default")
check(render("T'es {tout/toute} petit{/e}.", { female = true }) == "T'es toute petite.", "feminine")
check(render("/me fait un bisou[ à {nom}].") == "fait un bisou.", "optional part left out")
check(render("/me fait un bisou[ à {nom}].", { name = "Bob" }) == "fait un bisou à Bob.", "optional part kept")
check(render("La joue de {nom}.", { name = "Arthur" }) == "La joue d'Arthur.", "elision")
check(render("La joue de {nom}.", { name = "Élune" }) == "La joue d'Élune.", "elision before an accent")
check(render("La joue de {nom}.", { name = "Çabob" }) == "La joue de Çabob.", "no elision before Ç")

-- Speaking --------------------------------------------------------------------

ns = newGame()
game.click()
check(#game.chat == 1 and game.cooldowns == 1, "a click speaks")
game.click()
check(#game.chat == 1, "not twice in a row")
game.time = 2
game.press(TatieForever_Speak)
check(#game.chat == 2, "the key binding speaks")
game.time = 4
game.slash("")
check(#game.chat == 3 and game.blocked == 0, "/tatie speaks")
game.time = 6
TatieForever_Speak()
check(game.blocked == 1 and game.printed[#game.printed]:find("refusé"), "a refusal is reported")
game.time, game.lockdown = 8, true
game.click()
check(#game.chat == 3, "silent when the game forbids messages")
game.slash("test")
check(#game.chat == 3, "the preview is private")

-- No repeat until every phrase was said, even after a reload
local function count(ns, wanted)
	local n = 0
	for _, category in ipairs(ns.categories) do
		if wanted(category) then
			for _, phrase in ipairs(category.phrases) do
				if ns.Tatie:Render(phrase) then n = n + 1 end
			end
		end
	end
	return n
end
ns = newGame({ player = "Bob" })
local general = count(ns, function(category) return not category.class and not category.tatie end)
local said = {}
for i = 1, general do
	if i == 50 then
		ns = newGame({ player = "Bob", db = TatieForeverDB })
	end
	game.time = i * 2
	game.click()
	check(not said[game.last().text], "repeated too soon: " .. game.last().text)
	said[game.last().text] = true
end
game.time = game.time + 2
game.click()
check(said[game.last().text], "starts again once all were said")

-- Who is spoken to ------------------------------------------------------------

ns = newGame()
check(ns.Tatie:GetListener() == nil, "nobody")
game.units.target = { name = "Hogger", class = "WARRIOR", sex = 2, player = false }
check(ns.Tatie:GetListener() == nil, "not a monster")
game.units.target = game.units.player
check(ns.Tatie:GetListener() == nil, "not oneself")
game.units.target = { name = "Bob", class = "DRUID", sex = 2, player = true }
check(ns.Tatie:GetListener().name == "Bob", "the target")
game.units.mouseover = { name = "Alice", class = "MAGE", sex = 3, player = true }
local listener = ns.Tatie:GetListener()
check(listener.name == "Alice" and listener.female and listener.class == "MAGE", "the mouse comes first")
game.units.mouseover = { name = SECRET, class = SECRET, sex = SECRET, player = true }
listener = ns.Tatie:GetListener()
check(listener and not listener.name and not listener.class, "secret facts are left out")
for i = 1, 100 do game.time = i * 2 game.click() end
check(#game.chat == 100, "and don't stop a tatie")
game.units.mouseover = { player = SECRET }
check(ns.Tatie:GetListener().name == "Bob", "a secret unit is skipped")

-- Class phrases and phrases of one tatie
local function names(player, listener)
	ns = newGame({ player = player })
	local list = {}
	for _, category in ipairs(ns.Tatie:GetCategories(listener)) do list[category.name] = true end
	return list
end
local list = names("Tatie Crousty", { class = "DRUID" })
check(list["Pour ce druide"] and not list["Pour ce mage"], "phrases for the right class")
check(list["Spécial Crousty"] and not list["Spécial Flette"], "Crousty has her own")
check(names("Tatieroflan")["Spécial Roflan"], "Roflan too")
check(names("Tatie Flette")["Spécial Flette"], "and Flette")
check(not names("Bob")["Spécial Flette"], "but not Bob")

-- Menu and button -------------------------------------------------------------

ns = newGame()
game.units.target = { name = "Bob", class = "DRUID", sex = 2, player = true }
game.click("RightButton")
check(#game.chat == 0, "opening the menu says nothing")
game.press(game.menu.children["Les études et le travail"].children["Alors, c'est pour quand le bac ?"].click)
check(game.last().text == "Alors, c'est pour quand le bac ?", "a chosen phrase")
game.time = 2
game.press(game.menu.children["Pour ce druide"].children["|cffffd100Au hasard|r"].click)
check(#game.chat == 2, "a random phrase of a category")
game.menu.children["Masquer le bouton"].click()
check(not TatieForeverButton.shown, "button hidden")
ns = newGame({ db = TatieForeverDB })
check(not TatieForeverButton.shown, "and stays hidden")
game.slash("bouton")
check(TatieForeverButton.shown, "and comes back")
for _, command in ipairs({ "aide", "reset", "TEST", "nonsense" }) do
	check(pcall(game.slash, command), "/tatie " .. command .. " fails")
end

io.write(("%d phrases, %d checks, %d failures\n"):format(total, checks, failures))
if failures > 0 then error("tests failed", 0) end
