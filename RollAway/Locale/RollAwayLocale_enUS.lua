-- RollAway - Locale enUS (fallback)

local L = {}
_G["RollAwayLocale"] = L

------------------------------------------------------------------------
-- General
------------------------------------------------------------------------
L["addon_title"]      = "RollAway & Tools"
L["options_nav_main"] = "Loot & Rolls"
L["main_panel_info"]  = "Group loot history, bonus roll auto-pass, roll confirmation and legacy raid rolls."

------------------------------------------------------------------------
-- Popup window titles (what the popup is for)
------------------------------------------------------------------------
L["popup_title_bonusroll"]        = "Bonus Roll Reminder"
L["popup_title_autopass_warning"] = "Auto-Pass Warning"
L["popup_title_paragon"]          = "Paragon Reminder"
L["popup_title_vault"]            = "Great Vault"
L["popup_title_advlog"]           = "Advanced Combat Logging"
L["popup_title_tank"]             = "Mark the Tank"
L["popup_title_teleport"]         = "Teleport Reminder"

------------------------------------------------------------------------
-- Tabs of the Loot & Rolls page
------------------------------------------------------------------------
L["tab_general"]  = "General"
L["tab_dungeons"] = "Dungeons"
L["tab_raids"]    = "Raids"
L["tab_delves"]   = "Delves"
L["tab_prey"]     = "Open World"
L["tab_legacy"]   = "Legacy"

------------------------------------------------------------------------
-- Close delay slider
------------------------------------------------------------------------
L["delay_section_title"] = "Delay"
L["slider_label"]        = "Close window after %d seconds"
L["slider_min"]          = "5 sec."
L["slider_max"]          = "20 sec."

------------------------------------------------------------------------
-- Safety timeout slider
------------------------------------------------------------------------
L["timeout_section_title"]           = "Safety Timeout"
L["timeout_slider_label"]            = "Force-close window after %d seconds"
L["timeout_min"]                     = "30 sec."
L["timeout_max"]                     = "180 sec."
L["lootframe_feature_disable_label"] = "Disable auto-close (frame always stays open, like default WoW)"

------------------------------------------------------------------------
-- Group Loot History
------------------------------------------------------------------------
L["visibility_section_title"] = "Group Loot History"
L["visibility_info"]          = "Controls the Group Loot History frame that appears during loot distribution in raids."
L["hide_in_raid_label"]       = "Hide Group Loot History in raids"
L["hide_in_raid_info"]        = "Hides the Group Loot History frame for the selected raid difficulties in current raids. Visible by default."
L["hide_in_legacy_label"]     = "Always hide Group Loot History in legacy raids"
L["hide_in_legacy_info"]      = "Dragonflight and The War Within raids, whatever the difficulty. The difficulties above do not apply there."

------------------------------------------------------------------------
-- Bonus roll reminder settings (General tab)
------------------------------------------------------------------------
L["reminder_label"]                   = "Show auto-pass reminder when entering dungeons & raids"
L["reminder_info"]                    = "Shows a popup when entering a Mythic dungeon or raid, reminding you to check your auto-pass settings."
L["autopass_warning_label"]           = "Warn me when an auto-pass is active for the content I enter"
L["autopass_warning_info"]            = "Safety net against a forgotten checkbox: on entering a Mythic dungeon or raid, shows a short warning only if a Bonus Roll auto-pass is active there, even with the reminder above switched off. Stays silent otherwise."
L["bonusroll_reminder_section_title"] = "Bonus Roll"

------------------------------------------------------------------------
-- Reminder popup
------------------------------------------------------------------------
L["reminder_dungeon"]        = "You entered a Mythic dungeon. Check your Bonus Roll auto-pass settings."
L["reminder_raid"]           = "You entered a raid. Check your Bonus Roll auto-pass settings."
L["reminder_voidcore"]       = "Nebulous Voidcore: %d – %s %s available."
L["reminder_roll_singular"]  = "roll"
L["reminder_roll_plural"]    = "rolls"
L["reminder_ap_none"]        = "No Bonus Roll auto-pass is active here."
L["reminder_ap_difficulty"]  = "Auto-pass ACTIVE: all bosses on %s."
L["reminder_ap_bosses"]      = "Auto-pass ACTIVE for: %s."
L["reminder_ap_dungeon"]     = "Auto-pass ACTIVE for this dungeon."
L["reminder_ap_dungeon_all"] = "Auto-pass ACTIVE for all dungeons."
L["reminder_btn_dungeons"]   = "Open Dungeons"
L["reminder_btn_raids"]      = "Open Raids"
L["reminder_okay"]           = "Okay"

------------------------------------------------------------------------
-- Roll confirmation
------------------------------------------------------------------------
L["confirm_roll_title"]    = "Roll Confirmation"
L["confirm_roll_hint"]     = "Shows a popup asking you to confirm before rolling on group loot. Applies to any raid, current or legacy."
L["confirm_roll_popup"]    = "Roll %s on %s?"
L["confirm_type_need"]     = "Need"
L["confirm_type_greed"]    = "Greed"
L["confirm_type_transmog"] = "Transmog"
L["confirm_type_pass"]     = "Pass"

------------------------------------------------------------------------
-- Season tabs, patches and shared labels
------------------------------------------------------------------------
L["season1_tab"]         = "Season 1"
L["season2_tab"]         = "Season 2 (12.1)"
L["season3_tab"]         = "Season 3 (12.2)"
L["patch_12_0"]          = "Patch 12.0"
L["patch_12_1"]          = "Patch 12.1"
L["patch_12_2"]          = "Patch 12.2"
L["nemesis_delve_label"] = "(Nemesis Delve)"
L["label_removed"]       = "(removed)"

------------------------------------------------------------------------
-- Dungeons tab
------------------------------------------------------------------------
L["dungeon_hint"]               = "Check a dungeon to automatically pass the bonus roll whenever you complete it. Unchecked dungeons are not affected."
L["dungeon_autopass_all_label"] = "Auto-pass ALL dungeons of the current season"

