local addonName, PER = ...

if PER.State and PER.State.libraryIncompatible then return end

-- Library
local AWL = ArcaneWizardLibrary
local Addon = AWL:GetAddon(addonName)

-- Localization
local L = PER.Localization

-- Current module
local Options = PER.Modules.Options

-- Module imports
local Speedometer = PER.Modules.Speedometer
local Utils = PER.Modules.Utils

-- Variables
local minimapButtonProxy = setmetatable({}, {
	__index = function(_, key)
		if key == "hide" then
			return not PER.Settings.general["minimap-button"]["hide"]
		end
	end,
	__newindex = function(_, key, value)
		if key ~= "hide" then
			return
		end

		PER.Settings.general["minimap-button"]["hide"] = not value

		if value then
			Utils.minimapButton:Show(addonName)
		else
			Utils.minimapButton:Hide(addonName)
		end
	end,
})

------------------------
--- Module Functions ---
------------------------

function Options:Initialize()
	local category, layout = AWL.Settings:CreateCategory(addonName)

	layout:AddInitializer(CreateSettingsListSectionHeaderInitializer(L["options.general"]))

	-- Minimap Button
	AWL.Settings:AddCheckbox(category, {
		variableTable	= minimapButtonProxy,
		settingKey		= addonName .. "_hide",
		variableName	= "hide",
		name			= L["options.general.minimap-button.name"],
		tooltip			= L["options.general.minimap-button.tooltip"],
		default			= not PER.OPTIONS_DEFAULTS.general["minimap-button"].hide
	})

	-- Debug Mode
	AWL.Settings:AddCheckboxDropdownCombo(category, layout, {
		variableTable			= PER.Settings.general,
		checkboxSettingKey		= addonName .. "_debug-mode",
		checkboxVariableName	= "debug-mode",
		checkboxName			= L["options.general.debug-mode.name"],
		checkboxTooltip			= L["options.general.debug-mode.tooltip"],
		checkboxDefault			= PER.OPTIONS_DEFAULTS.general["debug-mode"],
		dropdownSettingKey		= addonName .. "_debug-level",
		dropdownVariableName	= "debug-level",
		dropdownName			= L["options.general.debug-mode.level.name"],
		dropdownTooltip			= L["options.general.debug-mode.level.tooltip"],
		dropdownDefault			= PER.OPTIONS_DEFAULTS.general["debug-level"],
		dropdownOptions			= {
			{value = "basic", label = L["options.general.debug-mode.level.value.basic"]},
			{value = "advanced", label = L["options.general.debug-mode.level.value.advanced"]}
		}
	})

	-- Debug History
	AWL.Settings:AddDebugHistoryButton(layout, addonName)

	layout:AddInitializer(CreateSettingsListSectionHeaderInitializer(L["options.race-tracker"]))

	-- Race Tracker: Active
	AWL.Settings:AddCheckbox(category, {
		variableTable	= PER.Settings.raceTracker,
		settingKey		= addonName .. "_race-tracker-active",
		variableName	= "active",
		name			= L["options.race-tracker.active.name"],
		tooltip			= L["options.race-tracker.active.tooltip"],
		default			= PER.OPTIONS_DEFAULTS["race-tracker"]["active"]
	})

	-- Mode
	AWL.Settings:AddDropdown(category, {
		variableTable	= PER.Settings.raceTracker,
		settingKey		= addonName .. "_mode",
		variableName	= "mode",
		name			= L["options.race-tracker.mode.name"],
		tooltip			= L["options.race-tracker.mode.tooltip"],
		default			= PER.OPTIONS_DEFAULTS["race-tracker"]["mode"],
		options			= {
			{value = 0, label = L["options.race-tracker.mode.value.0"]},
			{value = 1, label = L["options.race-tracker.mode.value.1"]},
			{value = 2, label = L["options.race-tracker.mode.value.2"]}
		}
	})

	-- Background Type
	AWL.Settings:AddDropdown(category, {
		variableTable	= PER.Settings.raceTracker,
		settingKey		= addonName .. "_background-type",
		variableName	= "background-type",
		name			= L["options.race-tracker.background-type.name"],
		tooltip			= L["options.race-tracker.background-type.tooltip"],
		default			= PER.OPTIONS_DEFAULTS["race-tracker"]["background-type"],
		options			= {
			{value = 0, label = L["options.race-tracker.background-type.value.0"]},
			{value = 1, label = L["options.race-tracker.background-type.value.1"]},
			{value = 2, label = L["options.race-tracker.background-type.value.2"]},
			{value = 3, label = L["options.race-tracker.background-type.value.3"]},
			{value = 4, label = L["options.race-tracker.background-type.value.4"]},
			{value = 7, label = L["options.race-tracker.background-type.value.7"]},
			{value = 5, label = L["options.race-tracker.background-type.value.5"]},
			{value = 6, label = L["options.race-tracker.background-type.value.6"]},
			{value = 9, label = L["options.race-tracker.background-type.value.9"]},
			{value = 8, label = L["options.race-tracker.background-type.value.8"]}
		}
	})

	-- Horizontal Shift
	AWL.Settings:AddSlider(category, {
		variableTable	= PER.Settings.raceTracker,
		settingKey		= addonName .. "_horizontal-shift",
		variableName	= "horizontal-shift",
		name			= L["options.race-tracker.horizontal-shift.name"],
		tooltip			= L["options.race-tracker.horizontal-shift.tooltip"],
		default			= PER.OPTIONS_DEFAULTS["race-tracker"]["horizontal-shift"],
		minValue		= -500,
		maxValue		= 500,
		step			= 10,
		formatter		= function(value) return value end,
	})

	-- Vertical Shift
	AWL.Settings:AddSlider(category, {
		variableTable	= PER.Settings.raceTracker,
		settingKey		= addonName .. "_vertical-shift",
		variableName	= "vertical-shift",
		name			= L["options.race-tracker.vertical-shift.name"],
		tooltip			= L["options.race-tracker.vertical-shift.tooltip"],
		default			= PER.OPTIONS_DEFAULTS["race-tracker"]["vertical-shift"],
		minValue		= -400,
		maxValue		= 400,
		step			= 10,
		formatter		= function(value) return value end,
	})

	-- Hide Area Names
	AWL.Settings:AddCheckbox(category, {
		variableTable	= PER.Settings.raceTracker,
		settingKey		= addonName .. "_hide-area-names",
		variableName	= "hide-area-names",
		name			= L["options.race-tracker.hide-area-names.name"],
		tooltip			= L["options.race-tracker.hide-area-names.tooltip"],
		default			= PER.OPTIONS_DEFAULTS["race-tracker"]["hide-area-names"]
	})

	-- Result Display
	AWL.Settings:AddCheckboxSliderCombo(category, layout, {
		variableTable			= PER.Settings.raceTracker,
		checkboxSettingKey		= addonName .. "_result-display",
		checkboxVariableName	= "result-display",
		checkboxName			= L["options.race-tracker.result-display.name"],
		checkboxTooltip			= L["options.race-tracker.result-display.tooltip"],
		checkboxDefault			= PER.OPTIONS_DEFAULTS["race-tracker"]["result-display"],

		sliderSettingKey		= addonName .. "_fadeout-delay",
		sliderVariableName		= "fadeout-delay",
		sliderName				= L["options.race-tracker.fadeout-delay.name"],
		sliderTooltip			= L["options.race-tracker.fadeout-delay.tooltip"],
		sliderDefault			= PER.OPTIONS_DEFAULTS["race-tracker"]["fadeout-delay"],
		sliderMin				= 1,
		sliderMax				= 10,
		sliderStep				= 1,
		sliderFormatter			= function(value) return value .. " " .. L["race.seconds-short"] end
	})

	layout:AddInitializer(CreateSettingsListSectionHeaderInitializer(L["options.speedometer"]))

	-- Speedometer: Visibility
	local visibilityInitializer, visibilitySetting = AWL.Settings:AddDropdown(category, {
		variableTable	= PER.Settings.speedometer,
		settingKey		= addonName .. "_speedometer-visibility",
		variableName	= "visibility",
		name			= L["options.speedometer.visibility.name"],
		tooltip			= L["options.speedometer.visibility.tooltip"],
		default			= PER.OPTIONS_DEFAULTS.speedometer.visibility,
		options			= {
			{value = "off", label = L["options.speedometer.visibility.value.off"]},
			{value = "race", label = L["options.speedometer.visibility.value.race"]},
			{value = "flight", label = L["options.speedometer.visibility.value.flight"]},
			{value = "both", label = L["options.speedometer.visibility.value.both"]}
		},
		isNew			= true,
		onClick			= Speedometer.ApplySettings
	})

	local function IsSpeedometerEnabled() return visibilitySetting:GetValue() ~= "off" end

	-- Speedometer: Show Value
	AWL.Settings:AddCheckbox(category, {
		variableTable	= PER.Settings.speedometer,
		settingKey		= addonName .. "_speedometer-show-value",
		variableName	= "show-value",
		name			= L["options.speedometer.show-value.name"],
		tooltip			= L["options.speedometer.show-value.tooltip"],
		default			= PER.OPTIONS_DEFAULTS.speedometer["show-value"],
		parentInit		= visibilityInitializer,
		parentCondition	= IsSpeedometerEnabled,
		onClick			= Speedometer.ApplySettings
	})

	-- Speedometer: Horizontal Shift
	AWL.Settings:AddSlider(category, {
		variableTable	= PER.Settings.speedometer,
		settingKey		= addonName .. "_speedometer-horizontal-shift",
		variableName	= "horizontal-shift",
		name			= L["options.speedometer.horizontal-shift.name"],
		tooltip			= L["options.speedometer.horizontal-shift.tooltip"],
		default			= PER.OPTIONS_DEFAULTS.speedometer["horizontal-shift"],
		minValue		= -500,
		maxValue		= 500,
		step			= 10,
		formatter		= function(value) return value end,
		parentInit		= visibilityInitializer,
		parentCondition	= IsSpeedometerEnabled,
		onClick			= Speedometer.ApplySettings
	})

	-- Speedometer: Vertical Shift
	AWL.Settings:AddSlider(category, {
		variableTable	= PER.Settings.speedometer,
		settingKey		= addonName .. "_speedometer-vertical-shift",
		variableName	= "vertical-shift",
		name			= L["options.speedometer.vertical-shift.name"],
		tooltip			= L["options.speedometer.vertical-shift.tooltip"],
		default			= PER.OPTIONS_DEFAULTS.speedometer["vertical-shift"],
		minValue		= -400,
		maxValue		= 400,
		step			= 10,
		formatter		= function(value) return value end,
		parentInit		= visibilityInitializer,
		parentCondition	= IsSpeedometerEnabled,
		onClick			= Speedometer.ApplySettings
	})

	layout:AddInitializer(CreateSettingsListSectionHeaderInitializer(L["options.race-time-overview"]))

	-- Race Time Overview: Active
	AWL.Settings:AddCheckbox(category, {
		variableTable	= PER.Settings.raceTimeOverview,
		settingKey		= addonName .. "_race-time-overview-active",
		variableName	= "active",
		name			= L["options.race-time-overview.active.name"],
		tooltip			= L["options.race-time-overview.active.tooltip"],
		default			= PER.OPTIONS_DEFAULTS["race-time-overview"]["active"]
	})

	-- Profiles Section
	AWL.Settings:AddProfilesSection(layout, {
		useAccountProfile			= Addon:IsAccountProfile(),
		onSwitchProfile				= function()
			Addon:ToggleProfileMode()
			ReloadUI()
		end,
		onDeleteCharacterProfiles	= function()
			Addon:ResetAllCharacterProfiles()
			ReloadUI()
		end
	})

	-- About Section
	AWL.Settings:AddAboutSection(layout, addonName, PER.CHANGELOG, Utils.OpenHelp)

	Settings.RegisterAddOnCategory(category)

	Addon:SetMainCategoryId(category:GetID())
end
