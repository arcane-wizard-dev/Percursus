local addonName, PER = ...

if PER.State and PER.State.libraryIncompatible then return end

local version = C_AddOns.GetAddOnMetadata(addonName, "Version") or ""
local buildDate = C_AddOns.GetAddOnMetadata(addonName, "X-BuildDate") or ""

PER.CHANGELOG = {
	notices = {},
	-- BEGIN GENERATED CHANGELOG
	{
		version = version,
		date = buildDate ~= "" and buildDate or nil,
		entries = {
			"Added: Chat commands to open the debug history (log), show version information (version), and check the active profile (profile)",
			"Requires Arcane Wizard: Library revision 11 or later"
		}
	},
	{
		version = "v2.53",
		date = "2026-12-17",
		entries = {
			"Added: TOC version for patch 12.2.0 [retail]"
		}
	},
	{
		version = "v2.52",
		date = "2026-12-13",
		entries = {
			"Added: More questions and answers in the in-game help window",
			"Updated: deDE, enUS, ruRU, zhCN localizations"
		}
	},
	{
		version = "v2.51",
		date = "2026-12-07",
		entries = {
			"Changed: Chat commands now ignore capitalization"
		}
	},
	{
		version = "v2.50",
		date = "2026-12-02",
		entries = {
			"Removed: TOC version for patch 12.1.5 [retail]"
		}
	},
	{
		version = "v2.49",
		date = "2026-11-28",
		entries = {
			"Added: View and copy the last 250 debug messages from the addon settings, even after a reload or logout",
			"Requires Arcane Wizard: Library revision 9 or later"
		}
	},
	{
		version = "v2.48",
		date = "2026-11-25",
		entries = {
			"Added: Speedometer - Shows your speed during Skyriding races, on flights outside races, or both, with an optional numeric readout from 0 to 100",
			"Added: In-game help answers common questions and explains each chat command. Open it from the addon settings or type the addon's slash command followed by 'help'",
			"Updated: Race times for the area 'Forbidden Reach'",
			"Updated: deDE, enUS, ruRU, zhCN localizations",
			"Requires Arcane Wizard: Library revision 8 or later"
		}
	},
	{
		version = "v2.47",
		date = "2026-11-17",
		entries = {
			"Added: A help command lists available slash commands, and unknown commands show a hint in chat",
			"Requires Arcane Wizard: Library revision 6 or later"
		}
	},
	{
		version = "v2.46",
		date = "2026-11-14",
		entries = {
			"Changed: Reduced repeated quest searches and text updates in the Race Tracker",
			"Changed: Reduced repeated best-time queries, width calculations, and layout updates in race overviews",
			"Minor code adjustments"
		}
	},
	{
		version = "v2.45",
		date = "2026-11-10",
		entries = {
			"Changed: Reworked the options menu to prevent errors in Blizzard's settings and added a button to restore default values",
			"Removed: Addon options from Blizzard's settings search",
			"Requires Arcane Wizard: Library revision 5 or later"
		}
	}
	-- END GENERATED CHANGELOG
}