------------------------------------------------------------------------
-- Season 1 dungeon names (= localized return value of GetInstanceInfo)
------------------------------------------------------------------------
L["dungeon_windrunner_spire"]    = "Windrunner Spire"
L["dungeon_maisara_caverns"]     = "Maisara Caverns"
L["dungeon_magisters_terrace"]   = "Magisters' Terrace"
L["dungeon_nexus_point_xenas"]   = "Nexus-Point Xenas"
L["dungeon_algeth_ar_academy"]   = "Algeth'ar Academy"
L["dungeon_seat_of_triumvirate"] = "Seat of the Triumvirate"
L["dungeon_skyreach"]            = "Skyreach"
L["dungeon_pit_of_saron"]        = "Pit of Saron"

------------------------------------------------------------------------
-- Season 2 dungeon names (12.1)
------------------------------------------------------------------------
L["dungeon_altar_of_fangs"]       = "Altar of Fangs"
L["dungeon_kings_rest"]           = "Kings' Rest"
L["dungeon_ruby_life_pools"]      = "Ruby Life Pools"
L["dungeon_temple_of_sethraliss"] = "Temple of Sethraliss"
L["dungeon_murder_row"]           = "Murder Row"
L["dungeon_den_of_nalorakk"]      = "Den of Nalorakk"
L["dungeon_blinding_vale"]        = "The Blinding Vale"
L["dungeon_voidscar_arena"]       = "Voidscar Arena"

------------------------------------------------------------------------
-- Season 3 dungeon names (12.2); the other six are under Season 1 and Legacy
------------------------------------------------------------------------
L["dungeon_thraegars_stand"] = "Thraegar's Stand"
L["dungeon_stonecore"]       = "The Stonecore"

------------------------------------------------------------------------
-- Legacy dungeon names for the "All Dungeons" tab (Modules\PortalOverview.lua)
------------------------------------------------------------------------
L["dungeon_vortex_pinnacle"]            = "The Vortex Pinnacle"
L["dungeon_throne_of_the_tides"]        = "Throne of the Tides"
L["dungeon_grim_batol"]                 = "Grim Batol"
L["dungeon_temple_of_the_jade_serpent"] = "Temple of the Jade Serpent"
L["dungeon_siege_of_niuzao"]            = "Siege of Niuzao Temple"
L["dungeon_scholomance"]                = "Scholomance"
L["dungeon_scarlet_monastery"]          = "Scarlet Monastery"
L["dungeon_scarlet_halls"]              = "Scarlet Halls"
L["dungeon_gate_of_the_setting_sun"]    = "Gate of the Setting Sun"
L["dungeon_mogushan_palace"]            = "Mogu'shan Palace"
L["dungeon_shado_pan_monastery"]        = "Shado-Pan Monastery"
L["dungeon_stormstout_brewery"]         = "Stormstout Brewery"
L["dungeon_shadowmoon_burial_grounds"]  = "Shadowmoon Burial Grounds"
L["dungeon_everbloom"]                  = "The Everbloom"
L["dungeon_bloodmaul_slag_mines"]       = "Bloodmaul Slag Mines"
L["dungeon_auchindoun"]                 = "Auchindoun"
L["dungeon_upper_blackrock_spire"]      = "Upper Blackrock Spire"
L["dungeon_grimrail_depot"]             = "Grimrail Depot"
L["dungeon_iron_docks"]                 = "Iron Docks"
L["dungeon_darkheart_thicket"]          = "Darkheart Thicket"
L["dungeon_black_rook_hold"]            = "Black Rook Hold"
L["dungeon_halls_of_valor"]             = "Halls of Valor"
L["dungeon_neltharions_lair"]           = "Neltharion's Lair"
L["dungeon_court_of_stars"]             = "Court of Stars"
L["dungeon_karazhan_lower"]             = "Return to Karazhan"
L["dungeon_atal_dazar"]                 = "Atal'Dazar"
L["dungeon_freehold"]                   = "Freehold"
L["dungeon_waycrest_manor"]             = "Waycrest Manor"
L["dungeon_underrot"]                   = "The Underrot"
L["dungeon_operation_mechagon"]         = "Operation: Mechagon"
L["dungeon_siege_of_boralus"]           = "Siege of Boralus"
L["dungeon_the_motherlode"]             = "The MOTHERLODE!!"
L["dungeon_necrotic_wake"]              = "The Necrotic Wake"
L["dungeon_plaguefall"]                 = "Plaguefall"
L["dungeon_mists_of_tirna_scithe"]      = "Mists of Tirna Scithe"
L["dungeon_halls_of_atonement"]         = "Halls of Atonement"
L["dungeon_spires_of_ascension"]        = "Spires of Ascension"
L["dungeon_theatre_of_pain"]            = "Theater of Pain"
L["dungeon_de_other_side"]              = "De Other Side"
L["dungeon_sanguine_depths"]            = "Sanguine Depths"
L["dungeon_tazavesh_veiled_market"]     = "Tazavesh, the Veiled Market"
L["dungeon_nokhud_offensive"]           = "The Nokhud Offensive"
L["dungeon_azure_vault"]                = "The Azure Vault"
L["dungeon_uldaman"]                    = "Uldaman: Legacy of Tyr"
L["dungeon_neltharus"]                  = "Neltharus"
L["dungeon_brackenhide_hollow"]         = "Brackenhide Hollow"
L["dungeon_halls_of_infusion"]          = "Halls of Infusion"
L["dungeon_dawn_of_the_infinite"]       = "Dawn of the Infinite"
L["dungeon_city_of_threads"]            = "City of Threads"
L["dungeon_ara_kara"]                   = "Ara-Kara, City of Echoes"
L["dungeon_stonevault"]                 = "The Stonevault"
L["dungeon_dawnbreaker"]                = "The Dawnbreaker"
L["dungeon_the_rookery"]                = "The Rookery"
L["dungeon_darkflame_cleft"]            = "Darkflame Cleft"
L["dungeon_cinderbrew_brewery"]         = "Cinderbrew Meadery"
L["dungeon_priory_of_the_sacred_flame"] = "Priory of the Sacred Flame"
L["dungeon_operation_floodgate"]        = "Operation: Floodgate"
L["dungeon_echo_dome_aldani"]           = "Eco-Dome Al'dani"

