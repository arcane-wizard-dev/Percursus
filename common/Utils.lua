local addonName, PER = ...

if PER.State and PER.State.libraryIncompatible then return end

-- Library
local AWL = ArcaneWizardLibrary
local Addon = AWL:GetAddon(addonName)

-- Localization
local L = PER.Localization

-- Current module
local Utils = PER.Modules.Utils

-----------------------
--- Local Functions ---
-----------------------

local function PrintChatMessage(color, prefix, msg)
	DEFAULT_CHAT_FRAME:AddMessage(color:WrapTextInColorCode(prefix .. ": ") .. tostring(msg))
end

------------------------
--- Module Functions ---
------------------------

function Utils:PrintMessage(msg)
	PrintChatMessage(NORMAL_FONT_COLOR, addonName, msg)
end

function Utils:PrintDebug(msg, ...)
	if not PER.Settings.general["debug-mode"] then return end

	Addon:PrintDebug(msg, ...)
end

function Utils:PrintDebugAdvanced(msg, ...)
	if not PER.Settings.general["debug-mode"] or PER.Settings.general["debug-level"] ~= "advanced" then return end

	Addon:PrintDebug(msg, ...)
end

function Utils.OpenHelp()
	AWL.Frames:OpenSlashHelp(addonName, {SLASH_Percursus1, SLASH_Percursus2}, {
		{name = "overview", description = L["help.overview"]},
		{name = "log"},
		{name = "version"},
		{name = "profile"}
	}, {
		{id = "PER-001", question = L["help.faq.personal-best.question"], answer = L["help.faq.personal-best.answer"]},
		{id = "PER-002", question = L["help.faq.all-races.question"], answer = L["help.faq.all-races.answer"]},
		{id = "PER-003", question = L["help.faq.medal-countdown.question"], answer = L["help.faq.medal-countdown.answer"]},
		{id = "PER-004", question = L["help.faq.speed-countdown.question"], answer = L["help.faq.speed-countdown.answer"]},
		{id = "PER-005", question = L["help.faq.outside-races.question"], answer = L["help.faq.outside-races.answer"]}
	})
end

function Utils:OpenSettings()
	if not Addon:OpenCategory() then
		self:PrintDebug("In combat. The options menu cannot be opened.")

		return false
	end

	return true
end

function Utils:InitializeDatabase()
	local dbInit = Addon:InitializeOptions({
		databaseName = "Percursus_Options_v4",
		defaults = PER.OPTIONS_DEFAULTS,
		onOpenSettings = function()
			return self:OpenSettings()
		end
	})

	if not dbInit then
		return nil
	end

	AWL.Utils:MergeMissingTableEntries(dbInit.settings, {speedometer = PER.OPTIONS_DEFAULTS.speedometer})
	PER.Settings.speedometer = dbInit.settings.speedometer
	PER.Settings.global = dbInit.global
	PER.Settings.general = dbInit.settings["general"]
	PER.Settings.raceTimeOverview = dbInit.settings["race-time-overview"]
	PER.Settings.raceTracker = dbInit.settings["race-tracker"]
	AWL.Utils:MergeMissingTableEntries(PER.Settings.raceTimeOverview, PER.OPTIONS_DEFAULTS["race-time-overview"])

	return dbInit
end

function Utils:InitializeMinimapButton()
	self.minimapButton = Addon:RegisterMinimapButton({
		db = PER.Settings.general["minimap-button"],
		tooltip = L["minimap-button.tooltip"],
		onLeftClick = function()
			PER.Modules.RaceTimeOverview:ToggleAllOverview()
		end
	})
end
