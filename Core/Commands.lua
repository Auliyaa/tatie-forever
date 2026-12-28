-- /tatie
local _, ns = ...

local commands = {}

commands[""] = function() ns.Tatie:Speak() end
function commands.test() ns.Tatie:Preview() end
function commands.bouton() ns.Button:SetShown(not ns.db.showButton) end

function commands.reset()
	ns.Button:ResetPosition()
	ns.Button:SetShown(true)
end

function commands.aide()
	ns:Print("commandes :")
	for _, line in ipairs({
		{ "", "lancer une réflexion au hasard" },
		{ " test", "la même chose, mais vous seul la voyez" },
		{ " bouton", "afficher ou masquer le bouton" },
		{ " reset", "remettre le bouton à sa place" },
	}) do
		print(("  |cffffd100/tatie%s|r  %s"):format(line[1], line[2]))
	end
end

SLASH_TATIEFOREVER1 = "/tatie"
SlashCmdList.TATIEFOREVER = function(input)
	local command = commands[input:lower():match("^%s*(%S*)")] or commands.aide
	command()
end