------------------------------------------------------------------------
-- Raids tab
------------------------------------------------------------------------
L["raid_diff_lfr"]            = "LFR / World"
L["raid_diff_normal"]         = "Normal"
L["raid_diff_heroic"]         = "Heroic"
L["raid_diff_mythic"]         = "Mythic"
L["raid_hint"]                = "Check a boss to automatically pass the bonus roll after every kill. Unchecked bosses are not affected."
L["raid_diff_autopass_title"] = "Bonus Roll Auto-Pass by Difficulty"
L["raid_diff_autopass_hint"]  = "Auto-passes the bonus roll for every boss of the current raids at the selected difficulty, combinable with individual boss checkboxes below."

------------------------------------------------------------------------
-- Season 1 raids (Voidspire, Dreamrift, March on Quel'Danas, Sporefall)
------------------------------------------------------------------------
L["raid_voidspire"]             = "The Voidspire"
L["raid_dreamrift"]             = "The Dreamrift"
L["raid_march_queldanas"]       = "March on Quel'Danas"
L["raid_sporefall"]             = "Sporefall"
L["boss_imperator_averzian"]    = "Imperator Averzian"
L["boss_vorasius"]              = "Vorasius"
L["boss_vaelgor_ezzorak"]       = "Vaelgor & Ezzorak"
L["boss_fallen_king_salhadaar"] = "Fallen-King Salhadaar"
L["boss_lightblinded_vanguard"] = "Lightblinded Vanguard"
L["boss_crown_of_the_cosmos"]   = "Crown of the Cosmos"
L["boss_chimaerus"]             = "Chimaerus the Undreamt God"
L["boss_beloren"]               = "Belo'ren, Child of Al'ar"
L["boss_midnight_falls"]        = "Midnight Falls"
L["boss_rotmire"]               = "Rotmire"

------------------------------------------------------------------------
-- Season 2 raid: The Venomous Abyss
------------------------------------------------------------------------
L["raid_venomous_abyss"]         = "The Venomous Abyss"
L["boss_nekzali_the_soulcoiler"] = "Nek'zali the Soulcoiler"
L["boss_entombed_sentinels"]     = "Entombed Sentinels"
L["boss_vashnik_the_malignant"]  = "Vashnik the Malignant"
L["boss_the_lost_explorers"]     = "The Lost Explorers"
L["boss_sszorak"]                = "Sszorak"
L["boss_the_twin_fangs"]         = "The Twin Fangs"
L["boss_the_coiled_altar"]       = "The Coiled Altar"
L["boss_ulatek"]                 = "Ula'tek"

------------------------------------------------------------------------
-- Season 2 lair: Tidebound Grotto
------------------------------------------------------------------------
L["raid_tidebound_grotto"]    = "The Tidebound Grotto"
L["boss_nymrissa_wavecaller"] = "Nymrissa Wavecaller"

------------------------------------------------------------------------
-- 12.1.5 raid: The Unbinding of Kith'ix
------------------------------------------------------------------------
L["raid_unbinding_of_kithix"] = "The Unbinding of Kith'ix" -- 12.1.5
L["boss_kithix"]              = "Kith'ix"

------------------------------------------------------------------------
-- Season 3 raid: The Worldcore
------------------------------------------------------------------------
L["raid_worldcore"]                 = "The Worldcore"
L["boss_azhemoth"]                  = "Azhemoth"
L["boss_kethrezar_oblivions_grasp"] = "Keth'rezar, Oblivion's Grasp"
L["boss_forgewatcher_eccutus"]      = "Forgewatcher Eccutus"
L["boss_vixilath"]                  = "Vixilath"
L["boss_gemellus_prime"]            = "Gemellus Prime"
L["boss_the_oracle"]                = "The Oracle"
L["boss_echo_of_archaedas"]         = "Echo of Archaedas"
L["boss_xalatath"]                  = "Xal'atath"

------------------------------------------------------------------------
-- Season 3 lair: The Gearhold
------------------------------------------------------------------------
L["raid_gearhold"]  = "The Gearhold"
L["boss_noctinaxx"] = "Noctinaxx"

------------------------------------------------------------------------
-- Delves tab
------------------------------------------------------------------------
L["delve_hint"]               = "Check a delve to automatically pass the bonus roll whenever you complete it. Unchecked delves are not affected."
L["delve_autopass_all_label"] = "Auto-pass ALL delves (any season)"

------------------------------------------------------------------------
-- Season 1 delve names (= localized return value of GetInstanceInfo)
------------------------------------------------------------------------
L["delve_academic_unrest"]       = "Collegiate Calamity"
L["delve_shadow_enclave"]        = "The Shadow Enclave"
L["delve_parhelion_plaza"]       = "Parhelion Plaza"
L["delve_grufts_twilight_blade"] = "Twilight Crypts"
L["delve_atal_aman"]             = "Atal'Aman"
L["delve_the_grudge_pit"]        = "The Grudge Pit"
L["delve_gulf_of_memory"]        = "The Gulf of Memory"
L["delve_sunkiller_sanctum"]     = "Sunkiller Sanctum"
L["delve_torments_rise"]         = "Torment's Rise"
L["delve_shadowguard_point"]     = "Shadowguard Point"
L["delve_the_darkway"]           = "The Darkway"

------------------------------------------------------------------------
-- Season 2 delve names (12.1)
------------------------------------------------------------------------
L["delve_ring_of_glory"]         = "The Ring of Glory"
L["delve_gnarldor_isle"]         = "Gnarldor Isle"
L["delve_venomfall_deeps"]       = "Venomfall Deeps" -- Nemesis Delve
L["delve_labyrinth_of_kindojan"] = "The Labyrinth of Kindo'jan" -- 12.1.5

------------------------------------------------------------------------
-- Season 3 delve names (12.2)
------------------------------------------------------------------------
L["delve_coreway_descent"]       = "Coreway Descent"
L["delve_letting_chamber"]       = "The Letting Chamber"

------------------------------------------------------------------------
-- Open World (Prey & World Bosses)
------------------------------------------------------------------------
L["prey_title"]        = "Prey"
L["prey_hint"]         = "When enabled, the bonus roll is automatically passed for Prey encounters in the Midnight zones of the open world."
L["prey_toggle_label"] = "Enable auto-pass for Prey"

------------------------------------------------------------------------
-- Legacy raids tab
------------------------------------------------------------------------
L["legacy_section_title"]             = "Legacy"
L["legacy_enable_label"]              = "Enable auto-roll for Legacy raids (Dragonflight & The War Within)"
L["legacy_tab_title"]                 = "Legacy Raids"
L["legacy_tab_hint"]                  = "Check a raid to automatically roll on all loot from that raid. Enable the roll types you want — Need has highest priority, then Greed, then Transmog; all three can be active as a fallback chain. Pass passes on everything instead (the other three are then off). With none selected, nothing is rolled automatically."
L["legacy_account_wide_label"]        = "Apply Legacy settings to all characters"
L["legacy_roll_label"]                = "Roll type when loot drops:"
L["legacy_roll_need"]                 = "Need"
L["legacy_roll_greed"]                = "Greed"
L["legacy_roll_transmog"]             = "Transmog"
L["legacy_roll_pass"]                 = "Pass"
L["legacy_col_dragonflight"]          = "Dragonflight"
L["legacy_col_tww"]                   = "The War Within"
L["legacy_raid_vault_of_incarnates"]  = "Vault of the Incarnates"
L["legacy_raid_aberrus"]              = "Aberrus, the Shadowed Crucible"
L["legacy_raid_amirdrassil"]          = "Amirdrassil, the Dream's Hope"
L["legacy_raid_nerubar_palace"]       = "Nerub-ar Palace"
L["legacy_raid_liberation_undermine"] = "Liberation of Undermine"
L["legacy_raid_manaforge_omega"]      = "Manaforge Omega"

------------------------------------------------------------------------
-- Expansion names
------------------------------------------------------------------------
L["expansion_tbc"]          = "The Burning Crusade"
L["expansion_wrath"]        = "Wrath of the Lich King"
L["expansion_cataclysm"]    = "Cataclysm"
L["expansion_mop"]          = "Mists of Pandaria"
L["expansion_wod"]          = "Warlords of Draenor"
L["expansion_legion"]       = "Legion"
L["expansion_bfa"]          = "Battle for Azeroth"
L["expansion_shadowlands"]  = "Shadowlands"
L["expansion_dragonflight"] = "Dragonflight"
L["expansion_tww"]          = "The War Within"
L["expansion_midnight"]     = "Midnight"

------------------------------------------------------------------------
-- Portal overview (/rat) and teleport reminder
------------------------------------------------------------------------
L["portal_overview_title"]          = "RollAway Portals"
L["portal_overview_tab_season"]     = "Current Season"
L["portal_overview_tab_dungeons"]   = "All Dungeons"
L["portal_overview_tab_settings"]   = "Options"
L["portal_cfg_labels"]              = "Show dungeon short names"
L["portal_cfg_groupkeys"]           = "Show group keystones"
L["portal_groupkeys_header"]        = "Group keystones"
L["portal_groupkeys_none"]          = "No keystones received yet"
L["portal_cfg_iconsize"]            = "Icon size: %d"
L["portal_cfg_gap"]                 = "Gap between icons: %d px"
L["portal_cfg_perrow"]              = "Icons per row: %d"
L["portal_cfg_labelsize"]           = "Short name size: %d"
L["portal_cfg_default"]             = "Default"
L["portal_overview_empty"]          = "No portals learned yet"
L["portal_overview_current_season"] = "Season %d"
L["teleport_reminder_generic"]      = "Mythic+ group ready - portals available"
L["teleport_reminder_locked"]       = "Portal not yet unlocked"

------------------------------------------------------------------------
-- Auto combat logging
------------------------------------------------------------------------
L["qol_nav_logs"]                  = "Logs"
L["qol_log_enable_label"]          = "Auto-toggle combat logging for selected content:"
L["qol_log_enable_info"]           = "Flips /combatlog on and off as you enter or leave matching content, and enables Advanced Combat Logging while doing so. The file lands at Logs\\WoWCombatLog.txt in your WoW folder — upload it to a site like warcraftlogs.com, then delete it so it doesn't keep growing."
L["qol_log_scenario_label"]        = "Scenarios & Delves"
L["qol_log_dungeon_label"]         = "Dungeons (Mythic, Mythic+)"
L["qol_log_raid_mythic_label"]     = "Raid: Mythic"
L["qol_log_raid_heroic_label"]     = "Raid: Heroic"
L["qol_log_raid_normal_label"]     = "Raid: Normal"
L["qol_log_raid_lfr_label"]        = "Raid: Raid Finder"
L["qol_log_raid_current_label"]    = "Raids: current season only (skip all other raids)"
L["qol_log_chatnotify_label"]      = "Show a chat message when logging starts/stops"
L["qol_log_advlog_reminder_label"] = "Remind me if Advanced Combat Logging is off (M+/Raid)"
L["advlog_reminder_msg"]           = "Advanced Combat Logging is off. Enable it in Options > Combat Log for full details on WarcraftLogs."
L["qol_log_chat_started"]          = "Combat log started."
L["qol_log_chat_stopped"]          = "Combat log stopped."

------------------------------------------------------------------------
-- LFG quick create
------------------------------------------------------------------------
L["qol_lfgqc_label"]           = "Show dungeon quick-create buttons in the Group Finder"
L["qol_lfgqc_info"]            = "Adds dungeon icon buttons below the group name field when creating a Mythic+ group. Click an icon to instantly select that dungeon and create the listing."
L["qol_lfgqc_automplus_label"] = "Preselect Mythic+ difficulty"
L["qol_lfgqc_automplus_info"]  = "Sets the difficulty of the group you create to Mythic+ instead of the default Mythic, when opening the form and after picking a dungeon. Picking another difficulty by hand still works. The dropdown label may keep showing Mythic."
L["qol_lfgqc_namefirst"]       = "Please enter a group name first."
L["qol_lfgqc_autops_label"]    = "Auto-apply default playstyle when opening the Group Finder"
L["qol_lfgqc_autops_info"]     = "Sets the selected playstyle automatically. Works independently of the dungeon buttons."
L["qol_lfgqc_playstyle_label"] = "Default Playstyle:"
L["qol_lfgqc_ps_none"]         = "Do not pre-select"
L["qol_lfgqc_ps_standard"]     = "Learning"
L["qol_lfgqc_ps_relaxed"]      = "Relaxed"
L["qol_lfgqc_ps_competitive"]  = "Competitive"
L["qol_lfgqc_ps_carry"]        = "Carry Offered"

------------------------------------------------------------------------
-- Item level of group members
------------------------------------------------------------------------
L["qol_gilvl_label"]               = "Item level of group members"
L["qol_gilvl_info"]                = "Shows the item level of your party members next to Blizzard's party frames. With ElvUI it shows in ElvUI's unit frames instead: put the tag [raw:ilvl] (or [raw:ilvl:plain]) into a text field, e.g. Unit Frames > Party > Name: [name] [raw:ilvl]. Each member is inspected once in the background, never in combat, and the value stays while they are in the group (also over /reload)."
L["qol_gilvl_info_elvui"]          = "Shows the item level of your party members in ElvUI's unit frames: put the tag [raw:ilvl] (or [raw:ilvl:plain]) into a text field, e.g. Unit Frames > Party > Name: [name] [raw:ilvl]. Each member is inspected once in the background, never in combat, and the value stays while they are in the group (also over /reload)."
L["qol_gilvl_info_locked"]         = "Only available with ElvUI for now: the display in Blizzard's party frames is still being tested."
L["qol_gilvl_colored_label"]       = "Color by thresholds"
L["qol_gilvl_pos_label"]           = "Position at the party frames:"
L["qol_gilvl_pos_name"]            = "In the name row"
L["qol_gilvl_pos_right"]           = "Right of the frame"
L["qol_gilvl_pos_left"]            = "Left of the frame"
L["qol_gilvl_pos_top"]             = "Above the frame"
L["qol_gilvl_pos_bottom"]          = "Below the frame"
L["qol_gilvl_size_label"]          = "Font size"
L["gilvl_thresholds"]              = "Thresholds: %s"
L["gilvl_rescan"]                  = "Rescanning the group."
L["gilvl_inactive"]                = "Item level of group members is off (QoL > Group)."
L["gilvl_locked"]                  = "Item level of group members is only available with ElvUI for now."
L["gilvl_status"]                  = "Cached players: %d"
L["gilvl_tagcheck"]                = "ElvUI tag: %s"
L["gilvl_help"]                    = "Commands: /rawilvl scan, /rawilvl status"
L["gilvl_tag_default"]             = "Item level of the unit, colored by the thresholds. Example: 284"
L["gilvl_tag_plain"]               = "Item level without color. Example: 284"

------------------------------------------------------------------------
-- Crafting (salvage slot)
------------------------------------------------------------------------
L["qol_salvage_slot_label"]   = "Crafting: fill salvage slot automatically"
L["qol_salvage_slot_info"]    = "For salvage recipes such as Cooking fish -> fillets: puts the first item you own into the slot, in the order of the game's list, once the stack is big enough. Refills when the stack is used up. Only items you tick in the list work (click the red text in the Professions window); a checkbox there switches it on and off. |cffff4040Use at your own risk: with bad luck expensive materials (e.g. costly fresh fish) get used as well.|r"
L["qol_salvage_slot_warning"] = "RollAway: auto slot – choose materials (%d)"
L["salvage_panel_title"]      = "Auto slot: materials"
L["salvage_panel_hint"]       = "Only ticked items are put in automatically. Be careful with expensive materials!"
L["salvage_panel_tip"]        = "Click: allow / forbid"
L["salvage_panel_link_tip"]   = "Click: choose which materials may be used"
L["salvage_panel_all"]        = "All"
L["salvage_panel_none"]       = "None"

------------------------------------------------------------------------
-- Minimap button
------------------------------------------------------------------------
L["feat_mm_left"]              = "Left click: feature overview"
L["feat_mm_right"]             = "Right click: options"
L["feat_mm_drag"]              = "Drag: move the button"
L["qol_hide_minimapbtn_label"] = "Hide the RollAway minimap button"
L["qol_hide_minimapbtn_info"]  = "The button opens the feature overview (left click) and the options (right click). /raw features works without it."

------------------------------------------------------------------------
-- QoL
------------------------------------------------------------------------
L["qol_section_title"]             = "QoL"
L["qol_panel_title"]               = "Quality of Life"
L["qol_panel_info"]                = "Small improvements to your everyday gameplay experience."
L["qol_reminder_section"]          = "Reminder"
L["qol_nav_group"]                 = "Group"
L["qol_nav_craft"]                 = "Crafting & Vendors"
L["qol_nav_quests"]                = "Quests"
L["qol_nav_character"]             = "Character"
L["qol_nav_class"]                 = "Class"
L["qol_nav_hide"]                  = "Hide"
L["qol_hide_talkinghead_label"]    = "Hide Talking Head"
L["qol_hide_talkinghead_info"]     = "Hides the voiced dialog box at the top of the screen. Quest texts stay readable in the quest log."
L["qol_hide_bossbanner_label"]     = "Hide boss banner"
L["qol_hide_bossbanner_info"]      = "Hides the banner with the loot list after a boss kill. Loot still arrives in your bags and in chat."
L["qol_hide_eventtoasts_label"]    = "Hide event toasts and bonus objective banner"
L["qol_hide_eventtoasts_info"]     = "Hides the pop-ups at the top of the screen such as \"new content unlocked\", and the banner shown when you enter a bonus objective or start a world quest. The objective still appears in the tracker."
L["qol_hide_alerts_label"]         = "Hide alert pop-ups"
L["qol_hide_alerts_info"]          = "Hides the alert boxes for received loot (\"You received: ...\"), achievements, new mounts, pets and toys, dungeon rewards and similar. The items themselves are still received."
L["qol_hide_errors_label"]         = "Hide red error messages"
L["qol_hide_errors_info"]          = "Hides the red error text in the middle of the screen (e.g. \"Spell is not ready yet\"). Messages that explain why an action failed stay visible: full bags or quest log, quest turn-in problems, loot, vendor, mail and trade refusals, vote kick, being dead."
L["qol_hide_infomsg_label"]        = "Also hide yellow messages (quest progress etc.)"
L["qol_quests_accept_label"]       = "Accept automatically:"
L["qol_quests_regular_label"]      = "Regular quests"
L["qol_quests_daily_label"]        = "Daily quests"
L["qol_quests_weekly_label"]       = "Weekly quests"
L["qol_quests_turnin_label"]       = "Turn in completed quests automatically"
L["qol_quests_turnin_info"]        = "Turns in finished quests when you talk to the NPC. Only when there is at most one reward to choose from, and never for quests that cost gold or currency."
L["qol_quests_modifier_label"]     = "Only automate while holding the modifier key"
L["qol_quests_modifier_info"]      = "Off: holding the key pauses the automation. On: quests are only automated while the key is held."
L["qol_quests_modkey_label"]       = "Modifier key:"
L["qol_readycheck_label"]          = "Show talent reminder on Ready Check"
L["qol_readycheck_info"]           = "Displays a 'Check Talents' notice when a ready check starts in a dungeon or raid."
L["qol_readycheck_showspec_label"] = "Include active talent build"
L["qol_lock_position_label"]       = "Lock reminder position (Talents / Durability / Join)"
L["qol_reset_position_button"]     = "Reset position"
L["qol_durability_label"]          = "Show durability warning"
L["qol_durability_info"]           = "Displays a warning when your lowest item durability drops to 30% or below."
L["qol_durability_warning"]        = "Low Durability: %s"
L["qol_join_reminder_label"]       = "Show instance name when joining a group"
L["qol_join_reminder_info"]        = "Displays the instance name when you join a group. It disappears 6 seconds after the group is full (raids: right away; at the latest 30 seconds plus these 6)."
L["qol_autoaccept_label"]          = "Automatically accept invites from guild/friends"
L["qol_autoaccept_info"]           = "Accepts group invites from guild members, friends, and Battle.net friends automatically."
L["qol_autorepair_label"]          = "Auto Repair"
L["qol_autorepair_info"]           = "Automatically repairs at the merchant."
L["qol_tankmark_label"]            = "Offer to mark the tank"
L["qol_tankmark_info"]             = "In a Mythic dungeon of the current season, shows a popup with a Mark button for your group's tank. The click is needed because addons cannot set markers on their own. /rawtank tests it anywhere."
L["qol_tankmark_icon_label"]       = "Marker for the tank"
L["tankmark_button"]               = "Mark"
L["tankmark_msg"]                  = "Mark the tank %s with %s?"
L["qol_autorepair_none"]           = "Nothing"
L["qol_autorepair_player"]         = "Player"
L["qol_autorepair_guild"]          = "Guild"
L["qol_autorepair_msg_player"]     = "Auto-repaired for %s (player funds)"
L["qol_autorepair_msg_guild"]      = "Auto-repaired for %s (guild funds)"
L["qol_join_keyaddon_label"]       = "Open keystone companion addon with reminder:"
L["qol_join_keyaddon_info"]        = "Opens the selected teleport helper for Mythic+ groups. BigWigs and Details! close on teleport or after 20 seconds, the RollAway reminder stays until you use or close it. Raids use the reminder above."
L["qol_join_keyaddon_bigwigs"]     = "BigWigs"
L["qol_join_keyaddon_details"]     = "Details!"
L["qol_join_keyaddon_teleport"]    = "RollAway Teleport Reminder"
L["qol_expansion_filter_label"]    = "Auto-set 'Current Expansion Only' in AH and Crafting Orders"
L["qol_expansion_filter_info"]     = "Automatically enables the 'Current Expansion Only' filter when opening the Auction House or Crafting Orders."
L["qol_vault_currency_label"]      = "Show Nebulous Voidcore (Bonus Loot) in the Great Vault"
L["qol_vault_currency_info"]       = "Displays the current Nebulous Voidcore (Bonus Loot) count in the bottom right of the Great Vault frame."
L["qol_vault_currency_name"]       = "Bonus Loot"
L["qol_vendor_filter_label"]       = "Vendor Filter Light: dim already-known vendor items"
L["qol_vendor_filter_info"]        = "Dims recipes, toys, mounts, heirlooms, housing decor and pets you already own (pets only once you have the maximum number), plus any item whose appearance you already have (including regular armor, tabards and illusions). No dropdown, just passive dimming."
L["qol_vendor_filter_alpha_label"] = "Known item transparency"
L["qol_omniumfoliant_label"]       = "Hide Omniumfoliant minimap icon"
L["qol_omniumfoliant_info"]        = "Hides the Omniumfoliant icon from the minimap and adds a button to the bottom-right corner of the Character Frame instead."
L["qol_vault_button_label"]        = "Show Great Vault button on Character Frame"
L["qol_vault_button_info"]         = "Adds a button next to the Omniumfoliant button to open the Great Vault directly, without using the Group Finder, a macro, or the vault near the bank."
L["qol_map_activity_label"]        = "Hide bounty board, faction button and eye on map"
L["qol_map_activity_info"]         = "Hides the bounty board, the button used to cycle/untrack a Major Faction's activities and the N'Zoth eye in the bottom-left of the World Map. Experimental — may stop working after a Blizzard UI update."
L["qol_crafting_output_log_label"] = "Hide Crafting Results window"
L["qol_crafting_output_log_info"]  = "Hides the small popup that lists your crafted items while using a profession."
L["qol_vault_button_tooltip"]      = "Open Great Vault"
L["qol_fontsize_label"]            = "Reminder font size"
L["qol_check_talents"]             = "Check Talents"
L["qol_pet_reminder_label"]        = "Pet reminder in dungeons and raids"
L["qol_pet_reminder_info"]         = "Briefly shows \"Re-summon your pet.\" when you enter a current dungeon or raid and when you revive your pet there, as a safeguard against the pet bug after a pet has died (revive, dismiss and summon it again). Shown on every entry, whether or not your pet is alive."
L["qol_pet_reminder_text"]         = "Re-summon your pet."
L["qol_check_talents_fmt"]         = "Check Talents (%s)"

------------------------------------------------------------------------
-- Profile migration (3.0.1)
------------------------------------------------------------------------
L["profile_migration_popup_text"] = "RollAway settings are now per-character. Keep this character's current settings, or start fresh on defaults?"
L["profile_migration_keep"]       = "Keep current settings"
L["profile_migration_default"]    = "Reset to defaults"

------------------------------------------------------------------------
-- Profile page
------------------------------------------------------------------------
L["profile_section_title"]      = "Profile"
L["profile_panel_title"]        = "Profile"
L["profile_panel_info"]         = "Settings are character-specific by default. Use profiles to share settings between characters, or keep separate setups per character/spec. Bonus Roll selections (Dungeons/Raids/Delves/Prey) are always per-character, never part of a profile."
L["profile_panel_sub"]          = "Share settings between characters or keep them separate."
L["profile_active_label"]       = "Active profile:"
L["profile_other_label"]        = "Other profile:"
L["profile_none_available"]     = "No other profiles"
L["profile_new_button"]         = "New"
L["profile_copy_button"]        = "Copy From"
L["profile_delete_button"]      = "Delete"
L["profile_export_button"]      = "Export"
L["profile_import_button"]      = "Import"
L["profile_export_info"]        = "Exporting the active profile:"
L["profile_reset_button"]       = "Reset Profile"
L["profile_all_button"]         = "Apply to All Characters"
L["profile_all_confirm"]        = "Use profile '%s' for %s other characters? Their previous profiles stay saved. It applies the next time each character logs in."
L["profile_all_done"]           = "RollAway: profile '%s' set for %d other characters."
L["profile_new_prompt"]         = "Enter a name for the new profile:"
L["profile_delete_confirm"]     = "Delete profile '%s'? This cannot be undone."
L["profile_reset_confirm"]      = "Reset the current profile to default settings? This cannot be undone."
L["profile_export_prompt"]      = "Export code for the active profile (Ctrl+C to copy):"
L["profile_export_failed"]      = "RollAway: Profile export failed."
L["profile_import_prompt"]      = "Paste export code (Ctrl+V):"
L["profile_import_invalid"]     = "RollAway: Invalid or corrupted export code."
L["profile_import_name_prompt"] = "Enter a name for the imported profile:"
L["profile_reload_prompt"]      = "Profile changed. Reload the UI now to apply it everywhere?"
L["profile_reload_now"]         = "Reload UI"

------------------------------------------------------------------------
-- Paragon
------------------------------------------------------------------------
L["paragon_alert_label"]              = "Notify when Paragon Bag quests are available"
L["paragon_alert_info"]               = "Shows a popup on login if Paragon Bag quests are in your log, and when you accept a new one. Use /rawparagon to check manually."
L["paragon_count_one"]                = "%d Paragon Bag ready:"
L["paragon_count_many"]               = "%d Paragon Bags ready:"
L["paragon_location"]                 = " |cff999999(%s — %s)|r"
L["paragon_none"]                     = "No Paragon Bags available."
L["paragon_faction_slayers_duellum"]  = "Slayer's Duellum"
L["paragon_faction_singularity"]      = "The Singularity"
L["paragon_faction_silvermoon_court"] = "Silvermoon Court"
L["paragon_faction_ritual_sites"]     = "Ritual Sites"
L["paragon_faction_harati"]           = "Hara'ti"
L["paragon_faction_amani_tribe"]      = "Amani Tribe"
L["paragon_faction_zuljarras_forces"] = "Zul'jarra's Forces"

------------------------------------------------------------------------
-- Paragon: turn-in NPC + zone per quest (verified, patch 12.0.7)
------------------------------------------------------------------------
L["paragon_npc_94492"]  = "Thraxadar"
L["paragon_zone_94492"] = "Masters' Perch"
L["paragon_npc_89032"]  = "Void Researcher Anomander"
L["paragon_zone_89032"] = "Howling Ridge"
L["paragon_npc_93811"]  = "Caeris Fairdawn"
L["paragon_zone_93811"] = "Saltheril's Haven"
L["paragon_npc_95391"]  = "Lady Darkglen"
L["paragon_zone_95391"] = "Silvermoon City"
L["paragon_npc_89035"]  = "Naynar"
L["paragon_zone_89035"] = "The Den"
L["paragon_npc_93566"]  = "Magovu"
L["paragon_zone_93566"] = "Amani'Zar Village"

------------------------------------------------------------------------
-- Great Vault
------------------------------------------------------------------------
L["greatvault_alert_label"] = "Notify when Great Vault rewards are unclaimed"
L["greatvault_alert_info"]  = "Shows a popup on login if you have unclaimed Great Vault rewards. Shown on every login until the rewards are claimed. Use /rawvault to check manually."
L["greatvault_alert_msg"]   = "You have unclaimed rewards in your Great Vault!"
L["greatvault_none"]        = "No unclaimed Great Vault rewards."

------------------------------------------------------------------------
-- What's New
------------------------------------------------------------------------
L["whatsnew_season3_title"]    = "Season 3 data"
L["whatsnew_season3_desc"]     = "The dungeons, the raid The Worldcore, the Gearhold lair and the delves of Season 3 (patch 12.2) are in the addon. Their options follow with the update at the start of the season."
L["whatsnew_season3_location"] = "Options > Dungeons / Raids / Delves"
L["whatsnew_prey_title"]       = "Prey in The Mantle Vault"
L["whatsnew_prey_desc"]        = "Prey auto-pass also works in the new zone The Mantle Vault."
L["whatsnew_prey_location"]    = "Options > Open World"
L["whatsnew_options_label"]    = "Options:"

------------------------------------------------------------------------
-- Feature overview (/raw features)
------------------------------------------------------------------------
L["feat_title"]              = "RollAway & Tools - Features"
L["feat_hint"]               = "Tick a box to switch a feature; click a row to open its settings."
L["feat_on"]                 = "On"
L["feat_off"]                = "Off"
L["feat_section_loot"]       = "Loot"
L["feat_section_bonusroll"]  = "Bonus roll"
L["feat_section_commands"]   = "Commands"
L["feat_legacy"]             = "Rolls automatically on loot from older raids (Dragonflight, The War Within) with the roll types you pick."
L["feat_name_dungeons"]      = "Auto-pass: Dungeons"
L["feat_dungeons"]           = "Passes the bonus roll after every ticked dungeon."
L["feat_name_raids"]         = "Auto-pass: Raids"
L["feat_raids"]              = "Passes the bonus roll after every ticked raid boss or raid difficulty."
L["feat_name_delves"]        = "Auto-pass: Delves"
L["feat_delves"]             = "Passes the bonus roll after every ticked delve."
L["feat_name_prey"]          = "Auto-pass: Prey hunts"
L["feat_prey"]               = "Passes the bonus roll at prey hunt encounters in the open world."
L["feat_name_reminder"]      = "Bonus roll reminder"
L["feat_name_warning"]       = "Auto-pass warning"
L["feat_name_quests_accept"] = "Accept quests automatically"
L["feat_quests_accept"]      = "Accepts regular, daily and weekly quests as ticked."
L["cmd_rawfeatures_info"]    = "Open this feature overview"
L["feat_button"]             = "Features"
L["feat_combat"]             = "Not possible in combat."
L["feat_feedback_button"]    = "Feedback"
L["feat_feedback_prompt"]    = "Feedback, bugs and ideas on GitHub (Ctrl+C to copy the link):"

------------------------------------------------------------------------
-- Developer
------------------------------------------------------------------------
L["debug_label"]             = "Debug mode (output goes to the debug log window)"
L["debug_errors_only_label"] = "Log self-heal errors only (no full debug output)"

------------------------------------------------------------------------
-- Developer commands
------------------------------------------------------------------------
L["cmd_rawtest_info"]         = "Manual auto-pass test"
L["cmd_rawreminder_info"]     = "Test the reminder popup"
L["cmd_rawreset_info"]        = "Reset reminder state (shows again on next entry)"
L["cmd_rawqol_info"]          = "Test QoL reminders"
L["cmd_rawwhats_info"]        = "Show the What's New popup (dev/tester only)"
L["cmd_rawparagon_info"]      = "Manual Paragon Bag quest check (available to all users)"
L["cmd_raw_info"]             = "Open the options"
L["cmd_rat_info"]             = "Toggle the Portal Overview"
L["cmd_rawvault_info"]        = "Manual Great Vault check"
L["cmd_rawtank_info"]         = "Show the tank marker popup right now"
L["cmd_gilvl_info"]           = "Group item level: scan = rescan, status"
L["cmd_rawlog_info"]          = "Open / close the debug log window"
L["cmd_rawdump_info"]         = "Instance info dump into the log"
L["cmd_rawraids_info"]        = "Encounter Journal tiers and their raids into the log"
L["cmd_rawraids_done"]        = "Raid tiers written to the debug log (/rawlog)."
L["cmd_rawdungeons_info"]     = "Encounter Journal tiers, dungeons and the Mythic+ pool into the log"
L["cmd_rawdungeons_done"]     = "Dungeon tiers written to the debug log (/rawlog)."
L["cmd_rawbosses_info"]       = "[tier|all]: raid bosses with their encounter IDs into the log"
L["cmd_rawbosses_done"]       = "Raid bosses written to the debug log (/rawlog)."
L["cmd_rawnames_info"]        = "The game's names for dungeons, raids, bosses, delves and expansions into the log (for the locale check)"
L["cmd_rawnames_done"]        = "Names written to the debug log (/rawlog)."
L["cmd_rawseason_info"]       = "Paste-ready Lua for the running season (dungeons and raid bosses) into the log"
L["cmd_rawseason_done"]       = "Season data written to the debug log (/rawlog)."
L["cmd_rawcharbtn_info"]      = "State of the Character panel buttons into the log"
L["cmd_rawchonkyoffset_info"] = "<pixels>: live-tune the button offset next to Chonky Character Sheet"
L["cmd_rawtanktest_info"]     = "Tank marker test mode on / off"

------------------------------------------------------------------------
-- Developer settings page
------------------------------------------------------------------------
L["dev_section_title"]      = "Developer"
L["dev_panel_title"]        = "Developer tools"
L["dev_panel_info"]         = "Debug mode, tests, tools and the command list. Only shown on developer characters."
L["dev_nav_log"]            = "Logging"
L["dev_nav_tests"]          = "Tests"
L["dev_nav_tools"]          = "Tools"
L["dev_nav_commands"]       = "Commands"
L["dev_debug_info"]         = "Writes the addon's diagnostics to the debug log window. Also shows the other seasons and the Bonus Roll tabs below max level. All dev commands, the log window and the test switches only work with it on."
L["dev_errors_only_info"]   = "Only self-heal and watchdog errors, without the noise of the rest."
L["dev_log_window_label"]   = "Debug log window"
L["dev_log_open"]           = "Open / close"
L["dev_log_clear"]          = "Clear"
L["dev_log_select_all"]     = "Select All"
L["dev_log_title"]          = "Debug Log"
L["dev_log_paused"]         = "(paused while selecting - press Esc)"
L["dev_log_reset"]          = "Reset size and position"
L["dev_log_hint"]           = "The window can be resized at its bottom right corner; size and position are remembered."
L["dev_test_autopass"]      = "Auto-pass test"
L["dev_test_reminder"]      = "Reminder popups"
L["dev_test_qol"]           = "QoL reminders"
L["dev_test_whatsnew"]      = "What's New popup"
L["dev_test_reset"]         = "Reset reminder state"
L["dev_tank_test_label"]    = "Tank marker test mode (until /reload)"
L["dev_tank_test_info"]     = "Works solo too and writes to the debug log why the tank popup does or does not show."
L["dev_oldraid_test_label"] = "Bonus roll auto-pass in old raids (until /reload)"
L["dev_oldraid_test_info"]  = "Maps the 10/25 player and LFR difficulties of old raids (e.g. Mists of Pandaria) to Normal, Heroic and LFR, so the auto-pass for a whole difficulty (Raids tab) also applies there."
L["dev_filter_title"]       = "Log filter"
L["dev_filter_info"]        = "Which kinds of lines the debug log shows. Applies to the full debug log only; error lines and tool output always show."
L["dev_filter_all"]         = "All"
L["dev_filter_none"]        = "None"
L["dev_filter_zone"]        = "Zone and instance"
L["dev_filter_loot"]        = "Loot history and rolls"
L["dev_filter_autopass"]    = "Bonus roll auto-pass"
L["dev_filter_roll"]        = "Legacy roll and confirmation"
L["dev_filter_reminder"]    = "Reminders"
L["dev_filter_logs"]        = "Combat log (auto-log)"
L["dev_filter_lfg"]         = "Group Finder quick create"
L["dev_filter_tank"]        = "Tank marker"
L["dev_filter_gilvl"]       = "Group item level"
L["dev_filter_qol"]         = "Quality of Life"
L["dev_filter_events"]      = "Game events"
L["dev_filter_other"]       = "Other"
L["dev_tool_dump"]          = "Instance info dump"
L["dev_tool_charbtn"]       = "Character panel buttons"
L["dev_tool_chonky_hint"]   = "Chonky button offset: /rawchonkyoffset <pixels> (see Commands)."
L["dev_commands_public"]    = "Everyone"
L["dev_commands_dev"]       = "Developer characters"
L["dev_commands_note"]      = "All developer commands (and the buttons and test switches here) only work with debug mode on."
