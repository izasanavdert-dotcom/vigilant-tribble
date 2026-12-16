extends Node3D

# CS 2 Mobile — Complete 3D Self-Contained Godot 4 Project
# Features: CS2-style Menu (Play / Inventory / Settings), Skins for all guns + Butterfly & M9 Bayonet,
# Crosshair & Sensitivity settings, HUD Button Layout + Size + Opacity Editor,
# Specific Grenade Selector (HE, Flash, Smoke, Molly), 5v5 & 10v10, Dune Bazaar / Oasis Quarter / Harbor Lane.

const MAP_SCALE := 0.04
const MAP_W := 96.0
const MAP_H := 80.0
const WIN_ROUNDS := 5
const BUY_DURATION := 90.0
const HUD_CFG_PATH := "user://hud_layout.cfg"
const SETTINGS_CFG_PATH := "user://settings.cfg"

const CASE_PRICE := 25
const MATCH_WIN_COINS := 15
const ROUND_WIN_COINS := 3
const KILL_COINS := 1
const ASSIST_COINS := 0
const PROMO_CODES := {
	"developer": {"type": "dev", "desc": "Бесконечная валюта + панель разработчика"},
	"welcome": {"type": "coins", "amount": 50, "desc": "+50 монет (одноразово)"},
	"skinpack": {"type": "coins", "amount": 100, "desc": "+100 монет (одноразово)"},
	"fpsboost": {"type": "gfx_low", "desc": "Включает низкую графику для FPS"},
}
const AVATAR_COLORS := [
	Color(0.95, 0.35, 0.25), Color(0.25, 0.75, 0.95), Color(0.35, 0.85, 0.40),
	Color(0.95, 0.75, 0.20), Color(0.75, 0.35, 0.95), Color(0.95, 0.45, 0.70),
	Color(0.20, 0.90, 0.75), Color(0.90, 0.55, 0.20), Color(0.55, 0.65, 0.95),
	Color(0.85, 0.25, 0.45), Color(0.40, 0.90, 0.55), Color(0.70, 0.70, 0.75),
]

const WEAPONS := {
	"gren_he":    {"name": "Осколочная (HE)",   "slot": "grenade", "team": "BOTH", "price": 300,  "dmg": 0,   "rate": 0.5,  "mag": 0,  "res": 0,   "reload": 0.0, "spread": 0.0,   "range": 2.0,  "speed": 6.6, "pellets": 1, "auto": false},
	"gren_flash": {"name": "Световая (Flash)",   "slot": "grenade", "team": "BOTH", "price": 200,  "dmg": 0,   "rate": 0.5,  "mag": 0,  "res": 0,   "reload": 0.0, "spread": 0.0,   "range": 2.0,  "speed": 6.6, "pellets": 1, "auto": false},
	"gren_smoke": {"name": "Дымовая (Smoke)",    "slot": "grenade", "team": "BOTH", "price": 300,  "dmg": 0,   "rate": 0.5,  "mag": 0,  "res": 0,   "reload": 0.0, "spread": 0.0,   "range": 2.0,  "speed": 6.6, "pellets": 1, "auto": false},
	"gren_molly": {"name": "Молотов (Molly)",    "slot": "grenade", "team": "BOTH", "price": 400,  "dmg": 0,   "rate": 0.5,  "mag": 0,  "res": 0,   "reload": 0.0, "spread": 0.0,   "range": 2.0,  "speed": 6.6, "pellets": 1, "auto": false},
	"knife":     {"name": "Нож (Стандарт)", "slot": "knife",   "team": "BOTH", "price": 0,    "dmg": 45,  "rate": 0.45, "mag": 0,  "res": 0,   "reload": 0.0, "spread": 0.0,   "range": 2.6,  "speed": 6.8, "pellets": 1, "auto": false},
	"butterfly": {"name": "Нож-бабочка",    "slot": "knife",   "team": "BOTH", "price": 0,    "dmg": 48,  "rate": 0.42, "mag": 0,  "res": 0,   "reload": 0.0, "spread": 0.0,   "range": 2.7,  "speed": 6.9, "pellets": 1, "auto": false},
	"bayonet":   {"name": "Штык-нож M9",    "slot": "knife",   "team": "BOTH", "price": 0,    "dmg": 50,  "rate": 0.46, "mag": 0,  "res": 0,   "reload": 0.0, "spread": 0.0,   "range": 2.8,  "speed": 6.8, "pellets": 1, "auto": false},
	"karambit":  {"name": "Керамбит",       "slot": "knife",   "team": "BOTH", "price": 0,    "dmg": 48,  "rate": 0.42, "mag": 0,  "res": 0,   "reload": 0.0, "spread": 0.0,   "range": 2.6,  "speed": 6.9, "pellets": 1, "auto": false},
	"talon":     {"name": "Коготь (Talon)", "slot": "knife",   "team": "BOTH", "price": 0,    "dmg": 48,  "rate": 0.43, "mag": 0,  "res": 0,   "reload": 0.0, "spread": 0.0,   "range": 2.6,  "speed": 6.9, "pellets": 1, "auto": false},
	"ursus":     {"name": "Нож Ursus",      "slot": "knife",   "team": "BOTH", "price": 0,    "dmg": 47,  "rate": 0.44, "mag": 0,  "res": 0,   "reload": 0.0, "spread": 0.0,   "range": 2.7,  "speed": 6.8, "pellets": 1, "auto": false},
	"skeleton":  {"name": "Скелетный нож",  "slot": "knife",   "team": "BOTH", "price": 0,    "dmg": 46,  "rate": 0.42, "mag": 0,  "res": 0,   "reload": 0.0, "spread": 0.0,   "range": 2.6,  "speed": 6.9, "pellets": 1, "auto": false},
	"huntsman":  {"name": "Охотничий нож",  "slot": "knife",   "team": "BOTH", "price": 0,    "dmg": 50,  "rate": 0.44, "mag": 0,  "res": 0,   "reload": 0.0, "spread": 0.0,   "range": 2.75, "speed": 6.85,"pellets": 1, "auto": false},
	"glock":     {"name": "Glock-18",       "slot": "pistol",  "team": "T",    "price": 0,    "dmg": 22,  "rate": 0.18, "mag": 20, "res": 80,  "reload": 1.4, "spread": 0.03,  "range": 35.0, "speed": 6.0, "pellets": 1, "auto": false},
	"usps":      {"name": "USP-S",          "slot": "pistol",  "team": "CT",   "price": 0,    "dmg": 26,  "rate": 0.20, "mag": 12, "res": 48,  "reload": 1.4, "spread": 0.02,  "range": 38.0, "speed": 6.0, "pellets": 1, "auto": false},
	"p250":      {"name": "P250",           "slot": "pistol",  "team": "BOTH", "price": 300,  "dmg": 32,  "rate": 0.21, "mag": 13, "res": 52,  "reload": 1.4, "spread": 0.022, "range": 38.0, "speed": 6.0, "pellets": 1, "auto": false},
	"deagle":    {"name": "Desert Eagle",   "slot": "pistol",  "team": "BOTH", "price": 700,  "dmg": 56,  "rate": 0.36, "mag": 7,  "res": 35,  "reload": 1.7, "spread": 0.015, "range": 45.0, "speed": 5.8, "pellets": 1, "auto": false},
	"fiveseven": {"name": "Five-SeveN",     "slot": "pistol",  "team": "CT",   "price": 500,  "dmg": 34,  "rate": 0.17, "mag": 20, "res": 100, "reload": 1.5, "spread": 0.019, "range": 40.0, "speed": 6.0, "pellets": 1, "auto": false},
	"tec9":      {"name": "Tec-9",          "slot": "pistol",  "team": "T",    "price": 500,  "dmg": 33,  "rate": 0.15, "mag": 18, "res": 90,  "reload": 1.6, "spread": 0.025, "range": 36.0, "speed": 6.2, "pellets": 1, "auto": false},
	"cz75":      {"name": "CZ75-Auto",      "slot": "pistol",  "team": "BOTH", "price": 500,  "dmg": 28,  "rate": 0.10, "mag": 12, "res": 12,  "reload": 1.8, "spread": 0.032, "range": 32.0, "speed": 6.0, "pellets": 1, "auto": true},
	"dualies":   {"name": "Dual Berettas",  "slot": "pistol",  "team": "BOTH", "price": 300,  "dmg": 27,  "rate": 0.12, "mag": 30, "res": 120, "reload": 1.9, "spread": 0.028, "range": 36.0, "speed": 6.0, "pellets": 1, "auto": false},
	"mac10":     {"name": "MAC-10",         "slot": "primary", "team": "T",    "price": 1050, "dmg": 19,  "rate": 0.075,"mag": 30, "res": 120, "reload": 1.6, "spread": 0.055, "range": 26.0, "speed": 6.2, "pellets": 1, "auto": true},
	"mp9":       {"name": "MP9",            "slot": "primary", "team": "CT",   "price": 1250, "dmg": 21,  "rate": 0.08, "mag": 30, "res": 120, "reload": 1.6, "spread": 0.045, "range": 28.0, "speed": 6.1, "pellets": 1, "auto": true},
	"nova":      {"name": "Nova",           "slot": "primary", "team": "BOTH", "price": 1050, "dmg": 24,  "rate": 0.88, "mag": 8,  "res": 32,  "reload": 2.2, "spread": 0.055, "range": 22.0, "speed": 5.8, "pellets": 7, "auto": false},
	"sawedoff":  {"name": "Sawed-Off",      "slot": "primary", "team": "T",    "price": 1100, "dmg": 26,  "rate": 0.85, "mag": 7,  "res": 32,  "reload": 2.2, "spread": 0.095, "range": 15.0, "speed": 5.8, "pellets": 7, "auto": false},
	"mag7":      {"name": "MAG-7",          "slot": "primary", "team": "CT",   "price": 1300, "dmg": 28,  "rate": 0.85, "mag": 5,  "res": 32,  "reload": 2.1, "spread": 0.068, "range": 18.0, "speed": 5.8, "pellets": 7, "auto": false},
	"xm1014":    {"name": "XM1014",         "slot": "primary", "team": "BOTH", "price": 2000, "dmg": 18,  "rate": 0.38, "mag": 7,  "res": 35,  "reload": 2.1, "spread": 0.085, "range": 18.0, "speed": 5.6, "pellets": 5, "auto": true},
	"galil":     {"name": "Galil AR",       "slot": "primary", "team": "T",    "price": 1800, "dmg": 30,  "rate": 0.095,"mag": 35, "res": 105, "reload": 1.9, "spread": 0.03,  "range": 46.0, "speed": 5.6, "pellets": 1, "auto": true},
	"famas":     {"name": "FAMAS",          "slot": "primary", "team": "CT",   "price": 2050, "dmg": 30,  "rate": 0.09, "mag": 25, "res": 100, "reload": 1.9, "spread": 0.025, "range": 46.0, "speed": 5.7, "pellets": 1, "auto": true},
	"ak47":      {"name": "AK-47",          "slot": "primary", "team": "T",    "price": 2700, "dmg": 36,  "rate": 0.10, "mag": 30, "res": 90,  "reload": 1.9, "spread": 0.025, "range": 50.0, "speed": 5.5, "pellets": 1, "auto": true},
	"m4a1s":     {"name": "M4A1-S",         "slot": "primary", "team": "CT",   "price": 2900, "dmg": 33,  "rate": 0.095,"mag": 25, "res": 75,  "reload": 1.8, "spread": 0.018, "range": 50.0, "speed": 5.7, "pellets": 1, "auto": true},
	"aug":       {"name": "AUG",            "slot": "primary", "team": "CT",   "price": 3300, "dmg": 34,  "rate": 0.095,"mag": 30, "res": 90,  "reload": 2.0, "spread": 0.016, "range": 55.0, "speed": 5.5, "pellets": 1, "auto": true},
	"ssg08":     {"name": "SSG 08 (Scout)", "slot": "primary", "team": "BOTH", "price": 1700, "dmg": 78,  "rate": 1.15, "mag": 10, "res": 90,  "reload": 2.3, "spread": 0.002, "range": 135.0,"speed": 6.4, "pellets": 1, "auto": false},
	"awp":       {"name": "AWP",            "slot": "primary", "team": "BOTH", "price": 4750, "dmg": 115, "rate": 1.25, "mag": 5,  "res": 20,  "reload": 2.3, "spread": 0.002, "range": 85.0, "speed": 4.9, "pellets": 1, "auto": false},
	"p2000":     {"name": "P2000",          "slot": "pistol",  "team": "CT",   "price": 200,  "dmg": 25,  "rate": 0.20, "mag": 13, "res": 52,  "reload": 1.4, "spread": 0.021, "range": 38.0, "speed": 6.0, "pellets": 1, "auto": false},
	"mp7":       {"name": "MP7",            "slot": "primary", "team": "BOTH", "price": 1500, "dmg": 25,  "rate": 0.080,"mag": 30, "res": 120, "reload": 1.7, "spread": 0.036, "range": 32.0, "speed": 6.0, "pellets": 1, "auto": true},
	"mp5sd":     {"name": "MP5-SD",         "slot": "primary", "team": "BOTH", "price": 1500, "dmg": 24,  "rate": 0.080,"mag": 30, "res": 120, "reload": 1.7, "spread": 0.032, "range": 34.0, "speed": 6.1, "pellets": 1, "auto": true},
	"p90":       {"name": "P90",            "slot": "primary", "team": "BOTH", "price": 2350, "dmg": 24,  "rate": 0.068,"mag": 50, "res": 100, "reload": 2.0, "spread": 0.042, "range": 30.0, "speed": 6.1, "pellets": 1, "auto": true},
	"negev":     {"name": "Negev",          "slot": "primary", "team": "BOTH", "price": 1700, "dmg": 32,  "rate": 0.075,"mag": 150,"res": 300, "reload": 2.8, "spread": 0.055, "range": 48.0, "speed": 4.6, "pellets": 1, "auto": true},
	"m4a4":      {"name": "M4A4",           "slot": "primary", "team": "CT",   "price": 3100, "dmg": 33,  "rate": 0.090,"mag": 30, "res": 90,  "reload": 1.9, "spread": 0.020, "range": 52.0, "speed": 5.6, "pellets": 1, "auto": true},
	"sg553":     {"name": "SG 553",         "slot": "primary", "team": "T",    "price": 3000, "dmg": 35,  "rate": 0.095,"mag": 30, "res": 90,  "reload": 2.0, "spread": 0.017, "range": 56.0, "speed": 5.4, "pellets": 1, "auto": true},
	"scar20":    {"name": "SCAR-20",        "slot": "primary", "team": "CT",   "price": 5000, "dmg": 68,  "rate": 0.25, "mag": 20, "res": 90,  "reload": 2.3, "spread": 0.004, "range": 100.0,"speed": 5.0, "pellets": 1, "auto": true},
	"g3sg1":     {"name": "G3SG1",          "slot": "primary", "team": "T",    "price": 5000, "dmg": 68,  "rate": 0.25, "mag": 20, "res": 90,  "reload": 2.3, "spread": 0.004, "range": 100.0,"speed": 5.0, "pellets": 1, "auto": true}
}

const SKINS := {
	"default":     {"name": "Стандарт",           "rarity": Color(0.65, 0.68, 0.74), "main": Color(0.22, 0.24, 0.28), "accent": Color(0.42, 0.30, 0.18), "metal": 0.35},
	"asiimov":     {"name": "Asiimov",            "rarity": Color(0.95, 0.35, 0.25), "main": Color(0.94, 0.94, 0.96), "accent": Color(0.96, 0.45, 0.06), "metal": 0.20},
	"redline":     {"name": "Redline",            "rarity": Color(0.85, 0.28, 0.65), "main": Color(0.11, 0.12, 0.14), "accent": Color(0.88, 0.12, 0.14), "metal": 0.45},
	"fade":        {"name": "Fade (Градиент)",    "rarity": Color(0.95, 0.65, 0.18), "main": Color(0.92, 0.36, 0.62), "accent": Color(0.98, 0.72, 0.16), "metal": 0.75},
	"doppler":     {"name": "Doppler (Волны)",    "rarity": Color(0.92, 0.25, 0.35), "main": Color(0.14, 0.22, 0.62), "accent": Color(0.55, 0.15, 0.68), "metal": 0.80},
	"slaughter":   {"name": "Slaughter",          "rarity": Color(0.90, 0.22, 0.22), "main": Color(0.72, 0.12, 0.14), "accent": Color(0.92, 0.28, 0.24), "metal": 0.65},
	"hyperbeast":  {"name": "Hyper Beast",        "rarity": Color(0.92, 0.30, 0.30), "main": Color(0.16, 0.56, 0.72), "accent": Color(0.92, 0.32, 0.48), "metal": 0.30},
	"dragonlore":  {"name": "Dragon Lore",        "rarity": Color(0.96, 0.72, 0.14), "main": Color(0.78, 0.62, 0.22), "accent": Color(0.16, 0.38, 0.24), "metal": 0.55},
	"casehard":    {"name": "Case Hardened",      "rarity": Color(0.55, 0.38, 0.92), "main": Color(0.24, 0.48, 0.85), "accent": Color(0.84, 0.66, 0.28), "metal": 0.82},
	"printstream": {"name": "Printstream",        "rarity": Color(0.95, 0.35, 0.30), "main": Color(0.95, 0.96, 0.98), "accent": Color(0.12, 0.13, 0.16), "metal": 0.25},
	"emerald":     {"name": "Gamma Emerald",      "rarity": Color(0.20, 0.88, 0.45), "main": Color(0.10, 0.65, 0.32), "accent": Color(0.28, 0.92, 0.52), "metal": 0.82},
	"blaze":       {"name": "Blaze (Пламя)",      "rarity": Color(0.96, 0.45, 0.10), "main": Color(0.12, 0.12, 0.14), "accent": Color(0.98, 0.48, 0.06), "metal": 0.55},
	"cobalt":      {"name": "Cobalt Disruption",  "rarity": Color(0.28, 0.46, 0.95), "main": Color(0.12, 0.24, 0.68), "accent": Color(0.45, 0.68, 0.98), "metal": 0.78},
	"codered":     {"name": "Code Red",           "rarity": Color(0.92, 0.18, 0.22), "main": Color(0.84, 0.12, 0.16), "accent": Color(0.94, 0.94, 0.96), "metal": 0.35},
	"killconf":    {"name": "Kill Confirmed",     "rarity": Color(0.92, 0.20, 0.24), "main": Color(0.76, 0.12, 0.16), "accent": Color(0.92, 0.88, 0.78), "metal": 0.30},
	"orion":       {"name": "Orion",              "rarity": Color(0.86, 0.35, 0.78), "main": Color(0.16, 0.17, 0.20), "accent": Color(0.96, 0.52, 0.08), "metal": 0.50},
	"cortex":      {"name": "Cortex",             "rarity": Color(0.92, 0.36, 0.68), "main": Color(0.22, 0.24, 0.28), "accent": Color(0.94, 0.42, 0.72), "metal": 0.40},
	"waterelem":   {"name": "Water Elemental",    "rarity": Color(0.88, 0.32, 0.52), "main": Color(0.12, 0.48, 0.84), "accent": Color(0.94, 0.28, 0.28), "metal": 0.32},
	"neonoir":     {"name": "Neo-Noir",           "rarity": Color(0.92, 0.28, 0.76), "main": Color(0.14, 0.13, 0.20), "accent": Color(0.86, 0.26, 0.74), "metal": 0.28},
	"fireserpent": {"name": "Fire Serpent",       "rarity": Color(0.94, 0.28, 0.28), "main": Color(0.20, 0.44, 0.28), "accent": Color(0.86, 0.68, 0.22), "metal": 0.42},
	"bloodsport":  {"name": "Bloodsport",         "rarity": Color(0.95, 0.22, 0.22), "main": Color(0.86, 0.14, 0.18), "accent": Color(0.95, 0.95, 0.96), "metal": 0.30},
	"vulcan":      {"name": "Vulcan",             "rarity": Color(0.92, 0.26, 0.26), "main": Color(0.92, 0.94, 0.96), "accent": Color(0.14, 0.64, 0.92), "metal": 0.30},
	"neonrider":   {"name": "Neon Rider",         "rarity": Color(0.92, 0.26, 0.82), "main": Color(0.86, 0.22, 0.68), "accent": Color(0.18, 0.86, 0.92), "metal": 0.38},
	"gungnir":     {"name": "Gungnir",            "rarity": Color(0.95, 0.25, 0.25), "main": Color(0.22, 0.56, 0.88), "accent": Color(0.86, 0.90, 0.96), "metal": 0.65},
	"medusa":      {"name": "Medusa",             "rarity": Color(0.92, 0.25, 0.25), "main": Color(0.10, 0.32, 0.38), "accent": Color(0.68, 0.78, 0.46), "metal": 0.45},
	"hotrod":      {"name": "Hot Rod",            "rarity": Color(0.86, 0.32, 0.76), "main": Color(0.82, 0.08, 0.12), "accent": Color(0.18, 0.18, 0.20), "metal": 0.88},
	"goldencoil":  {"name": "Golden Coil",        "rarity": Color(0.94, 0.28, 0.28), "main": Color(0.12, 0.12, 0.14), "accent": Color(0.88, 0.68, 0.16), "metal": 0.62},
	"tigertooth":  {"name": "Tiger Tooth",        "rarity": Color(0.96, 0.72, 0.14), "main": Color(0.94, 0.66, 0.10), "accent": Color(0.32, 0.20, 0.06), "metal": 0.85},
	"crimsonweb":  {"name": "Crimson Web",        "rarity": Color(0.92, 0.20, 0.22), "main": Color(0.62, 0.08, 0.10), "accent": Color(0.10, 0.10, 0.12), "metal": 0.52},
	"marblefade":  {"name": "Marble Fade",        "rarity": Color(0.96, 0.65, 0.18), "main": Color(0.84, 0.18, 0.22), "accent": Color(0.18, 0.46, 0.88), "metal": 0.82},
	"lore":        {"name": "Lore",               "rarity": Color(0.96, 0.72, 0.14), "main": Color(0.84, 0.66, 0.18), "accent": Color(0.16, 0.42, 0.22), "metal": 0.78},
	"mecha":       {"name": "Mecha Industries",   "rarity": Color(0.90, 0.32, 0.68), "main": Color(0.92, 0.93, 0.95), "accent": Color(0.86, 0.18, 0.18), "metal": 0.25},
	"cyrex":       {"name": "Cyrex",              "rarity": Color(0.92, 0.28, 0.28), "main": Color(0.14, 0.15, 0.18), "accent": Color(0.88, 0.16, 0.18), "metal": 0.32},
	"sanddune":    {"name": "Sand Dune",          "rarity": Color(0.58, 0.62, 0.70), "main": Color(0.76, 0.68, 0.52), "accent": Color(0.55, 0.48, 0.35), "metal": 0.15},
	"safarimesh":  {"name": "Safari Mesh",        "rarity": Color(0.58, 0.62, 0.70), "main": Color(0.62, 0.58, 0.46), "accent": Color(0.38, 0.36, 0.28), "metal": 0.18},
	"forestddpat": {"name": "Forest DDPAT",       "rarity": Color(0.58, 0.62, 0.70), "main": Color(0.28, 0.38, 0.24), "accent": Color(0.44, 0.36, 0.22), "metal": 0.20},
	"urbanmasked": {"name": "Urban Masked",       "rarity": Color(0.58, 0.62, 0.70), "main": Color(0.48, 0.50, 0.54), "accent": Color(0.25, 0.27, 0.30), "metal": 0.22},
	"boreal":      {"name": "Boreal Forest",      "rarity": Color(0.58, 0.62, 0.70), "main": Color(0.22, 0.34, 0.22), "accent": Color(0.14, 0.20, 0.14), "metal": 0.22},
	"scorch":      {"name": "Scorched",           "rarity": Color(0.58, 0.62, 0.70), "main": Color(0.32, 0.30, 0.28), "accent": Color(0.16, 0.15, 0.14), "metal": 0.25},
	"night":       {"name": "Night",              "rarity": Color(0.35, 0.58, 0.92), "main": Color(0.12, 0.14, 0.20), "accent": Color(0.08, 0.09, 0.13), "metal": 0.38},
	"bluefissure": {"name": "Blue Fissure",       "rarity": Color(0.30, 0.54, 0.96), "main": Color(0.20, 0.24, 0.32), "accent": Color(0.22, 0.62, 0.95), "metal": 0.35},
	"wormgod":     {"name": "Worm God",           "rarity": Color(0.56, 0.36, 0.94), "main": Color(0.86, 0.84, 0.76), "accent": Color(0.24, 0.24, 0.26), "metal": 0.25},
	"atheris":     {"name": "Atheris",            "rarity": Color(0.56, 0.36, 0.94), "main": Color(0.10, 0.14, 0.16), "accent": Color(0.18, 0.78, 0.62), "metal": 0.42},
	"phobos":      {"name": "Phobos",             "rarity": Color(0.56, 0.36, 0.94), "main": Color(0.16, 0.18, 0.20), "accent": Color(0.88, 0.78, 0.18), "metal": 0.55},
	"icecoaled":   {"name": "Ice Coaled",         "rarity": Color(0.88, 0.28, 0.74), "main": Color(0.12, 0.72, 0.86), "accent": Color(0.18, 0.92, 0.54), "metal": 0.48},
	"empress":     {"name": "The Empress",        "rarity": Color(0.94, 0.24, 0.26), "main": Color(0.14, 0.22, 0.48), "accent": Color(0.94, 0.74, 0.22), "metal": 0.58},
	"howl":        {"name": "Howl",               "rarity": Color(0.96, 0.42, 0.12), "main": Color(0.82, 0.12, 0.12), "accent": Color(0.98, 0.62, 0.14), "metal": 0.45},
	"wildlotus":   {"name": "Wild Lotus",         "rarity": Color(0.94, 0.24, 0.26), "main": Color(0.16, 0.48, 0.28), "accent": Color(0.94, 0.44, 0.18), "metal": 0.40},
	"inheritance": {"name": "Inheritance",        "rarity": Color(0.94, 0.24, 0.26), "main": Color(0.94, 0.95, 0.97), "accent": Color(0.16, 0.36, 0.78), "metal": 0.42},
	"autotronic":  {"name": "Autotronic",         "rarity": Color(0.96, 0.72, 0.14), "main": Color(0.76, 0.12, 0.14), "accent": Color(0.82, 0.84, 0.88), "metal": 0.86},
	"gamma_p2":    {"name": "Gamma Doppler P2",   "rarity": Color(0.96, 0.72, 0.14), "main": Color(0.10, 0.52, 0.36), "accent": Color(0.24, 0.88, 0.52), "metal": 0.85},
	"blacklam":    {"name": "Black Laminate",     "rarity": Color(0.96, 0.72, 0.14), "main": Color(0.14, 0.14, 0.16), "accent": Color(0.32, 0.32, 0.36), "metal": 0.72},
	"bluegem":     {"name": "Blue Gem (661)",     "rarity": Color(0.98, 0.82, 0.18), "main": Color(0.18, 0.58, 0.96), "accent": Color(0.68, 0.84, 0.98), "metal": 0.90},
	"greencamo":   {"name": "Зелёный камо",       "rarity": Color(0.24, 0.78, 0.34), "main": Color(0.16, 0.34, 0.15), "accent": Color(0.32, 0.48, 0.22), "metal": 0.32}
}

const WEAPON_SKINS := {
	"butterfly": ["default", "doppler", "fade", "tigertooth", "marblefade", "slaughter", "crimsonweb", "lore", "emerald", "autotronic", "gamma_p2", "bluegem", "boreal", "scorch"],
	"karambit":  ["default", "fade", "doppler", "tigertooth", "marblefade", "crimsonweb", "casehard", "lore", "emerald", "autotronic", "gamma_p2", "bluegem", "night", "forestddpat"],
	"bayonet":   ["default", "slaughter", "doppler", "fade", "marblefade", "tigertooth", "crimsonweb", "lore", "emerald", "autotronic", "blacklam", "boreal", "urbanmasked"],
	"talon":     ["default", "casehard", "fade", "doppler", "tigertooth", "marblefade", "slaughter", "crimsonweb", "bluegem", "urbanmasked", "scorch"],
	"skeleton":  ["default", "emerald", "fade", "casehard", "slaughter", "crimsonweb", "bluegem", "night", "forestddpat"],
	"ursus":     ["default", "slaughter", "fade", "doppler", "tigertooth", "marblefade", "casehard", "tigertooth", "boreal", "safarimesh"],
	"huntsman":  ["default", "greencamo", "boreal", "forestddpat", "fade", "doppler", "slaughter", "crimsonweb", "tigertooth", "marblefade", "casehard"],
	"knife":     ["default", "fade", "doppler", "crimsonweb", "emerald", "autotronic", "gamma_p2"],
	"ak47":      ["default", "redline", "fireserpent", "vulcan", "bloodsport", "neonrider", "casehard", "asiimov", "icecoaled", "empress", "wildlotus", "inheritance", "safarimesh", "bluegem"],
	"m4a1s":     ["default", "printstream", "hyperbeast", "hotrod", "goldencoil", "cyrex", "mecha", "howl", "night", "boreal"],
	"awp":       ["default", "asiimov", "dragonlore", "gungnir", "medusa", "hyperbeast", "neonoir", "atheris", "wormgod", "phobos", "safarimesh"],
	"ssg08":     ["default", "dragonlore", "bloodsport", "neonoir", "redline", "sanddune", "forestddpat"],
	"aug":       ["default", "casehard", "hotrod", "mecha", "goldencoil", "icecoaled", "urbanmasked"],
	"famas":     ["default", "asiimov", "mecha", "neonoir", "codered", "night", "scorch"],
	"galil":     ["default", "redline", "fireserpent", "orion", "crimsonweb", "sanddune", "icecoaled"],
	"mac10":     ["default", "fade", "neonrider", "hotrod", "goldencoil", "sanddune", "urbanmasked"],
	"mp9":       ["default", "hyperbeast", "hotrod", "vulcan", "cobalt", "sanddune", "forestddpat"],
	"nova":      ["default", "hyperbeast", "blaze", "casehard", "asiimov", "sanddune", "forestddpat"],
	"sawedoff":  ["default", "crimsonweb", "orion", "slaughter", "blaze", "safarimesh", "boreal"],
	"mag7":      ["default", "cobalt", "hotrod", "mecha", "goldencoil", "sanddune", "urbanmasked"],
	"xm1014":    ["default", "redline", "blaze", "emerald", "asiimov", "scorch", "bluefissure"],
	"deagle":    ["default", "printstream", "blaze", "codered", "cobalt", "emerald", "night", "urbanmasked"],
	"usps":      ["default", "printstream", "killconf", "orion", "cortex", "neonoir", "night", "forestddpat"],
	"glock":     ["default", "fade", "waterelem", "neonoir", "emerald", "vulcan", "sanddune", "bluefissure"],
	"p250":      ["default", "asiimov", "redline", "cyrex", "cobalt", "sanddune", "boreal"],
	"fiveseven": ["default", "casehard", "hyperbeast", "neonoir", "crimsonweb", "forestddpat", "urbanmasked"],
	"tec9":      ["default", "asiimov", "blaze", "hotrod", "emerald", "sanddune", "scorch"],
	"cz75":      ["default", "vulcan", "tigertooth", "redline", "cyrex", "safarimesh", "night"],
	"dualies":   ["default", "cobalt", "emerald", "codered", "marblefade", "urbanmasked", "bluefissure"],
	"p2000":     ["default", "printstream", "redline", "cobalt", "night", "urbanmasked", "forestddpat"],
	"mp7":       ["default", "bloodsport", "neonoir", "fade", "hotrod", "urbanmasked", "forestddpat"],
	"mp5sd":     ["default", "printstream", "cobalt", "emerald", "redline", "night", "scorch"],
	"p90":       ["default", "asiimov", "emerald", "hyperbeast", "cobalt", "sanddune", "scorch"],
	"negev":     ["default", "hyperbeast", "goldencoil", "redline", "blaze", "sanddune", "boreal"],
	"m4a4":      ["default", "howl", "asiimov", "empress", "cyrex", "neonoir", "urbanmasked", "sanddune"],
	"sg553":     ["default", "cyrex", "hyperbeast", "tigertooth", "redline", "night", "forestddpat"],
	"scar20":    ["default", "cyrex", "emerald", "crimsonweb", "bloodsport", "sanddune", "forestddpat"],
	"g3sg1":     ["default", "goldencoil", "redline", "hyperbeast", "blaze", "safarimesh", "scorch"]
}

const GLOVE_SKINS := {
	"default":        {"name": "Стандарт (Тактические)", "rarity": Color(0.65, 0.68, 0.74), "palm": Color(0.15, 0.15, 0.17), "knuckle": Color(0.24, 0.24, 0.26), "cuff": Color(0.12, 0.13, 0.15)},
	"crimson_kimono": {"name": "Crimson Kimono",         "rarity": Color(0.95, 0.22, 0.24), "palm": Color(0.14, 0.12, 0.13), "knuckle": Color(0.84, 0.12, 0.16), "cuff": Color(0.55, 0.08, 0.10)},
	"pandoras_box":   {"name": "Pandora's Box",          "rarity": Color(0.72, 0.32, 0.96), "palm": Color(0.16, 0.12, 0.24), "knuckle": Color(0.56, 0.22, 0.88), "cuff": Color(0.28, 0.14, 0.48)},
	"vice":           {"name": "Vice (Спорт)",           "rarity": Color(0.96, 0.34, 0.76), "palm": Color(0.14, 0.16, 0.20), "knuckle": Color(0.96, 0.28, 0.72), "cuff": Color(0.16, 0.82, 0.92)},
	"hedge_maze":     {"name": "Hedge Maze",             "rarity": Color(0.22, 0.92, 0.44), "palm": Color(0.12, 0.20, 0.14), "knuckle": Color(0.20, 0.86, 0.38), "cuff": Color(0.88, 0.90, 0.92)},
	"superconductor": {"name": "Superconductor",         "rarity": Color(0.28, 0.68, 0.98), "palm": Color(0.24, 0.26, 0.30), "knuckle": Color(0.24, 0.64, 0.96), "cuff": Color(0.18, 0.20, 0.24)},
	"spearmint":      {"name": "Spearmint (Мото)",       "rarity": Color(0.28, 0.92, 0.72), "palm": Color(0.86, 0.88, 0.90), "knuckle": Color(0.22, 0.86, 0.64), "cuff": Color(0.92, 0.26, 0.26)},
	"cobalt_skulls":  {"name": "Cobalt Skulls",          "rarity": Color(0.24, 0.48, 0.98), "palm": Color(0.10, 0.18, 0.46), "knuckle": Color(0.20, 0.46, 0.94), "cuff": Color(0.14, 0.28, 0.68)},
	"fade_gloves":    {"name": "Fade (Градиент)",        "rarity": Color(0.96, 0.65, 0.18), "palm": Color(0.16, 0.15, 0.18), "knuckle": Color(0.94, 0.36, 0.62), "cuff": Color(0.96, 0.72, 0.18)},
	"emerald_web":    {"name": "Emerald Web",            "rarity": Color(0.18, 0.88, 0.42), "palm": Color(0.10, 0.24, 0.14), "knuckle": Color(0.14, 0.76, 0.34), "cuff": Color(0.08, 0.14, 0.10)}
}

const CASES := [
	{"id": "kilowatt", "name": "Kilowatt Case", "color": Color(0.95, 0.72, 0.16), "drops": [["glock","sanddune"],["p250","boreal"],["dualies","bluefissure"],["mac10","urbanmasked"],["nova","forestddpat"],["cz75","night"],["usps","cortex"],["m4a1s","mecha"],["ak47","inheritance"],["butterfly","doppler"]]},
	{"id": "revolution", "name": "Revolution Case", "color": Color(0.92, 0.30, 0.58), "drops": [["p250","sanddune"],["tec9","scorch"],["mp9","sanddune"],["fiveseven","urbanmasked"],["mag7","sanddune"],["xm1014","bluefissure"],["galil","icecoaled"],["awp","neonoir"],["ak47","empress"],["karambit","fade"]]},
	{"id": "recoil", "name": "Recoil Case", "color": Color(0.28, 0.76, 0.92), "drops": [["glock","bluefissure"],["dualies","urbanmasked"],["mac10","sanddune"],["sawedoff","boreal"],["p250","cobalt"],["famas","night"],["usps","printstream"],["awp","atheris"],["ak47","icecoaled"],["talon","crimsonweb"]]},
	{"id": "dreams", "name": "Dreams & Nightmares", "color": Color(0.45, 0.35, 0.94), "drops": [["fiveseven","forestddpat"],["p250","boreal"],["mp9","forestddpat"],["sawedoff","safarimesh"],["dualies","codered"],["famas","neonoir"],["mp9","hyperbeast"],["m4a1s","printstream"],["ak47","neonrider"],["butterfly","emerald"]]},
	{"id": "snakebite", "name": "Snakebite Case", "color": Color(0.86, 0.64, 0.20), "drops": [["nova","sanddune"],["glock","sanddune"],["cz75","safarimesh"],["mac10","urbanmasked"],["galil","sanddune"],["deagle","urbanmasked"],["usps","orion"],["m4a1s","cyrex"],["ak47","bloodsport"],["bayonet","slaughter"]]},
	{"id": "fracture", "name": "Fracture Case", "color": Color(0.32, 0.85, 0.52), "drops": [["p250","sanddune"],["mag7","urbanmasked"],["tec9","sanddune"],["ssg08","forestddpat"],["mac10","fade"],["glock","waterelem"],["deagle","printstream"],["m4a1s","hyperbeast"],["ak47","vulcan"],["skeleton","fade"]]},
	{"id": "prisma2", "name": "Prisma 2 Case", "color": Color(0.92, 0.34, 0.78), "drops": [["glock","bluefissure"],["aug","urbanmasked"],["cz75","night"],["mp9","sanddune"],["tec9","blaze"],["ssg08","redline"],["m4a1s","hotrod"],["awp","phobos"],["ak47","asiimov"],["ursus","doppler"]]},
	{"id": "cs20", "name": "CS20 Case", "color": Color(0.96, 0.58, 0.14), "drops": [["dualies","urbanmasked"],["tec9","scorch"],["mac10","sanddune"],["p250","redline"],["fiveseven","casehard"],["famas","codered"],["deagle","blaze"],["awp","wormgod"],["ak47","fireserpent"],["bayonet","marblefade"]]},
	{"id": "shattered", "name": "Shattered Web", "color": Color(0.88, 0.24, 0.28), "drops": [["nova","forestddpat"],["dualies","bluefissure"],["mp9","forestddpat"],["tec9","hotrod"],["aug","mecha"],["ssg08","neonoir"],["awp","medusa"],["m4a1s","goldencoil"],["ak47","redline"],["skeleton","crimsonweb"]]},
	{"id": "dangerzone", "name": "Danger Zone", "color": Color(0.95, 0.45, 0.12), "drops": [["glock","sanddune"],["sawedoff","boreal"],["tec9","sanddune"],["nova","blaze"],["mp9","cobalt"],["galil","orion"],["usps","killconf"],["awp","asiimov"],["ak47","casehard"],["talon","tigertooth"]]},
	{"id": "horizon", "name": "Horizon Case", "color": Color(0.24, 0.62, 0.96), "drops": [["p250","boreal"],["dualies","urbanmasked"],["mp9","sanddune"],["cz75","cyrex"],["mag7","cobalt"],["famas","mecha"],["deagle","codered"],["awp","hyperbeast"],["ak47","neonrider"],["karambit","tigertooth"]]},
	{"id": "clutch", "name": "Clutch Case", "color": Color(0.76, 0.28, 0.88), "drops": [["glock","bluefissure"],["fiveseven","urbanmasked"],["nova","sanddune"],["mag7","hotrod"],["xm1014","redline"],["usps","neonoir"],["m4a1s","printstream"],["aug","goldencoil"],["ak47","bloodsport"],["butterfly","fade"]]},
	{"id": "spectrum2", "name": "Spectrum 2 Case", "color": Color(0.18, 0.82, 0.72), "drops": [["sawedoff","safarimesh"],["tec9","scorch"],["mac10","urbanmasked"],["cz75","tigertooth"],["xm1014","blaze"],["galil","crimsonweb"],["glock","fade"],["m4a1s","hyperbeast"],["ak47","empress"],["butterfly","marblefade"]]},
	{"id": "hydra", "name": "Operation Hydra", "color": Color(0.22, 0.78, 0.36), "drops": [["p250","sanddune"],["mag7","sanddune"],["famas","scorch"],["dualies","cobalt"],["tec9","asiimov"],["ssg08","bloodsport"],["m4a1s","hotrod"],["awp","gungnir"],["ak47","wildlotus"],["karambit","emerald"]]},
	{"id": "glove", "name": "Glove Case", "color": Color(0.68, 0.48, 0.28), "drops": [["cz75","safarimesh"],["mp9","forestddpat"],["galil","sanddune"],["p250","asiimov"],["fiveseven","hyperbeast"],["nova","hyperbeast"],["usps","orion"],["m4a1s","mecha"],["ak47","vulcan"],["ursus","slaughter"]]},
	{"id": "gamma2", "name": "Gamma 2 Case", "color": Color(0.16, 0.88, 0.46), "drops": [["fiveseven","forestddpat"],["xm1014","scorch"],["tec9","sanddune"],["glock","emerald"],["deagle","emerald"],["aug","icecoaled"],["famas","asiimov"],["m4a1s","goldencoil"],["ak47","fireserpent"],["karambit","gamma_p2"]]},
	{"id": "chroma3", "name": "Chroma 3 Case", "color": Color(0.92, 0.26, 0.42), "drops": [["dualies","bluefissure"],["sawedoff","boreal"],["mp9","sanddune"],["p250","cyrex"],["cz75","vulcan"],["xm1014","emerald"],["deagle","cobalt"],["m4a1s","cyrex"],["awp","hyperbeast"],["bayonet","autotronic"]]},
	{"id": "wildfire", "name": "Operation Wildfire", "color": Color(0.96, 0.38, 0.14), "drops": [["mac10","sanddune"],["nova","forestddpat"],["ssg08","sanddune"],["tec9","emerald"],["fiveseven","crimsonweb"],["galil","redline"],["deagle","blaze"],["m4a1s","howl"],["awp","dragonlore"],["butterfly","lore"]]},
	{"id": "bravo", "name": "Operation Bravo", "color": Color(0.84, 0.68, 0.24), "drops": [["glock","sanddune"],["dualies","urbanmasked"],["p250","boreal"],["mac10","goldencoil"],["nova","casehard"],["aug","casehard"],["usps","killconf"],["awp","medusa"],["ak47","fireserpent"],["karambit","bluegem"]]},
	{"id": "cobble", "name": "Cobblestone Souvenir", "color": Color(0.98, 0.78, 0.18), "drops": [["mac10","urbanmasked"],["sawedoff","safarimesh"],["p250","sanddune"],["cz75","redline"],["mag7","goldencoil"],["deagle","printstream"],["m4a1s","howl"],["awp","gungnir"],["awp","dragonlore"],["butterfly","bluegem"]]}
]

const GRENADES := {
	"he":    {"name": "Осколочная (HE)", "short": "HE",    "price": 300, "color": Color(0.92, 0.22, 0.22)},
	"flash": {"name": "Световая",        "short": "FLASH", "price": 200, "color": Color(0.95, 0.95, 0.98)},
	"smoke": {"name": "Дымовая",         "short": "SMOKE", "price": 300, "color": Color(0.58, 0.64, 0.70)},
	"molly": {"name": "Молотов",         "short": "MOLLY", "price": 400, "color": Color(0.98, 0.48, 0.10)}
}

const MAPS := {
	"dust2": {
		"title": "Dune Bazaar",
		"floor_col": Color(0.80, 0.69, 0.50),
		"wall_col": Color(0.74, 0.58, 0.38),
		"trim_col": Color(0.52, 0.40, 0.26),
		"box_col": Color(0.50, 0.34, 0.19),
		"walls": [
			[0, 0, 2400, 80, 6.2, "wall"], [0, 80, 160, 560, 6.1, "wall"], [800, 80, 80, 320, 5.4, "wall"],
			[1520, 80, 160, 320, 5.8, "wall"], [2320, 80, 80, 560, 6.0, "wall"], [800, 560, 80, 160, 5.5, "wall"],
			[1520, 560, 160, 80, 5.8, "wall"], [0, 640, 560, 160, 6.1, "wall"], [1520, 640, 80, 80, 6.1, "wall"],
			[1840, 640, 80, 400, 6.0, "wall"], [2240, 640, 160, 1040, 5.7, "wall"], [800, 720, 240, 320, 5.5, "wall"],
			[1360, 720, 240, 80, 6.1, "wall"], [0, 800, 240, 880, 5.8, "wall"], [560, 1040, 480, 240, 6.5, "wall"],
			[1360, 1040, 560, 480, 6.2, "wall"], [560, 1440, 480, 80, 6.0, "wall"], [0, 1680, 800, 240, 6.5, "wall"],
			[1600, 1680, 800, 240, 5.5, "wall"], [0, 1920, 2400, 80, 5.4, "wall"]
		],
		"sites": {"A": Rect2(1680, 80, 640, 560), "B": Rect2(160, 80, 640, 560)},
		"spawns": {"T": Rect2(800, 1680, 800, 240), "CT": Rect2(880, 80, 640, 320)},
		"callouts": [
			["T-SPAWN", Vector2(1160, 1760)], ["BAZAAR ST", Vector2(640, 1560)], ["LOWER ALLEY", Vector2(360, 1240)], ["UPPER ALLEY", Vector2(480, 880)], ["B COURT", Vector2(440, 320)], ["MID", Vector2(1160, 1040)], ["MID PLAZA", Vector2(1160, 520)], ["CT SPAWN", Vector2(1160, 200)], ["SHORT", Vector2(1680, 800)], ["LONG", Vector2(2040, 1040)], ["A COURT", Vector2(2000, 320)]
		],
		"waypoints": [
			Vector2(1160, 1760), Vector2(1160, 1560), Vector2(360, 1560), Vector2(360, 1320), Vector2(360, 880), Vector2(440, 320), Vector2(1160, 1320), Vector2(1160, 840), Vector2(1160, 520), Vector2(1160, 200), Vector2(800, 440), Vector2(2040, 1560), Vector2(2040, 1040), Vector2(2000, 320), Vector2(1720, 880), Vector2(1480, 880), Vector2(1560, 440), Vector2(760, 1320), Vector2(640, 720), Vector2(640, 880), Vector2(1720, 480)
		],
		"graph": {
			0: [1], 1: [0,2,6,11], 2: [1,3], 3: [2,4,17], 4: [3,19], 5: [10,18], 6: [1,7,17], 7: [6,8,15], 8: [7,9,10,16], 9: [8], 10: [5,8], 11: [1,12], 12: [11,13], 13: [12,20], 14: [15,20], 15: [7,14], 16: [8,20], 17: [3,6], 18: [5,19], 19: [4,18], 20: [13,14,16]
		},
		"lanes": {"A_LONG": 13, "A_SHORT": 16, "MID": 8, "B_TUN": 5},
		"props": [
			["crate", 360, 240, 2.6, 2.2, 2.6, 0, 0.0],
			["crate", 360, 240, 2.0, 1.6, 2.0, 25, 2.2],
			["crate", 600, 176, 2.4, 2.0, 2.4, 15, 0.0],
			["crate", 280, 480, 2.4, 1.5, 2.4, 0, 0.0],
			["barrel", 240, 176, 0.0],
			["barrel", 272, 208, 0.0],
			["pillar", 520, 400, 0.90, 4.5],
			["crate", 1920, 240, 2.6, 2.2, 2.6, 0, 0.0],
			["crate", 2104, 440, 2.4, 1.8, 2.4, 20, 0.0],
			["crate", 1800, 200, 2.2, 1.4, 2.2, 0, 0.0],
			["crate", 2160, 160, 2.6, 2.0, 2.6, 10, 0.0],
			["pillar", 1920, 480, 0.90, 4.5],
			["crate", 1160, 1080, 2.6, 1.9, 2.6, 0, 0.0],
			["crate", 1240, 976, 2.0, 1.4, 2.0, 30, 0.0],
			["crate", 1224, 1408, 2.2, 1.5, 2.2, 0, 0.0],
			["crate", 2040, 920, 2.4, 1.8, 2.4, 0, 0.0],
			["crate", 2080, 1280, 2.2, 1.4, 2.2, 15, 0.0],
			["barrel", 1960, 1120, 0.0],
			["crate", 304, 1136, 2.2, 1.5, 2.2, 0, 0.0],
			["barrel", 424, 960, 0.0],
			["barrel", 736, 1568, 0.0],
			["barrel", 768, 1592, 0.0]
		],
		"awnings": [[640, 1560, 6.5, 3.0, 3.4], [1680, 1560, 6.5, 3.0, 3.4], [1160, 760, 5.0, 2.4, 3.6], [760, 1320, 4.0, 2.4, 3.4]],
		"palms": [[288, 1560], [2128, 1560], [1712, 224]]
	},
	"mirage": {
		"title": "Oasis Quarter",
		"floor_col": Color(0.76, 0.70, 0.58),
		"wall_col": Color(0.80, 0.72, 0.56),
		"trim_col": Color(0.58, 0.46, 0.30),
		"box_col": Color(0.44, 0.32, 0.20),
		"walls": [
			[0, 0, 2400, 80, 6.2, "wall"], [0, 80, 160, 480, 6.0, "wall"], [800, 80, 80, 240, 6.5, "wall"],
			[1520, 80, 160, 240, 5.7, "wall"], [2320, 80, 80, 640, 6.1, "wall"], [800, 480, 80, 80, 6.0, "wall"],
			[1520, 480, 160, 160, 6.5, "wall"], [0, 560, 240, 160, 6.2, "wall"], [480, 560, 400, 80, 6.5, "wall"],
			[480, 640, 560, 160, 5.7, "wall"], [1360, 640, 320, 80, 5.8, "wall"], [0, 720, 160, 800, 5.8, "wall"],
			[2160, 720, 240, 800, 6.2, "wall"], [480, 800, 80, 80, 5.7, "wall"], [880, 800, 160, 240, 5.8, "wall"],
			[1360, 880, 400, 160, 6.0, "wall"], [480, 1040, 80, 80, 6.5, "wall"], [1520, 1040, 240, 480, 6.1, "wall"],
			[480, 1120, 400, 400, 5.7, "wall"], [0, 1520, 320, 240, 6.4, "wall"], [2080, 1520, 320, 240, 6.2, "wall"],
			[0, 1760, 720, 160, 5.4, "wall"], [1680, 1760, 720, 160, 5.8, "wall"], [0, 1920, 2400, 80, 5.4, "wall"]
		],
		"sites": {"A": Rect2(1680, 80, 640, 640), "B": Rect2(160, 80, 640, 480)},
		"spawns": {"T": Rect2(720, 1760, 960, 160), "CT": Rect2(880, 80, 640, 240)},
		"callouts": [
			["T-SPAWN", Vector2(1160, 1800)], ["OUTER PLAZA", Vector2(1160, 1600)], ["APARTMENTS", Vector2(280, 1120)], ["B COURT", Vector2(440, 280)], ["COURTYARD", Vector2(1160, 1240)], ["MID LANE", Vector2(1160, 800)], ["CT SPAWN", Vector2(1160, 160)], ["PALACE", Vector2(1920, 1120)], ["CONNECTOR", Vector2(1480, 760)], ["A COURT", Vector2(1960, 360)]
		],
		"waypoints": [
			Vector2(1160, 1800), Vector2(1160, 1600), Vector2(376, 1600), Vector2(376, 1120), Vector2(280, 760), Vector2(440, 280), Vector2(1160, 1240), Vector2(1160, 800), Vector2(1160, 440), Vector2(1160, 160), Vector2(800, 360), Vector2(1880, 1600), Vector2(1920, 1120), Vector2(1960, 360), Vector2(1480, 760), Vector2(1560, 360), Vector2(680, 920), Vector2(320, 600), Vector2(360, 920), Vector2(1800, 760)
		],
		"graph": {
			0: [1], 1: [0,2,6,11], 2: [1,3], 3: [2,18], 4: [17,18], 5: [10,17], 6: [1,7], 7: [6,8,14], 8: [7,9,10,15], 9: [8], 10: [5,8], 11: [1,12], 12: [11,13,19], 13: [12,15,19], 14: [7,19], 15: [8,13], 16: [18], 17: [4,5], 18: [3,4,16], 19: [12,13,14]
		},
		"lanes": {"A_LONG": 13, "A_SHORT": 15, "MID": 8, "B_TUN": 5},
		"props": [
			["crate", 320, 240, 2.6, 2.2, 2.6, 0, 0.0],
			["crate", 560, 184, 2.4, 1.8, 2.4, 20, 0.0],
			["crate", 240, 400, 2.2, 1.5, 2.2, 0, 0.0],
			["barrel", 640, 368, 0.0],
			["barrel", 672, 392, 0.0],
			["crate", 1920, 240, 2.6, 2.2, 2.6, 0, 0.0],
			["crate", 2120, 480, 2.4, 1.8, 2.4, 15, 0.0],
			["crate", 1800, 520, 2.2, 1.4, 2.2, 0, 0.0],
			["pillar", 2160, 200, 0.90, 4.5],
			["barrel", 1784, 192, 0.0],
			["pillar", 1000, 1136, 0.90, 4.2],
			["pillar", 1320, 1136, 0.90, 4.2],
			["pillar", 1000, 1376, 0.90, 4.2],
			["pillar", 1320, 1376, 0.90, 4.2],
			["crate", 1160, 1368, 2.2, 1.5, 2.2, 45, 0.0],
			["crate", 280, 1080, 2.2, 1.5, 2.2, 0, 0.0],
			["crate", 1960, 1000, 2.4, 1.8, 2.4, 10, 0.0],
			["crate", 1840, 1320, 2.2, 1.4, 2.2, 0, 0.0],
			["barrel", 2040, 1344, 0.0],
			["crate", 1224, 688, 2.0, 1.4, 2.0, 0, 0.0],
			["crate", 744, 1000, 2.0, 1.2, 2.0, 0, 0.0]
		],
		"awnings": [[1160, 1600, 10.0, 3.0, 3.6], [1920, 1560, 5.0, 3.0, 3.4], [680, 920, 5.0, 5.0, 3.4], [1160, 1240, 9.0, 9.0, 4.9]],
		"palms": [[400, 1624], [1920, 1640], [984, 1440], [680, 480], [1840, 280], [864, 1568]]
	},
	"inferno": {
		"title": "Harbor Lane",
		"floor_col": Color(0.60, 0.55, 0.48),
		"wall_col": Color(0.62, 0.40, 0.30),
		"trim_col": Color(0.40, 0.30, 0.24),
		"box_col": Color(0.42, 0.30, 0.18),
		"walls": [
			[0, 0, 2400, 80, 6.2, "wall"], [0, 80, 160, 1520, 6.5, "wall"], [800, 80, 80, 400, 5.5, "wall"],
			[1520, 80, 240, 320, 6.2, "wall"], [2320, 80, 80, 560, 6.0, "wall"], [1600, 560, 160, 240, 6.2, "wall"],
			[800, 640, 80, 160, 6.2, "wall"], [2240, 640, 160, 1040, 5.7, "wall"], [400, 800, 560, 720, 5.4, "wall"],
			[1280, 800, 480, 160, 5.5, "wall"], [1280, 1120, 480, 400, 6.2, "wall"], [0, 1600, 160, 80, 6.0, "wall"],
			[0, 1680, 640, 240, 5.7, "wall"], [1760, 1680, 640, 240, 6.2, "wall"], [0, 1920, 2400, 80, 5.4, "wall"]
		],
		"sites": {"A": Rect2(1760, 80, 560, 560), "B": Rect2(160, 80, 640, 720)},
		"spawns": {"T": Rect2(640, 1680, 1120, 240), "CT": Rect2(880, 80, 640, 320)},
		"callouts": [
			["T-SPAWN", Vector2(1160, 1800)], ["DOCK ROAD", Vector2(1120, 1560)], ["SEA ALLEY", Vector2(280, 1200)], ["B HARBOR", Vector2(440, 400)], ["MID ALLEY", Vector2(1080, 1040)], ["SQUARE", Vector2(1200, 560)], ["CT SPAWN", Vector2(1160, 200)], ["WAREHOUSES", Vector2(1960, 1040)], ["A YARD", Vector2(2000, 360)], ["LINK", Vector2(1480, 1000)]
		],
		"waypoints": [
			Vector2(1160, 1800), Vector2(1120, 1560), Vector2(280, 1560), Vector2(280, 1280), Vector2(280, 840), Vector2(440, 400), Vector2(1080, 1200), Vector2(1080, 840), Vector2(1200, 560), Vector2(1160, 200), Vector2(1960, 1560), Vector2(1960, 1040), Vector2(2000, 360), Vector2(1480, 1000), Vector2(840, 520), Vector2(1640, 440), Vector2(1960, 680), Vector2(1120, 1000), Vector2(1816, 440)
		],
		"graph": {
			0: [1], 1: [0,2,6,10], 2: [1,3], 3: [2,4], 4: [3,5], 5: [4,14], 6: [1,7], 7: [6,8,17], 8: [7,9,14,15], 9: [8], 10: [1,11], 11: [10,13,16], 12: [16,18], 13: [11,17], 14: [5,8], 15: [8,18], 16: [11,12], 17: [7,13], 18: [12,15]
		},
		"lanes": {"A_LONG": 12, "A_SHORT": 15, "MID": 8, "B_TUN": 5},
		"props": [
			["crate", 320, 240, 2.6, 2.2, 2.6, 0, 0.0],
			["crate", 320, 240, 2.0, 1.6, 2.0, 30, 2.2],
			["crate", 600, 520, 2.8, 2.0, 2.8, 10, 0.0],
			["barrel", 240, 600, 0.0],
			["barrel", 272, 624, 0.0],
			["barrel", 240, 640, 0.0],
			["crate", 560, 160, 2.4, 1.8, 2.4, 0, 0.0],
			["crate", 1920, 240, 2.6, 2.2, 2.6, 0, 0.0],
			["crate", 2120, 200, 2.4, 1.8, 2.4, 15, 0.0],
			["crate", 2000, 480, 2.2, 1.4, 2.2, 0, 0.0],
			["barrel", 1840, 200, 0.0],
			["barrel", 1872, 232, 0.0],
			["pillar", 1160, 664, 1.20, 3.0],
			["crate", 280, 1040, 2.2, 1.5, 2.2, 0, 0.0],
			["crate", 1032, 1336, 2.0, 1.4, 2.0, 0, 0.0],
			["crate", 1960, 1240, 2.4, 1.8, 2.4, 20, 0.0],
			["crate", 2080, 840, 2.2, 1.4, 2.2, 0, 0.0],
			["barrel", 1168, 1384, 0.0],
			["barrel", 256, 1440, 0.0],
			["crate", 1328, 176, 2.0, 1.3, 2.0, 0, 0.0]
		],
		"awnings": [[1120, 1560, 7.0, 3.0, 3.4], [1960, 1560, 5.0, 3.0, 3.4], [1480, 1000, 5.0, 2.0, 3.4]],
		"palms": [[400, 1624], [720, 200], [1320, 440]]
	},
	"aim_map": {
		"title": "Aim Map",
		"floor_col": Color(0.56, 0.58, 0.62),
		"wall_col": Color(0.42, 0.45, 0.50),
		"trim_col": Color(0.86, 0.46, 0.14),
		"box_col": Color(0.52, 0.36, 0.22),
		"walls": [
			[0, 0, 2400, 40, 5.4, "wall"], [0, 1960, 2400, 40, 5.4, "wall"],
			[0, 0, 40, 2000, 5.4, "wall"], [2360, 0, 40, 2000, 5.4, "wall"],
			# Clean Open Center Aim Botz Range (side cover only, zero spawn obstruction)
			[360, 1340, 130, 110, 1.9, "box"], [1910, 1340, 130, 110, 1.9, "box"],
			[360, 540, 130, 110, 1.9, "box"],  [1910, 540, 130, 110, 1.9, "box"],
			[220, 920, 120, 160, 3.4, "wall"],  [2060, 920, 120, 160, 3.4, "wall"]
		],
		"sites": {"A": Rect2(1020, 820, 360, 360), "B": Rect2(1020, 820, 360, 360)},
		"spawns": {"T": Rect2(860, 1680, 680, 220), "CT": Rect2(860, 100, 680, 220)},
		"callouts": [
			["AIM ARENA", Vector2(1200, 1000)]
		],
		"waypoints": [
			Vector2(1200, 1780), Vector2(600, 1520), Vector2(1800, 1520),
			Vector2(600, 1000),  Vector2(1200, 1140), Vector2(1800, 1000),
			Vector2(600, 480),   Vector2(1800, 480),  Vector2(1200, 220)
		],
		"graph": {
			0:[1,2,4], 1:[0,3,4], 2:[0,4,5], 3:[1,4,6], 4:[0,1,2,3,5,6,7,8],
			5:[2,4,7], 6:[3,4,8], 7:[4,5,8], 8:[4,6,7]
		},
		"lanes": {"A_LONG": 5, "A_SHORT": 4, "MID": 4, "B_TUN": 3}
	},
	"nuke": {
		"title": "Nuke",
		"floor_col": Color(0.46, 0.49, 0.53),
		"wall_col": Color(0.26, 0.42, 0.58),
		"trim_col": Color(0.86, 0.68, 0.16),
		"box_col": Color(0.24, 0.48, 0.68),
		"walls": [
			[0, 0, 2400, 40, 6.0, "wall"], [0, 1960, 2400, 40, 6.0, "wall"],
			[0, 0, 40, 2000, 6.0, "wall"], [2360, 0, 40, 2000, 6.0, "wall"],
			[680, 1480, 220, 200, 4.8, "wall"], [1440, 1480, 220, 200, 4.8, "wall"],
			[360, 1040, 200, 340, 5.0, "wall"], [360, 580, 180, 300, 5.0, "wall"],
			[860, 960, 240, 260, 5.0, "wall"], [1340, 960, 220, 260, 5.0, "wall"],
			[1760, 1080, 220, 280, 5.0, "wall"], [1760, 600, 200, 280, 5.0, "wall"],
			[1920, 320, 110, 110, 2.4, "box"], [2140, 260, 95, 95, 2.0, "box"],
			[220, 300, 110, 110, 2.4, "box"], [460, 250, 95, 95, 2.0, "box"],
			[920, 260, 140, 140, 4.8, "wall"], [1440, 260, 160, 140, 4.8, "wall"]
		],
		"sites": {"A": Rect2(1780, 180, 480, 360), "B": Rect2(140, 160, 480, 380)},
		"spawns": {"T": Rect2(840, 1730, 640, 220), "CT": Rect2(940, 45, 540, 165)},
		"callouts": [["YARD", Vector2(2040, 1060)], ["HUT / A", Vector2(1820, 360)], ["RAMP", Vector2(360, 1020)], ["SECRET", Vector2(240, 420)]],
		"waypoints": [
			Vector2(1150, 1820), Vector2(1150, 1460), Vector2(580, 1420), Vector2(260, 1100),
			Vector2(220, 680), Vector2(360, 380), Vector2(1180, 1080), Vector2(1190, 620),
			Vector2(1580, 800), Vector2(1680, 440), Vector2(2040, 1480), Vector2(2040, 1060),
			Vector2(2040, 660), Vector2(2120, 400), Vector2(1200, 120), Vector2(760, 340), Vector2(1620, 200)
		],
		"graph": {0:[1,2,10], 1:[0,2,6,10], 2:[0,1,3], 3:[2,4], 4:[3,5], 5:[4,15], 6:[1,7,8], 7:[6,14,15,16], 8:[6,9], 9:[8,13,16], 10:[0,1,11], 11:[10,12], 12:[11,13], 13:[9,12,16], 14:[7,15,16], 15:[5,7,14], 16:[7,9,13,14]},
		"lanes": {"A_LONG": 13, "A_SHORT": 9, "MID": 7, "B_TUN": 5}
	},
	"overpass": {
		"title": "Overpass",
		"floor_col": Color(0.55, 0.56, 0.52),
		"wall_col": Color(0.62, 0.60, 0.54),
		"trim_col": Color(0.28, 0.44, 0.30),
		"box_col": Color(0.45, 0.34, 0.22),
		"walls": [
			[0, 0, 2400, 40, 5.6, "wall"], [0, 1960, 2400, 40, 5.6, "wall"],
			[0, 0, 40, 2000, 5.6, "wall"], [2360, 0, 40, 2000, 5.6, "wall"],
			[700, 1520, 200, 180, 4.6, "wall"], [1440, 1520, 200, 180, 4.6, "wall"],
			[340, 1080, 180, 340, 4.6, "wall"], [340, 640, 180, 280, 4.6, "wall"],
			[840, 1000, 220, 240, 4.6, "wall"], [1340, 1000, 220, 240, 4.6, "wall"],
			[1740, 1120, 220, 240, 4.6, "wall"], [1740, 660, 180, 260, 4.6, "wall"],
			[1920, 360, 100, 100, 2.2, "box"], [2140, 280, 90, 85, 1.9, "box"],
			[220, 320, 100, 100, 2.2, "box"], [460, 260, 90, 85, 1.9, "box"],
			[920, 240, 140, 140, 4.6, "wall"], [1440, 240, 160, 140, 4.6, "wall"]
		],
		"sites": {"A": Rect2(1780, 180, 480, 360), "B": Rect2(140, 160, 480, 380)},
		"spawns": {"T": Rect2(840, 1730, 640, 220), "CT": Rect2(940, 45, 540, 165)},
		"callouts": [["LONG A", Vector2(2040, 1060)], ["BATHROOMS", Vector2(1580, 740)], ["FOUNTAIN", Vector2(1180, 920)], ["MONSTER B", Vector2(240, 1020)]],
		"waypoints": [
			Vector2(1150, 1820), Vector2(1150, 1460), Vector2(580, 1420), Vector2(220, 1100),
			Vector2(220, 680), Vector2(360, 380), Vector2(1180, 1080), Vector2(1190, 620),
			Vector2(1580, 800), Vector2(1680, 440), Vector2(2040, 1480), Vector2(2040, 1060),
			Vector2(2040, 660), Vector2(2040, 340), Vector2(1200, 120), Vector2(760, 340), Vector2(1620, 200)
		],
		"graph": {0:[1,2,10], 1:[0,2,6,10], 2:[0,1,3], 3:[2,4], 4:[3,5], 5:[4,15], 6:[1,7,8], 7:[6,14,15,16], 8:[6,9], 9:[8,13,16], 10:[0,1,11], 11:[10,12], 12:[11,13], 13:[9,12,16], 14:[7,15,16], 15:[5,7,14], 16:[7,9,13,14]},
		"lanes": {"A_LONG": 13, "A_SHORT": 9, "MID": 7, "B_TUN": 5}
	},
	"ancient": {
		"title": "Ancient",
		"floor_col": Color(0.42, 0.45, 0.36),
		"wall_col": Color(0.36, 0.40, 0.33),
		"trim_col": Color(0.62, 0.52, 0.24),
		"box_col": Color(0.38, 0.35, 0.28),
		"walls": [
			[0, 0, 2400, 40, 5.8, "wall"], [0, 1960, 2400, 40, 5.8, "wall"],
			[0, 0, 40, 2000, 5.8, "wall"], [2360, 0, 40, 2000, 5.8, "wall"],
			[720, 1520, 190, 180, 4.8, "wall"], [1440, 1520, 190, 180, 4.8, "wall"],
			[360, 1080, 190, 340, 4.8, "wall"], [360, 640, 190, 280, 4.8, "wall"],
			[860, 980, 220, 240, 4.8, "wall"], [1340, 980, 220, 240, 4.8, "wall"],
			[1740, 1120, 200, 240, 4.8, "wall"], [1740, 660, 180, 260, 4.8, "wall"],
			[1920, 360, 100, 100, 2.2, "box"], [2140, 280, 90, 85, 1.9, "box"],
			[220, 320, 100, 100, 2.2, "box"], [460, 260, 90, 85, 1.9, "box"],
			[920, 240, 140, 140, 4.8, "wall"], [1440, 240, 160, 140, 4.8, "wall"]
		],
		"sites": {"A": Rect2(1780, 180, 480, 360), "B": Rect2(140, 160, 480, 380)},
		"spawns": {"T": Rect2(840, 1730, 640, 220), "CT": Rect2(940, 45, 540, 165)},
		"callouts": [["A MAIN", Vector2(2040, 1060)], ["DONUT", Vector2(1580, 740)], ["TEMPLE MID", Vector2(1180, 880)], ["B CAVE", Vector2(240, 1020)]],
		"waypoints": [
			Vector2(1150, 1820), Vector2(1150, 1460), Vector2(580, 1420), Vector2(220, 1100),
			Vector2(220, 680), Vector2(360, 380), Vector2(1180, 1080), Vector2(1190, 620),
			Vector2(1580, 800), Vector2(1680, 440), Vector2(2040, 1480), Vector2(2040, 1060),
			Vector2(2040, 660), Vector2(2040, 340), Vector2(1200, 120), Vector2(760, 340), Vector2(1620, 200)
		],
		"graph": {0:[1,2,10], 1:[0,2,6,10], 2:[0,1,3], 3:[2,4], 4:[3,5], 5:[4,15], 6:[1,7,8], 7:[6,14,15,16], 8:[6,9], 9:[8,13,16], 10:[0,1,11], 11:[10,12], 12:[11,13], 13:[9,12,16], 14:[7,15,16], 15:[5,7,14], 16:[7,9,13,14]},
		"lanes": {"A_LONG": 13, "A_SHORT": 9, "MID": 7, "B_TUN": 5}
	},
	"anubis": {
		"title": "Anubis",
		"floor_col": Color(0.84, 0.72, 0.50),
		"wall_col": Color(0.76, 0.62, 0.42),
		"trim_col": Color(0.18, 0.58, 0.62),
		"box_col": Color(0.54, 0.40, 0.24),
		"walls": [
			[0, 0, 2400, 40, 5.6, "wall"], [0, 1960, 2400, 40, 5.6, "wall"],
			[0, 0, 40, 2000, 5.6, "wall"], [2360, 0, 40, 2000, 5.6, "wall"],
			[700, 1520, 200, 180, 4.6, "wall"], [1440, 1520, 200, 180, 4.6, "wall"],
			[340, 1080, 180, 340, 4.6, "wall"], [340, 640, 180, 280, 4.6, "wall"],
			[840, 1000, 220, 240, 4.6, "wall"], [1340, 1000, 220, 240, 4.6, "wall"],
			[1740, 1120, 220, 240, 4.6, "wall"], [1740, 660, 180, 260, 4.6, "wall"],
			[1920, 360, 100, 100, 2.2, "box"], [2140, 280, 90, 85, 1.9, "box"],
			[220, 320, 100, 100, 2.2, "box"], [460, 260, 90, 85, 1.9, "box"],
			[920, 240, 140, 140, 4.6, "wall"], [1440, 240, 160, 140, 4.6, "wall"]
		],
		"sites": {"A": Rect2(1780, 180, 480, 360), "B": Rect2(140, 160, 480, 380)},
		"spawns": {"T": Rect2(840, 1730, 640, 220), "CT": Rect2(940, 45, 540, 165)},
		"callouts": [["A MAIN", Vector2(2040, 1060)], ["CANAL", Vector2(1580, 740)], ["BRIDGE MID", Vector2(1180, 880)], ["B TEMPLE", Vector2(240, 1020)]],
		"waypoints": [
			Vector2(1150, 1820), Vector2(1150, 1460), Vector2(580, 1420), Vector2(220, 1100),
			Vector2(220, 680), Vector2(360, 380), Vector2(1180, 1080), Vector2(1190, 620),
			Vector2(1580, 800), Vector2(1680, 440), Vector2(2040, 1480), Vector2(2040, 1060),
			Vector2(2040, 660), Vector2(2040, 340), Vector2(1200, 120), Vector2(760, 340), Vector2(1620, 200)
		],
		"graph": {0:[1,2,10], 1:[0,2,6,10], 2:[0,1,3], 3:[2,4], 4:[3,5], 5:[4,15], 6:[1,7,8], 7:[6,14,15,16], 8:[6,9], 9:[8,13,16], 10:[0,1,11], 11:[10,12], 12:[11,13], 13:[9,12,16], 14:[7,15,16], 15:[5,7,14], 16:[7,9,13,14]},
		"lanes": {"A_LONG": 13, "A_SHORT": 9, "MID": 7, "B_TUN": 5}
	},
	"vertigo": {
		"title": "Vertigo",
		"floor_col": Color(0.58, 0.59, 0.61),
		"wall_col": Color(0.45, 0.47, 0.50),
		"trim_col": Color(0.92, 0.48, 0.10),
		"box_col": Color(0.62, 0.46, 0.22),
		"walls": [
			[0, 0, 2400, 40, 4.4, "wall"], [0, 1960, 2400, 40, 4.4, "wall"],
			[0, 0, 40, 2000, 4.4, "wall"], [2360, 0, 40, 2000, 4.4, "wall"],
			[700, 1520, 200, 180, 4.4, "wall"], [1440, 1520, 200, 180, 4.4, "wall"],
			[340, 1080, 180, 340, 4.4, "wall"], [340, 640, 180, 280, 4.4, "wall"],
			[840, 1000, 220, 240, 4.4, "wall"], [1340, 1000, 220, 240, 4.4, "wall"],
			[1740, 1120, 220, 240, 4.4, "wall"], [1740, 660, 180, 260, 4.4, "wall"],
			[1920, 360, 100, 100, 2.2, "box"], [2140, 280, 90, 85, 1.9, "box"],
			[220, 320, 100, 100, 2.2, "box"], [460, 260, 90, 85, 1.9, "box"],
			[920, 240, 140, 140, 4.4, "wall"], [1440, 240, 160, 140, 4.4, "wall"]
		],
		"sites": {"A": Rect2(1780, 180, 480, 360), "B": Rect2(140, 160, 480, 380)},
		"spawns": {"T": Rect2(840, 1730, 640, 220), "CT": Rect2(940, 45, 540, 165)},
		"callouts": [["A RAMP", Vector2(2040, 1060)], ["ELEVATOR", Vector2(1580, 740)], ["MID", Vector2(1180, 880)], ["B STAIRS", Vector2(240, 1020)]],
		"waypoints": [
			Vector2(1150, 1820), Vector2(1150, 1460), Vector2(580, 1420), Vector2(220, 1100),
			Vector2(220, 680), Vector2(360, 380), Vector2(1180, 1080), Vector2(1190, 620),
			Vector2(1580, 800), Vector2(1680, 440), Vector2(2040, 1480), Vector2(2040, 1060),
			Vector2(2040, 660), Vector2(2040, 340), Vector2(1200, 120), Vector2(760, 340), Vector2(1620, 200)
		],
		"graph": {0:[1,2,10], 1:[0,2,6,10], 2:[0,1,3], 3:[2,4], 4:[3,5], 5:[4,15], 6:[1,7,8], 7:[6,14,15,16], 8:[6,9], 9:[8,13,16], 10:[0,1,11], 11:[10,12], 12:[11,13], 13:[9,12,16], 14:[7,15,16], 15:[5,7,14], 16:[7,9,13,14]},
		"lanes": {"A_LONG": 13, "A_SHORT": 9, "MID": 7, "B_TUN": 5}
	},
	"train": {
		"title": "Train",
		"floor_col": Color(0.46, 0.44, 0.42),
		"wall_col": Color(0.48, 0.34, 0.28),
		"trim_col": Color(0.28, 0.32, 0.36),
		"box_col": Color(0.62, 0.22, 0.18),
		"walls": [
			[0, 0, 2400, 40, 5.6, "wall"], [0, 1960, 2400, 40, 5.6, "wall"],
			[0, 0, 40, 2000, 5.6, "wall"], [2360, 0, 40, 2000, 5.6, "wall"],
			[700, 1520, 200, 180, 4.6, "wall"], [1440, 1520, 200, 180, 4.6, "wall"],
			[340, 1080, 180, 340, 4.6, "wall"], [340, 640, 180, 280, 4.6, "wall"],
			[840, 1000, 220, 240, 4.6, "wall"], [1340, 1000, 220, 240, 4.6, "wall"],
			[1740, 1120, 220, 240, 4.6, "wall"], [1740, 660, 180, 260, 4.6, "wall"],
			[1900, 320, 220, 90, 2.5, "box"], [1900, 460, 220, 90, 2.5, "box"],
			[220, 300, 220, 90, 2.5, "box"], [220, 440, 220, 90, 2.5, "box"],
			[920, 240, 140, 140, 4.6, "wall"], [1440, 240, 160, 140, 4.6, "wall"]
		],
		"sites": {"A": Rect2(1780, 180, 480, 360), "B": Rect2(140, 160, 480, 380)},
		"spawns": {"T": Rect2(840, 1730, 640, 220), "CT": Rect2(940, 45, 540, 165)},
		"callouts": [["IVY / A", Vector2(2040, 1060)], ["POPDOG", Vector2(1580, 740)], ["T MAIN", Vector2(1180, 880)], ["B HALLS", Vector2(240, 1020)]],
		"waypoints": [
			Vector2(1150, 1820), Vector2(1150, 1460), Vector2(580, 1420), Vector2(220, 1100),
			Vector2(220, 680), Vector2(360, 580), Vector2(1180, 1080), Vector2(1190, 620),
			Vector2(1580, 800), Vector2(1680, 440), Vector2(2040, 1480), Vector2(2040, 1060),
			Vector2(2040, 660), Vector2(2040, 240), Vector2(1200, 120), Vector2(760, 340), Vector2(1620, 200)
		],
		"graph": {0:[1,2,10], 1:[0,2,6,10], 2:[0,1,3], 3:[2,4], 4:[3,5], 5:[4,15], 6:[1,7,8], 7:[6,14,15,16], 8:[6,9], 9:[8,13,16], 10:[0,1,11], 11:[10,12], 12:[11,13], 13:[9,12,16], 14:[7,15,16], 15:[5,7,14], 16:[7,9,13,14]},
		"lanes": {"A_LONG": 13, "A_SHORT": 9, "MID": 7, "B_TUN": 5}
	},
	"cache": {
		"title": "Cache",
		"floor_col": Color(0.56, 0.57, 0.54),
		"wall_col": Color(0.50, 0.54, 0.48),
		"trim_col": Color(0.32, 0.42, 0.28),
		"box_col": Color(0.42, 0.45, 0.34),
		"walls": [
			[0, 0, 2400, 40, 5.6, "wall"], [0, 1960, 2400, 40, 5.6, "wall"],
			[0, 0, 40, 2000, 5.6, "wall"], [2360, 0, 40, 2000, 5.6, "wall"],
			[700, 1520, 200, 180, 4.6, "wall"], [1440, 1520, 200, 180, 4.6, "wall"],
			[340, 1080, 180, 340, 4.6, "wall"], [340, 640, 180, 280, 4.6, "wall"],
			[840, 1000, 220, 240, 4.6, "wall"], [1340, 1000, 220, 240, 4.6, "wall"],
			[1740, 1120, 220, 240, 4.6, "wall"], [1740, 660, 180, 260, 4.6, "wall"],
			[1920, 360, 100, 100, 2.2, "box"], [2140, 280, 90, 85, 1.9, "box"],
			[220, 320, 100, 100, 2.2, "box"], [460, 260, 90, 85, 1.9, "box"],
			[920, 240, 140, 140, 4.6, "wall"], [1440, 240, 160, 140, 4.6, "wall"]
		],
		"sites": {"A": Rect2(1780, 180, 480, 360), "B": Rect2(140, 160, 480, 380)},
		"spawns": {"T": Rect2(840, 1730, 640, 220), "CT": Rect2(940, 45, 540, 165)},
		"callouts": [["A MAIN / FORKLIFT", Vector2(2040, 1060)], ["HIGHWAY", Vector2(1580, 740)], ["MID GARAGE", Vector2(1180, 880)], ["B CHECKERS", Vector2(240, 1020)]],
		"waypoints": [
			Vector2(1150, 1820), Vector2(1150, 1460), Vector2(580, 1420), Vector2(220, 1100),
			Vector2(220, 680), Vector2(360, 380), Vector2(1180, 1080), Vector2(1190, 620),
			Vector2(1580, 800), Vector2(1680, 440), Vector2(2040, 1480), Vector2(2040, 1060),
			Vector2(2040, 660), Vector2(2040, 340), Vector2(1200, 120), Vector2(760, 340), Vector2(1620, 200)
		],
		"graph": {0:[1,2,10], 1:[0,2,6,10], 2:[0,1,3], 3:[2,4], 4:[3,5], 5:[4,15], 6:[1,7,8], 7:[6,14,15,16], 8:[6,9], 9:[8,13,16], 10:[0,1,11], 11:[10,12], 12:[11,13], 13:[9,12,16], 14:[7,15,16], 15:[5,7,14], 16:[7,9,13,14]},
		"lanes": {"A_LONG": 13, "A_SHORT": 9, "MID": 7, "B_TUN": 5}
	},
	"cobblestone": {
		"title": "Cobblestone",
		"floor_col": Color(0.50, 0.50, 0.48),
		"wall_col": Color(0.56, 0.54, 0.50),
		"trim_col": Color(0.38, 0.34, 0.28),
		"box_col": Color(0.45, 0.32, 0.20),
		"walls": [
			[0, 0, 2400, 40, 6.0, "wall"], [0, 1960, 2400, 40, 6.0, "wall"],
			[0, 0, 40, 2000, 6.0, "wall"], [2360, 0, 40, 2000, 6.0, "wall"],
			[700, 1520, 200, 180, 5.2, "wall"], [1440, 1520, 200, 180, 5.2, "wall"],
			[340, 1080, 180, 340, 5.2, "wall"], [340, 640, 180, 280, 5.2, "wall"],
			[840, 1000, 220, 240, 5.2, "wall"], [1340, 1000, 220, 240, 5.2, "wall"],
			[1740, 1120, 220, 240, 5.2, "wall"], [1740, 660, 180, 260, 5.2, "wall"],
			[1920, 360, 100, 100, 2.2, "box"], [2140, 280, 90, 85, 1.9, "box"],
			[220, 320, 100, 100, 2.2, "box"], [460, 260, 90, 85, 1.9, "box"],
			[920, 240, 140, 140, 5.2, "wall"], [1440, 240, 160, 140, 5.2, "wall"]
		],
		"sites": {"A": Rect2(1780, 180, 480, 360), "B": Rect2(140, 160, 480, 380)},
		"spawns": {"T": Rect2(840, 1730, 640, 220), "CT": Rect2(940, 45, 540, 165)},
		"callouts": [["LONG A", Vector2(2040, 1060)], ["COURTYARD", Vector2(1180, 880)], ["DROP ROOM", Vector2(580, 680)], ["B PLAT", Vector2(240, 360)]],
		"waypoints": [
			Vector2(1150, 1820), Vector2(1150, 1460), Vector2(580, 1420), Vector2(220, 1100),
			Vector2(220, 680), Vector2(360, 380), Vector2(1180, 1080), Vector2(1190, 620),
			Vector2(1580, 800), Vector2(1680, 440), Vector2(2040, 1480), Vector2(2040, 1060),
			Vector2(2040, 660), Vector2(2040, 340), Vector2(1200, 120), Vector2(760, 340), Vector2(1620, 200)
		],
		"graph": {0:[1,2,10], 1:[0,2,6,10], 2:[0,1,3], 3:[2,4], 4:[3,5], 5:[4,15], 6:[1,7,8], 7:[6,14,15,16], 8:[6,9], 9:[8,13,16], 10:[0,1,11], 11:[10,12], 12:[11,13], 13:[9,12,16], 14:[7,15,16], 15:[5,7,14], 16:[7,9,13,14]},
		"lanes": {"A_LONG": 13, "A_SHORT": 9, "MID": 7, "B_TUN": 5}
	},
	"office": {
		"title": "Office",
		"floor_col": Color(0.76, 0.78, 0.80),
		"wall_col": Color(0.84, 0.85, 0.88),
		"trim_col": Color(0.24, 0.34, 0.46),
		"box_col": Color(0.46, 0.36, 0.24),
		"walls": [
			[0, 0, 2400, 40, 4.6, "wall"], [0, 1960, 2400, 40, 4.6, "wall"],
			[0, 0, 40, 2000, 4.6, "wall"], [2360, 0, 40, 2000, 4.6, "wall"],
			[700, 1520, 200, 180, 4.2, "wall"], [1440, 1520, 200, 180, 4.2, "wall"],
			[340, 1080, 180, 340, 4.2, "wall"], [340, 640, 180, 280, 4.2, "wall"],
			[840, 1000, 220, 240, 4.2, "wall"], [1340, 1000, 220, 240, 4.2, "wall"],
			[1740, 1120, 220, 240, 4.2, "wall"], [1740, 660, 180, 260, 4.2, "wall"],
			[1920, 360, 100, 100, 1.6, "box"], [2140, 280, 90, 85, 1.5, "box"],
			[220, 320, 100, 100, 1.6, "box"], [460, 260, 90, 85, 1.5, "box"],
			[920, 240, 140, 140, 4.2, "wall"], [1440, 240, 160, 140, 4.2, "wall"]
		],
		"sites": {"A": Rect2(1780, 180, 480, 360), "B": Rect2(140, 160, 480, 380)},
		"spawns": {"T": Rect2(840, 1730, 640, 220), "CT": Rect2(940, 45, 540, 165)},
		"callouts": [["LONG HALL", Vector2(2040, 1060)], ["PROJECTOR", Vector2(1580, 740)], ["PAPER", Vector2(1180, 880)], ["GARAGE", Vector2(240, 1020)]],
		"waypoints": [
			Vector2(1150, 1820), Vector2(1150, 1460), Vector2(580, 1420), Vector2(220, 1100),
			Vector2(220, 680), Vector2(360, 380), Vector2(1180, 1080), Vector2(1190, 620),
			Vector2(1580, 800), Vector2(1680, 440), Vector2(2040, 1480), Vector2(2040, 1060),
			Vector2(2040, 660), Vector2(2040, 340), Vector2(1200, 120), Vector2(760, 340), Vector2(1620, 200)
		],
		"graph": {0:[1,2,10], 1:[0,2,6,10], 2:[0,1,3], 3:[2,4], 4:[3,5], 5:[4,15], 6:[1,7,8], 7:[6,14,15,16], 8:[6,9], 9:[8,13,16], 10:[0,1,11], 11:[10,12], 12:[11,13], 13:[9,12,16], 14:[7,15,16], 15:[5,7,14], 16:[7,9,13,14]},
		"lanes": {"A_LONG": 13, "A_SHORT": 9, "MID": 7, "B_TUN": 5}
	},
	"italy": {
		"title": "Italy",
		"floor_col": Color(0.68, 0.64, 0.56),
		"wall_col": Color(0.82, 0.72, 0.58),
		"trim_col": Color(0.72, 0.34, 0.22),
		"box_col": Color(0.48, 0.34, 0.20),
		"walls": [
			[0, 0, 2400, 40, 5.6, "wall"], [0, 1960, 2400, 40, 5.6, "wall"],
			[0, 0, 40, 2000, 5.6, "wall"], [2360, 0, 40, 2000, 5.6, "wall"],
			[700, 1520, 200, 180, 4.8, "wall"], [1440, 1520, 200, 180, 4.8, "wall"],
			[340, 1080, 180, 340, 4.8, "wall"], [340, 640, 180, 280, 4.8, "wall"],
			[840, 1000, 220, 240, 4.8, "wall"], [1340, 1000, 220, 240, 4.8, "wall"],
			[1740, 1120, 220, 240, 4.8, "wall"], [1740, 660, 180, 260, 4.8, "wall"],
			[1920, 360, 100, 100, 2.2, "box"], [2140, 280, 90, 85, 1.9, "box"],
			[220, 320, 100, 100, 2.2, "box"], [460, 260, 90, 85, 1.9, "box"],
			[920, 240, 140, 140, 4.8, "wall"], [1440, 240, 160, 140, 4.8, "wall"]
		],
		"sites": {"A": Rect2(1780, 180, 480, 360), "B": Rect2(140, 160, 480, 380)},
		"spawns": {"T": Rect2(840, 1730, 640, 220), "CT": Rect2(940, 45, 540, 165)},
		"callouts": [["MARKET", Vector2(2040, 1060)], ["APARTMENTS", Vector2(1580, 740)], ["BRIDGE MID", Vector2(1180, 880)], ["WINE CELLAR", Vector2(240, 1020)]],
		"waypoints": [
			Vector2(1150, 1820), Vector2(1150, 1460), Vector2(580, 1420), Vector2(220, 1100),
			Vector2(220, 680), Vector2(360, 380), Vector2(1180, 1080), Vector2(1190, 620),
			Vector2(1580, 800), Vector2(1680, 440), Vector2(2040, 1480), Vector2(2040, 1060),
			Vector2(2040, 660), Vector2(2040, 340), Vector2(1200, 120), Vector2(760, 340), Vector2(1620, 200)
		],
		"graph": {0:[1,2,10], 1:[0,2,6,10], 2:[0,1,3], 3:[2,4], 4:[3,5], 5:[4,15], 6:[1,7,8], 7:[6,14,15,16], 8:[6,9], 9:[8,13,16], 10:[0,1,11], 11:[10,12], 12:[11,13], 13:[9,12,16], 14:[7,15,16], 15:[5,7,14], 16:[7,9,13,14]},
		"lanes": {"A_LONG": 13, "A_SHORT": 9, "MID": 7, "B_TUN": 5}
	}
}

const CROSSHAIR_COLORS := [
	["Зелёный", Color(0.18, 1.0, 0.30)],
	["Голубой", Color(0.20, 0.90, 1.0)],
	["Жёлтый",  Color(1.0, 0.90, 0.20)],
	["Красный", Color(1.0, 0.25, 0.25)],
	["Белый",   Color(0.98, 0.98, 0.98)]
]

# Match & Player Settings
var current_map: String = "dust2"
var game_mode: String = "5v5"
var team_size: int = 5
var bhop_speed: float = 0.0
var bhop_grace: float = 0.0
var player_team: String = "T"
var difficulty: String = "normal"
var match_started: bool = false
var edit_hud_mode: bool = false

var look_sensitivity: float = 1.0
var sfx_vol: float = 0.85
var menu_music_vol: float = 0.35
var fov_val: float = 75.0
var invert_y: bool = false
var show_fps: bool = true
var show_bullet_tracers: bool = true
var show_bullet_impacts: bool = true
var crouch_hold: bool = false
var graphics_quality: String = "low"
var brightness_val: float = 1.0
var world_env: WorldEnvironment = null
var hud_accum: float = 0.0
var cfg_gfx_btns: Dictionary = {}
var cfg_bright_lbl: Label
var cfg_bright_slider: HSlider
var coins: int = 0
var infinite_coins: bool = false
var dev_mode: bool = false
var player_username: String = "Player"
var player_avatar: int = 0
var used_promos: Dictionary = {}
var promo_input: LineEdit
var promo_status_lbl: Label
var profile_name_edit: LineEdit
var profile_avatar_grid: GridContainer
var profile_coins_lbl: Label
var profile_stats_lbl: Label
var total_kills_stat: int = 0
var total_wins_stat: int = 0
var total_cases_opened: int = 0
var roulette_active: bool = false
var roulette_timer: float = 0.0
var roulette_duration: float = 4.2
var roulette_speed: float = 28.0
var roulette_offset: float = 0.0
var roulette_target_idx: int = 0
var roulette_case_idx: int = 0
var roulette_result_wid: String = ""
var roulette_result_skin: String = ""
var roulette_panel: PanelContainer
var roulette_strip: HBoxContainer
var roulette_title_lbl: Label
var roulette_hint_lbl: Label
var roulette_items: Array = []
var dev_panel: PanelContainer

class MapCardArt extends Control:
	var map_id: String = "dust2"
	var main_ref = null

	func _draw() -> void:
		if main_ref == null or not main_ref.MAPS.has(map_id):
			return
		var m: Dictionary = main_ref.MAPS[map_id]
		var fcol: Color = Color(m["floor_col"])
		var wcol: Color = Color(m["wall_col"])
		var tcol: Color = Color(m["trim_col"])
		var w: float = size.x
		var h: float = size.y

		# Map-specific sky & ground gradient
		draw_rect(Rect2(0, 0, w, h * 0.52), wcol.darkened(0.35))
		draw_rect(Rect2(0, h * 0.52, w, h * 0.48), fcol.darkened(0.32))
		# Architectural silhouettes
		draw_rect(Rect2(w * 0.06, h * 0.24, w * 0.34, h * 0.38), wcol.darkened(0.48))
		draw_rect(Rect2(w * 0.58, h * 0.18, w * 0.36, h * 0.44), wcol.darkened(0.42))
		draw_rect(Rect2(0, h * 0.62, w, h * 0.38), Color(0.05, 0.06, 0.09, 0.55))

		# Centered CS2 Map Emblem Circle
		var c := Vector2(w * 0.5, h * 0.46)
		var r: float = minf(w, h) * 0.29
		draw_circle(c, r + 3.0, Color(0.06, 0.08, 0.11, 0.92))
		draw_circle(c, r, tcol.darkened(0.18))
		draw_arc(c, r, 0.0, TAU, 36, tcol.lightened(0.45), 2.5)
		draw_arc(c, r * 0.78, 0.0, TAU, 32, Color(1.0, 1.0, 1.0, 0.35), 1.2)

		var font: Font = ThemeDB.fallback_font
		if font != null:
			var short_t: String = str(m["title"]).to_upper()
			draw_string(font, Vector2(6, c.y + 4), short_t, HORIZONTAL_ALIGNMENT_CENTER, w - 12, 13, Color(1, 1, 1, 0.95))

class LoadingMapOverview extends Control:
	var map_id: String = "dust2"
	var main_ref = null

	func _draw() -> void:
		if main_ref == null or not main_ref.MAPS.has(map_id):
			return
		var m: Dictionary = main_ref.MAPS[map_id]
		var w: float = size.x
		var h: float = size.y
		draw_rect(Rect2(0, 0, w, h), Color(0.06, 0.08, 0.11, 0.96))
		var pad: float = 12.0
		var sx: float = (w - pad * 2.0) / 2400.0
		var sy: float = (h - pad * 2.0) / 2000.0
		var sc: float = minf(sx, sy)
		var ox: float = (w - 2400.0 * sc) * 0.5
		var oy: float = (h - 2000.0 * sc) * 0.5

		# Floor area
		draw_rect(Rect2(ox, oy, 2400.0 * sc, 2000.0 * sc), Color(m["floor_col"]).darkened(0.52))
		# Walls & boxes
		for wl in m["walls"]:
			var rx: float = ox + float(wl[0]) * sc
			var ry: float = oy + float(wl[1]) * sc
			var rw: float = float(wl[2]) * sc
			var rh: float = float(wl[3]) * sc
			var col: Color = Color(m["box_col"]).lightened(0.1) if str(wl[5]) == "box" else Color(0.18, 0.21, 0.26)
			draw_rect(Rect2(rx, ry, rw, rh), col)
		# Spawns (T orange, CT blue)
		var sp: Dictionary = m["spawns"]
		for tk in ["T", "CT"]:
			if sp.has(tk):
				var sr: Rect2 = sp[tk]
				var sc_pt := Vector2(ox + (sr.position.x + sr.size.x * 0.5) * sc, oy + (sr.position.y + sr.size.y * 0.5) * sc)
				draw_circle(sc_pt, 9.0, Color(0.95, 0.58, 0.15, 0.85) if tk == "T" else Color(0.20, 0.62, 0.98, 0.85))
		# Bombsites A and B
		var font: Font = ThemeDB.fallback_font
		var sites: Dictionary = m["sites"]
		for sk in ["A", "B"]:
			if sites.has(sk):
				var sr: Rect2 = sites[sk]
				var sc_pt := Vector2(ox + (sr.position.x + sr.size.x * 0.5) * sc, oy + (sr.position.y + sr.size.y * 0.5) * sc)
				draw_circle(sc_pt, 12.0, Color(0.88, 0.22, 0.18, 0.90))
				if font != null:
					draw_string(font, sc_pt + Vector2(-4.5, 4.5), sk, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color(1, 1, 1))
		draw_rect(Rect2(0, 0, w, h), Color(0.35, 0.45, 0.58, 0.65), false, 2.0)

class RadarControl extends Control:
	var main_ref = null

	func _draw() -> void:
		if main_ref == null or not main_ref.MAPS.has(main_ref.current_map):
			return
		var p: Dictionary = main_ref.get_player()
		if p.is_empty() or not is_instance_valid(p.get("node")):
			return
		var c := Vector2(size.x * 0.5, size.y * 0.5)
		var rad: float = minf(size.x, size.y) * 0.5 - 4.0
		var scale_px: float = 2.15

		# Radar background + rings
		draw_circle(c, rad, Color(0.05, 0.08, 0.12, 0.82))
		draw_arc(c, rad * 0.5, 0.0, TAU, 36, Color(0.32, 0.44, 0.58, 0.25), 1.0)
		draw_line(Vector2(c.x - rad, c.y), Vector2(c.x + rad, c.y), Color(0.32, 0.44, 0.58, 0.16), 1.0)
		draw_line(Vector2(c.x, c.y - rad), Vector2(c.x, c.y + rad), Color(0.32, 0.44, 0.58, 0.16), 1.0)

		var p_pos: Vector3 = p["node"].global_position
		var fwd3: Vector3 = -main_ref.player_cam.global_transform.basis.z if main_ref.player_cam != null else -p["node"].global_transform.basis.z
		var fwd2 := Vector2(fwd3.x, fwd3.z)
		if fwd2.length_squared() < 0.0001:
			fwd2 = Vector2(0.0, -1.0)
		else:
			fwd2 = fwd2.normalized()
		var right2 := Vector2(-fwd2.y, fwd2.x)

		# Build circle clip polygon (24-gon)
		var clip_poly := PackedVector2Array()
		for ci in range(24):
			var ang: float = float(ci) * TAU / 24.0
			clip_poly.append(c + Vector2(cos(ang), sin(ang)) * (rad - 1.5))

		# Draw walls clipped inside radar circle
		var mdata: Dictionary = main_ref.MAPS[main_ref.current_map]
		for w in mdata["walls"]:
			var wx: float = float(w[0]) * 0.04 - 48.0
			var wz: float = float(w[1]) * 0.04 - 40.0
			var ww: float = float(w[2]) * 0.04
			var wd: float = float(w[3]) * 0.04
			var wtype: String = str(w[5])
			var corners := [
				Vector2(wx, wz), Vector2(wx + ww, wz),
				Vector2(wx + ww, wz + wd), Vector2(wx, wz + wd)
			]
			var rpoly := PackedVector2Array()
			var near_any: bool = false
			for pt in corners:
				var d := Vector2(pt.x - p_pos.x, pt.y - p_pos.z)
				var rp := c + Vector2(d.dot(right2), -d.dot(fwd2)) * scale_px
				rpoly.append(rp)
				if rp.distance_to(c) <= rad + 40.0:
					near_any = true
			if not near_any:
				continue
			var clipped: Array = Geometry2D.intersect_polygons(rpoly, clip_poly)
			var wcol: Color = Color(0.48, 0.39, 0.27, 0.85) if wtype == "box" else Color(0.34, 0.42, 0.52, 0.85)
			for sub in clipped:
				if sub.size() >= 3:
					draw_colored_polygon(sub, wcol)

		# Player FOV cone
		var fov_poly := PackedVector2Array([
			c, c + Vector2(-rad * 0.36, -rad * 0.62), c + Vector2(rad * 0.36, -rad * 0.62)
		])
		draw_colored_polygon(fov_poly, Color(1.0, 1.0, 1.0, 0.08))

		# Teammates & spotted enemies
		for a in main_ref.actors:
			if not a["alive"] or a == p or not is_instance_valid(a.get("node")):
				continue
			var apos: Vector3 = a["node"].global_position
			var d := Vector2(apos.x - p_pos.x, apos.z - p_pos.z)
			var off := Vector2(d.dot(right2), -d.dot(fwd2)) * scale_px
			var is_ally: bool = (a["team"] == p["team"])
			if not is_ally:
				var dist_m: float = d.length()
				if dist_m > 22.0 and not main_ref.has_los(p_pos + Vector3(0, 1.35, 0), apos + Vector3(0, 1.25, 0), p["node"]):
					continue
			var clamped: bool = false
			if off.length() > rad - 6.0:
				off = off.normalized() * (rad - 6.0)
				clamped = true
			var dot_col: Color
			if is_ally:
				dot_col = Color(0.32, 0.72, 1.0) if a["team"] == "CT" else Color(0.98, 0.66, 0.22)
			else:
				dot_col = Color(1.0, 0.25, 0.22)
			draw_circle(c + off, 2.6 if clamped else 3.6, dot_col)
			draw_arc(c + off, 2.6 if clamped else 3.6, 0.0, TAU, 12, Color(0.05, 0.07, 0.1, 0.9), 1.0)

		# Bomb (C4) marker
		if main_ref.bomb_state == "PLANTED" or (main_ref.bomb_state == "DROPPED" and p["team"] == "T"):
			var bp: Vector3 = main_ref.bomb_pos
			var bd := Vector2(bp.x - p_pos.x, bp.z - p_pos.z)
			var boff := Vector2(bd.dot(right2), -bd.dot(fwd2)) * scale_px
			if boff.length() > rad - 8.0:
				boff = boff.normalized() * (rad - 8.0)
			var bc: Vector2 = c + boff
			var bcol := Color(1.0, 0.25, 0.2) if main_ref.bomb_state == "PLANTED" else Color(1.0, 0.85, 0.2)
			var dpoly := PackedVector2Array([bc + Vector2(0, -4.5), bc + Vector2(4.5, 0), bc + Vector2(0, 4.5), bc + Vector2(-4.5, 0)])
			draw_colored_polygon(dpoly, bcol)

		# Sites A and B (always shown, clamped to edge if outside radar FOV!)
		var font: Font = ThemeDB.fallback_font
		var sites: Dictionary = mdata["sites"]
		for skey in ["A", "B"]:
			if not sites.has(skey):
				continue
			var r: Rect2 = sites[skey]
			var sc3: Vector3 = main_ref.to_3d(r.position + r.size * 0.5, 0.0)
			var sd := Vector2(sc3.x - p_pos.x, sc3.z - p_pos.z)
			var soff := Vector2(sd.dot(right2), -sd.dot(fwd2)) * scale_px
			var on_edge: bool = false
			if soff.length() > rad - 10.0:
				soff = soff.normalized() * (rad - 10.0)
				on_edge = true
			var sp_pt: Vector2 = c + soff
			var badge_col := Color(1.0, 0.78, 0.22) if skey == "A" else Color(0.98, 0.55, 0.22)
			draw_circle(sp_pt, 8.5, Color(0.10, 0.12, 0.16, 0.92))
			draw_arc(sp_pt, 8.5, 0.0, TAU, 16, badge_col, 1.8 if on_edge else 1.4)
			if font != null:
				draw_string(font, sp_pt + Vector2(-4.2, 4.5), skey, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, badge_col)

		# Player triangle in center
		var p_tri := PackedVector2Array([c + Vector2(0, -5.5), c + Vector2(4.2, 4.2), c + Vector2(0, 2.2), c + Vector2(-4.2, 4.2)])
		draw_colored_polygon(p_tri, Color(1.0, 1.0, 1.0))

		# Outer border ring
		draw_arc(c, rad, 0.0, TAU, 48, Color(0.45, 0.62, 0.80, 0.88), 2.0)

class HudIconDraw extends Control:
	var icon_kind: String = ""
	var weapon_id: String = ""
	var icon_col: Color = Color(0.92, 0.95, 1.0)
	var accent_col: Color = Color(1.0, 0.72, 0.25)

	func _draw() -> void:
		var w: float = size.x
		var h: float = size.y
		if w < 4.0 or h < 4.0:
			return
		var cx: float = w * 0.5
		var cy: float = h * 0.5
		var c: Color = icon_col
		var ac: Color = accent_col
		if icon_kind == "fire":
			# Stylized cartridge / bullet + muzzle spark
			var bw: float = minf(w, h) * 0.22
			var bh: float = minf(w, h) * 0.38
			var bx: float = cx - bw * 0.5
			var by: float = cy - bh * 0.15
			draw_rect(Rect2(bx, by, bw, bh), c)
			draw_rect(Rect2(bx - 1.5, by + bh - 3.0, bw + 3.0, 3.5), ac)
			var tip := PackedVector2Array([Vector2(bx, by), Vector2(bx + bw, by), Vector2(cx, by - bh * 0.65)])
			draw_colored_polygon(tip, ac)
			draw_line(Vector2(cx - bw * 1.1, cy - bh * 0.5), Vector2(cx - bw * 0.6, cy - bh * 0.2), ac, 2.0)
			draw_line(Vector2(cx + bw * 1.1, cy - bh * 0.5), Vector2(cx + bw * 0.6, cy - bh * 0.2), ac, 2.0)
		elif icon_kind == "crouch":
			# Crouching soldier silhouette
			draw_circle(Vector2(cx + 2.0, cy - 11.0), 4.5, c)
			draw_line(Vector2(cx + 1.0, cy - 6.5), Vector2(cx - 4.0, cy + 4.0), c, 4.2)
			draw_line(Vector2(cx - 4.0, cy + 4.0), Vector2(cx + 6.0, cy + 7.0), c, 3.8)
			draw_line(Vector2(cx + 6.0, cy + 7.0), Vector2(cx + 4.0, cy + 15.0), c, 3.5)
			draw_line(Vector2(cx - 4.0, cy + 4.0), Vector2(cx - 9.0, cy + 14.0), c, 3.5)
			draw_line(Vector2(cx, cy - 2.0), Vector2(cx + 10.0, cy - 1.0), ac, 3.0)
		elif icon_kind == "jump":
			# Jumping soldier + upward arrow
			draw_circle(Vector2(cx - 4.0, cy - 9.0), 4.2, c)
			draw_line(Vector2(cx - 4.0, cy - 4.5), Vector2(cx - 5.0, cy + 5.0), c, 3.8)
			draw_line(Vector2(cx - 5.0, cy + 5.0), Vector2(cx - 12.0, cy + 12.0), c, 3.2)
			draw_line(Vector2(cx - 5.0, cy + 5.0), Vector2(cx + 2.0, cy + 11.0), c, 3.2)
			draw_line(Vector2(cx - 4.0, cy - 2.0), Vector2(cx - 12.0, cy - 7.0), c, 2.8)
			draw_line(Vector2(cx - 4.0, cy - 2.0), Vector2(cx + 3.0, cy - 6.0), c, 2.8)
			var ax: float = cx + 12.0
			draw_line(Vector2(ax, cy + 10.0), Vector2(ax, cy - 10.0), ac, 2.8)
			draw_colored_polygon(PackedVector2Array([Vector2(ax - 5.0, cy - 4.0), Vector2(ax + 5.0, cy - 4.0), Vector2(ax, cy - 13.0)]), ac)
		elif icon_kind.begins_with("gren_"):
			var gx: float = cx - 12.0
			if icon_kind == "gren_he":
				draw_circle(Vector2(gx, cy + 2.0), 8.5, c)
				draw_rect(Rect2(gx - 3.0, cy - 10.0, 6.0, 4.5), ac)
				draw_arc(Vector2(gx + 5.0, cy - 8.0), 3.0, 0.0, TAU, 10, ac, 1.5)
			elif icon_kind == "gren_flash":
				draw_rect(Rect2(gx - 5.0, cy - 7.0, 10.0, 17.0), c)
				draw_rect(Rect2(gx - 5.0, cy - 1.0, 10.0, 4.0), ac)
				draw_rect(Rect2(gx - 2.5, cy - 11.0, 5.0, 4.0), ac)
			elif icon_kind == "gren_smoke":
				draw_rect(Rect2(gx - 5.5, cy - 8.0, 11.0, 18.0), c)
				draw_circle(Vector2(gx + 6.0, cy - 9.0), 4.0, Color(0.82, 0.86, 0.92, 0.75))
				draw_circle(Vector2(gx + 10.0, cy - 12.0), 3.0, Color(0.82, 0.86, 0.92, 0.55))
			else:
				# Molotov bottle + flame
				draw_rect(Rect2(gx - 5.0, cy - 2.0, 10.0, 12.0), c)
				draw_rect(Rect2(gx - 2.5, cy - 9.0, 5.0, 7.0), c)
				draw_colored_polygon(PackedVector2Array([Vector2(gx - 3.5, cy - 9.0), Vector2(gx + 3.5, cy - 9.0), Vector2(gx, cy - 16.0)]), Color(1.0, 0.55, 0.12))
		elif icon_kind == "weapon":
			_draw_weapon_silhouette(weapon_id, w, h, c, ac)

	func _draw_weapon_silhouette(wid: String, w: float, h: float, c: Color, ac: Color) -> void:
		var x0: float = w * 0.28
		var x1: float = w * 0.92
		var cy: float = h * 0.52
		var sw: float = x1 - x0
		if wid in ["karambit", "talon"]:
			# Curved claw + ring
			draw_arc(Vector2(x0 + sw * 0.20, cy + 6.0), 4.5, 0.0, TAU, 12, ac, 2.0)
			draw_line(Vector2(x0 + sw * 0.25, cy + 4.0), Vector2(x0 + sw * 0.52, cy - 1.0), ac, 4.5)
			draw_line(Vector2(x0 + sw * 0.52, cy - 1.0), Vector2(x0 + sw * 0.76, cy - 7.0), c, 4.0)
			draw_line(Vector2(x0 + sw * 0.76, cy - 7.0), Vector2(x0 + sw * 0.88, cy + 2.0), c, 2.5)
		elif wid in ["butterfly"]:
			draw_line(Vector2(x0 + sw * 0.14, cy + 5.0), Vector2(x0 + sw * 0.44, cy + 1.0), ac, 3.2)
			draw_line(Vector2(x0 + sw * 0.14, cy + 10.0), Vector2(x0 + sw * 0.44, cy + 4.0), ac, 3.2)
			draw_colored_polygon(PackedVector2Array([Vector2(x0 + sw * 0.44, cy), Vector2(x0 + sw * 0.86, cy - 7.0), Vector2(x0 + sw * 0.78, cy + 3.0)]), c)
		elif wid in ["bayonet", "huntsman", "knife", "ursus", "skeleton"]:
			# Straight / Bowie / Sawback blade
			draw_line(Vector2(x0 + sw * 0.16, cy + 6.0), Vector2(x0 + sw * 0.44, cy + 1.0), ac, 4.8)
			draw_line(Vector2(x0 + sw * 0.44, cy - 5.0), Vector2(x0 + sw * 0.44, cy + 7.0), ac, 3.0)
			var bh_k: float = 7.0 if wid == "huntsman" else 5.0
			draw_colored_polygon(PackedVector2Array([Vector2(x0 + sw * 0.44, cy - bh_k * 0.5), Vector2(x0 + sw * 0.88, cy - 6.0), Vector2(x0 + sw * 0.82, cy + 3.0), Vector2(x0 + sw * 0.44, cy + bh_k * 0.5)]), c)
			if wid == "skeleton":
				draw_circle(Vector2(x0 + sw * 0.30, cy + 3.0), 2.8, Color(0.08, 0.10, 0.14))
		elif wid in ["glock", "usps", "p2000", "p250", "deagle", "fiveseven", "tec9", "cz75", "dualies"]:
			# Pistols
			var px0: float = x0 + sw * 0.22
			var pw: float = sw * (0.50 if wid == "deagle" else 0.42)
			draw_rect(Rect2(px0, cy - 7.0, pw, 6.5), c)
			draw_rect(Rect2(px0 + 2.0, cy - 1.0, 6.5, 11.0), ac)
			if wid == "usps":
				draw_rect(Rect2(px0 + pw, cy - 6.5, sw * 0.24, 5.0), ac)
			elif wid == "tec9":
				draw_rect(Rect2(px0 + pw * 0.55, cy - 1.0, 5.0, 12.0), ac)
			elif wid == "dualies":
				draw_rect(Rect2(px0 + 8.0, cy - 2.0, pw * 0.85, 5.5), ac)
		elif wid in ["awp", "ssg08", "scar20", "g3sg1"]:
			# Snipers with Scope
			draw_rect(Rect2(x0 + sw * 0.08, cy - 2.5, sw * 0.48, 6.5), c)
			draw_rect(Rect2(x0 + sw * 0.56, cy - 1.5, sw * 0.36, 3.0), ac)
			draw_rect(Rect2(x0 + sw * 0.28, cy - 8.5, sw * 0.24, 4.5), ac)
			draw_rect(Rect2(x0 + sw * 0.32, cy + 4.0, 6.0, 7.0), ac)
		elif wid == "negev":
			# Heavy LMG + Box Mag
			draw_rect(Rect2(x0 + sw * 0.08, cy - 4.0, sw * 0.52, 8.0), c)
			draw_rect(Rect2(x0 + sw * 0.60, cy - 2.0, sw * 0.30, 3.5), ac)
			draw_rect(Rect2(x0 + sw * 0.34, cy + 4.0, 13.0, 10.0), ac)
		elif wid in ["nova", "sawedoff", "mag7", "xm1014"]:
			# Shotguns
			draw_rect(Rect2(x0 + sw * 0.10, cy - 3.0, sw * 0.45, 6.5), c)
			draw_rect(Rect2(x0 + sw * 0.55, cy - 2.5, sw * 0.33, 3.0), c)
			draw_rect(Rect2(x0 + sw * 0.55, cy + 1.0, sw * 0.24, 3.0), ac)
		elif wid in ["mp9", "mac10", "mp7", "mp5sd", "p90"]:
			# SMGs
			draw_rect(Rect2(x0 + sw * 0.16, cy - 4.0, sw * 0.44, 7.0), c)
			draw_rect(Rect2(x0 + sw * 0.60, cy - 2.0, sw * (0.24 if wid == "mp5sd" else 0.16), 4.0), ac)
			if wid != "p90":
				draw_rect(Rect2(x0 + sw * 0.38, cy + 3.0, 5.0, 10.0), ac)
			else:
				draw_rect(Rect2(x0 + sw * 0.28, cy - 7.0, sw * 0.26, 3.0), ac)
		else:
			# Assault Rifles (AK curved mag vs M4 straight mag)
			draw_rect(Rect2(x0 + sw * 0.08, cy - 3.5, sw * 0.50, 6.5), c)
			draw_rect(Rect2(x0 + sw * 0.58, cy - 2.0, sw * 0.28, 3.0), ac)
			if wid in ["ak47", "galil"]:
				draw_line(Vector2(x0 + sw * 0.40, cy + 3.0), Vector2(x0 + sw * 0.47, cy + 12.0), ac, 4.5)
			else:
				draw_rect(Rect2(x0 + sw * 0.38, cy + 3.0, 5.5, 9.0), ac)
			if wid == "m4a1s":
				draw_rect(Rect2(x0 + sw * 0.72, cy - 3.0, sw * 0.18, 4.5), ac)
var unlocked_skins: Dictionary = {}
var crosshair_color_idx: int = 0
var crosshair_size: float = 9.0
var crosshair_gap: float = 4.0
var crosshair_dot: bool = true

var equipped_knife: String = "butterfly"
var equipped_glove: String = "default"
var equipped_skins: Dictionary = {
	"knife": "fade", "butterfly": "doppler", "bayonet": "slaughter", "karambit": "fade", "talon": "casehard", "ursus": "slaughter", "skeleton": "emerald",
	"glock": "fade", "usps": "printstream", "p250": "asiimov", "deagle": "blaze",
	"fiveseven": "casehard", "tec9": "asiimov", "cz75": "tigertooth", "dualies": "cobalt",
	"mac10": "fade", "mp9": "hyperbeast", "nova": "hyperbeast", "sawedoff": "crimsonweb", "mag7": "cobalt", "xm1014": "redline", "galil": "redline",
	"famas": "asiimov", "ak47": "redline", "m4a1s": "printstream", "aug": "casehard",
	"ssg08": "dragonlore", "awp": "asiimov"
}
var inv_selected_weapon: String = "ak47"

# Game State
var score_t: int = 0
var score_ct: int = 0
var round_num: int = 1
var phase: String = "MENU"
var freeze_timer: float = 0.0
var buy_timer: float = 40.0
var round_timer: float = 105.0
var round_end_timer: float = 0.0

var tex_cache: Dictionary = {}
var char_mat_cache: Dictionary = {}
var dropped_weapons: Array = []

var bomb_state: String = "CARRIED"
var bomb_carrier: Dictionary = {}
var bomb_pos: Vector3 = Vector3.ZERO
var bomb_site: String = ""
var bomb_timer: float = 40.0
var bomb_beep_acc: float = 0.0
var bomb_mesh: MeshInstance3D

var actors: Array = []
var grenades_active: Array = []
var smokes_active: Array = []
var he_explosions: Array = []
var dualies_side: int = 0
var dual_recoil_r: float = 0.0
var dual_recoil_l: float = 0.0
var fires_active: Array = []
var bullet_tracers: Array = []
var bullet_impacts: Array = []

var player_body: CharacterBody3D
var player_head: Node3D
var player_cam: Camera3D
var menu_cam: Camera3D
var menu_cam_angle: float = 0.0
var gun_pivot: Node3D
var muzzle_flash_mesh: MeshInstance3D
var muzzle_timer: float = 0.0
var gun_recoil: float = 0.0
var vm_idle_pos: Vector3 = Vector3(0.16, -0.16, -0.38)
var vm_idle_rot: Vector3 = Vector3.ZERO
var knife_slash_timer: float = 0.0
var knife_slash_dir: float = 1.0
var knife_slash_mode: int = 0
var inspect_timer: float = 0.0
var inspect_total: float = 1.85
var match_end_timer: float = 0.0
var reload_bolt_played: bool = false
var reload_start_dur: float = 0.0
var draw_timer: float = 0.0
var draw_duration: float = 0.55
var draw_wid: String = ""
var bolt_timer: float = 0.0
var bolt_duration: float = 0.0
var rescoping_level: int = 0
var recoil_pitch: float = 0.0
var recoil_yaw: float = 0.0
var recoil_shot_idx: int = 0
var recoil_reset_timer: float = 0.0
var gun_recoil_rot: float = 0.0
var active_grenade_id: String = ""
var prev_weapon_slot: String = "knife"
var gren_charging: bool = false
var gren_charge_time: float = 0.0
var scope_level: int = 0
var plant_anim_mode: bool = false
var plant_beep_acc: float = 0.0
var bomb_led_mesh: MeshInstance3D
var step_timer: float = 0.0
var is_crouching: bool = false

var joy_touch_id: int = -1
var joy_start: Vector2 = Vector2.ZERO
var joy_vec: Vector2 = Vector2.ZERO
var look_touch_id: int = -1
var fire_held: bool = false
var jump_queued: bool = false
var plant_held: bool = false
var defuse_held: bool = false
var action_progress: float = 0.0
var flash_alpha: float = 0.0
var damage_alpha: float = 0.0
var death_timer: float = 0.0
var death_fade_alpha: float = 0.0
var spectate_cam: Camera3D
var spectate_id: String = ""
var spectate_idx: int = 0
var spectate_bar: PanelContainer
var spectate_lbl: Label

# UI & HUD
var ui_layer: CanvasLayer
var hud_root: Control
var lbl_fps: Label
var radar_ctrl: RadarControl
var crosshair_root: Control
var lbl_score: Label
var lbl_score_t: Label
var lbl_score_ct: Label
var lbl_timer: Label
var lbl_buy_timer: Label
var lbl_vitals: Label
var lbl_banner: Label
var t_avatar_row: HBoxContainer
var ct_avatar_row: HBoxContainer
var t_avatar_cards: Array = []
var ct_avatar_cards: Array = []
var bottom_hud_panel: PanelContainer
var bottom_team_badge: Label
var bottom_hp_lbl: Label
var bottom_hp_bar: ProgressBar
var bottom_armor_lbl: Label
var bottom_money_lbl: Label
var bottom_kills_lbl: Label
var bottom_wpn_icon: Label
var bottom_wpn_name: Label
var bottom_ammo_lbl: Label
var last_player_hp: int = 100
var hp_flash_timer: float = 0.0
var prog_bar: ProgressBar
var btn_buy: Button
var btn_fire: Button
var btn_fire_left: Button
var btn_jump: Button
var btn_crouch: Button
var btn_reload: Button
var btn_drop: Button
var btn_pickup: Button
var btn_scope: Button
var scope_overlay: Control
var btn_plant: Button
var btn_defuse: Button
var nade_bar: HBoxContainer
var nade_buttons: Dictionary = {}
var w_hbox: HBoxContainer
var slot_buttons: Dictionary = {}

# HUD Editor (Position + Scale + Opacity)
var movable_hud: Dictionary = {}
var hud_scales: Dictionary = {}
var hud_alphas: Dictionary = {}
var selected_hud_key: String = "fire"
var hud_edit_panel: PanelContainer
var lbl_hud_sel: Label

var flash_rect: ColorRect
var damage_rect: ColorRect
var death_fade_rect: ColorRect
var menu_panel: PanelContainer
var team_select_panel: PanelContainer
var active_menu_tab: String = "home"
var home_map_lbl: Label
var search_panel: PanelContainer
var search_lbl: Label
var search_timer: float = 0.0
var search_total: float = 4.0
var is_searching_match: bool = false
var loading_panel: PanelContainer
var loading_map_ctrl: LoadingMapOverview
var loading_title_lbl: Label
var loading_sub_lbl: Label
var loading_tip_lbl: Label
var loading_bar: ProgressBar
var loading_pct_lbl: Label
var load_timer: float = 0.0
var load_total: float = 1.6
var is_loading_map: bool = false
var menu_tab_btns: Dictionary = {}
var menu_tab_views: Dictionary = {}
var btn_resume: Button
var btn_pick_t: Button
var btn_pick_ct: Button
var map_btns: Dictionary = {}
var size_btns: Dictionary = {}
var diff_btns: Dictionary = {}

var inv_weapon_list: VBoxContainer
var inv_skin_grid: GridContainer
var inv_preview_lbl: Label
var cfg_sens_lbl: Label
var cfg_sens_slider: HSlider
var cfg_sfx_lbl: Label
var cfg_sfx_slider: HSlider
var cfg_music_lbl: Label
var cfg_music_slider: HSlider
var cfg_fov_lbl: Label
var cfg_fov_slider: HSlider
var cfg_invert_btn: Button
var cfg_fps_btn: Button
var cfg_tracers_btn: Button
var cfg_impacts_btn: Button
var cfg_crouch_btn: Button
var cfg_ch_lbl: Label
var ch_preview_box: Control
var shop_coins_lbl: Label
var shop_case_list: VBoxContainer
var shop_drop_list: VBoxContainer
var shop_result_lbl: Label
var shop_open_btn: Button
var shop_selected_case: int = 0

var buy_panel: PanelContainer
var buy_money_lbl: Label
var buy_wheel_ctrl: Control
var buy_cat: String = "rifles" 
var joy_bg: ColorRect
var joy_knob: ColorRect
var map_root: Node3D
var world_root: Node3D

var sfx_player: AudioStreamPlayer
var sfx_pb: AudioStreamGeneratorPlayback
var sfx_pool: Array = []
var sfx_pool_idx: int = 0
var sfx_wav_cache: Dictionary = {}
var cached_tracer_mesh: CylinderMesh
var cached_tracer_mat: StandardMaterial3D
var cached_hole_mesh: BoxMesh
var cached_hole_mat: StandardMaterial3D
var cached_flesh_mesh: SphereMesh
var cached_flesh_mat: StandardMaterial3D
var cached_spark_mesh: SphereMesh
var cached_spark_mat: StandardMaterial3D
var beep_player: AudioStreamPlayer
var beep_pb: AudioStreamGeneratorPlayback
var music_player: AudioStreamPlayer
var music_pb: AudioStreamGeneratorPlayback
var music_phase: float = 0.0
var menu_agent_root: Node3D

func _ready() -> void:
	load_settings()
	build_audio()
	build_bullet_cache()
	build_environment()
	rebuild_map(current_map)
	build_ui()
	load_hud_layout()
	rebuild_crosshair()
	show_menu()

func build_audio() -> void:
	sfx_player = AudioStreamPlayer.new()
	var g1 := AudioStreamGenerator.new()
	g1.mix_rate = 22050.0
	g1.buffer_length = 0.25
	sfx_player.stream = g1
	add_child(sfx_player)
	sfx_player.play()
	sfx_pb = sfx_player.get_stream_playback() as AudioStreamGeneratorPlayback

	beep_player = AudioStreamPlayer.new()
	var g2 := AudioStreamGenerator.new()
	g2.mix_rate = 22050.0
	g2.buffer_length = 0.25
	beep_player.stream = g2
	add_child(beep_player)
	beep_player.play()
	beep_pb = beep_player.get_stream_playback() as AudioStreamGeneratorPlayback

	music_player = AudioStreamPlayer.new()
	var g3 := AudioStreamGenerator.new()
	g3.mix_rate = 22050.0
	g3.buffer_length = 0.35
	music_player.stream = g3
	add_child(music_player)
	music_player.play()
	music_pb = music_player.get_stream_playback() as AudioStreamGeneratorPlayback

	for _i in 8:
		var sp := AudioStreamPlayer.new()
		add_child(sp)
		sfx_pool.append(sp)

	sfx_wav_cache["gun_awp"] = bake_gunshot_wav(0.28, 0.50, 130.0, 0.95, false)
	sfx_wav_cache["gun_ssg08"] = bake_gunshot_wav(0.22, 0.42, 150.0, 0.85, false)
	sfx_wav_cache["gun_shotgun"] = bake_gunshot_wav(0.20, 0.44, 125.0, 0.90, false)
	sfx_wav_cache["gun_ak"] = bake_gunshot_wav(0.13, 0.34, 175.0, 0.80, false)
	sfx_wav_cache["gun_m4s"] = bake_gunshot_wav(0.08, 0.20, 240.0, 0.35, true)
	sfx_wav_cache["gun_usps"] = bake_gunshot_wav(0.07, 0.18, 260.0, 0.30, true)
	sfx_wav_cache["gun_deagle"] = bake_gunshot_wav(0.18, 0.42, 165.0, 0.88, false)
	sfx_wav_cache["gun_pistol"] = bake_gunshot_wav(0.10, 0.26, 210.0, 0.65, false)
	sfx_wav_cache["knife_swing"] = bake_noise_wav(0.06, 0.10, 520.0)
	sfx_wav_cache["step_walk"] = bake_noise_wav(0.055, 0.075, 115.0)
	sfx_wav_cache["step_crouch"] = bake_noise_wav(0.055, 0.032, 115.0)
	sfx_wav_cache["c4_normal"] = bake_c4_tick_wav(false)
	sfx_wav_cache["c4_urgent"] = bake_c4_tick_wav(true)
	# Procedural mechanical sounds (override weak file ones if needed)
	sfx_wav_cache["bolt_rack"] = bake_bolt_rack()
	sfx_wav_cache["weapon_draw"] = bake_weapon_draw()
	sfx_wav_cache["knife_draw"] = bake_knife_draw()
	sfx_wav_cache["reload"] = bake_reload_sound("rifle")
	sfx_wav_cache["reload_pistol"] = bake_reload_sound("pistol")
	sfx_wav_cache["reload_sniper"] = bake_reload_sound("sniper")
	sfx_wav_cache["inspect_gun"] = bake_inspect_sound("gun")
	sfx_wav_cache["inspect_knife"] = bake_inspect_sound("knife")
	sfx_wav_cache["inspect_pistol"] = bake_inspect_sound("pistol")
	for skey in ["gun_awp", "gun_ssg08", "gun_autosniper", "gun_shotgun", "gun_ak", "gun_m4", "gun_m4s", "gun_negev", "gun_smg", "gun_mp5sd", "gun_usps", "gun_deagle", "gun_pistol", "knife_swing", "step_walk", "step_run", "step_crouch", "c4_normal", "c4_urgent", "weapon_draw", "knife_draw", "bolt_rack", "reload", "reload_pistol", "reload_sniper", "inspect_gun", "inspect_knife", "inspect_pistol"]:
		for ext in [".wav", ".ogg"]:
			var spath: String = "res://sounds/" + skey + ext
			if ResourceLoader.exists(spath):
				var st: AudioStream = ResourceLoader.load(spath)
				if st != null:
					sfx_wav_cache[skey] = st
					break
	# Prefer baked mechanical for draw/reload if file is weak - keep baked

func make_wav_from_samples(samples: PackedFloat32Array) -> AudioStreamWAV:
	var bytes := PackedByteArray()
	bytes.resize(samples.size() * 2)
	for i in samples.size():
		var v: int = clampi(int(round(samples[i] * 32767.0)), -32768, 32767)
		bytes.encode_s16(i * 2, v)
	var wav := AudioStreamWAV.new()
	wav.format = AudioStreamWAV.FORMAT_16_BITS
	wav.mix_rate = 22050
	wav.stereo = false
	wav.data = bytes
	return wav

func bake_gunshot_wav(dur: float, vol: float, punch_hz: float, crack_mix: float, suppressed: bool) -> AudioStreamWAV:
	var rate := 22050.0
	var count := int(dur * rate)
	var samples := PackedFloat32Array()
	samples.resize(count)
	var ph_low := 0.0
	var ph_mid := 0.0
	var lp := 0.0
	for i in count:
		var t := float(i) / float(count)
		var trans := exp(-t * (28.0 if suppressed else 16.0))
		var tail := exp(-t * (14.0 if suppressed else 6.5))
		ph_low += lerpf(punch_hz, 38.0, minf(1.0, t * 3.5)) / rate
		ph_mid += lerpf(punch_hz * 2.4, 90.0, t) / rate
		var white := randf_range(-1.0, 1.0)
		lp = lerpf(lp, white, 0.22 if suppressed else 0.58)
		var snap := sin(ph_mid * 1.7 * TAU) * exp(-t * 42.0) * 0.45
		var body := (sin(ph_low * TAU) * 0.62 + sin(ph_mid * TAU) * 0.38 + snap) * trans
		var crack := lp * crack_mix * tail
		samples[i] = clampf((body + crack) * vol, -0.92, 0.92)
	return make_wav_from_samples(samples)

func bake_noise_wav(dur: float, vol: float, tone_freq: float) -> AudioStreamWAV:
	var rate := 22050.0
	var count := int(dur * rate)
	var samples := PackedFloat32Array()
	samples.resize(count)
	var ph := 0.0
	for i in count:
		var t := float(i) / float(count)
		var env := pow(1.0 - t, 1.8) * vol
		ph += lerpf(tone_freq, 40.0, t) / rate
		samples[i] = clampf((randf_range(-1.0, 1.0) * 0.65 + sin(ph * TAU) * 0.35) * env, -0.92, 0.92)
	return make_wav_from_samples(samples)

func bake_c4_tick_wav(urgent: bool) -> AudioStreamWAV:
	var rate := 22050.0
	var count := int(0.11 * rate)
	var samples := PackedFloat32Array()
	samples.resize(count)
	var ph1 := 0.0
	var ph2 := 0.0
	var f1: float = 2850.0 if urgent else 2420.0
	var f2: float = 3420.0 if urgent else 2900.0
	for i in count:
		var t := float(i) / float(count)
		var p1 := exp(-t * 18.0) if t < 0.45 else 0.0
		var p2 := exp(-(t - 0.45) * 16.0) if t >= 0.45 else 0.0
		ph1 += f1 / rate
		ph2 += f2 / rate
		samples[i] = clampf((sin(ph1 * TAU) * p1 + sin(ph2 * TAU) * 0.75 * p2) * 0.24, -0.92, 0.92)
	return make_wav_from_samples(samples)

func play_cached_sfx(key: String, vol_scale: float = 1.0) -> void:
	if sfx_pool.is_empty() or sfx_vol <= 0.005 or not sfx_wav_cache.has(key):
		return
	var gain: float = clampf(sfx_vol * vol_scale, 0.0, 1.5)
	if gain <= 0.01:
		return
	var sp: AudioStreamPlayer = sfx_pool[sfx_pool_idx]
	sfx_pool_idx = (sfx_pool_idx + 1) % sfx_pool.size()
	sp.stream = sfx_wav_cache[key]
	sp.volume_db = linear_to_db(gain)
	sp.pitch_scale = randf_range(0.965, 1.035)
	sp.play()

func build_bullet_cache() -> void:
	cached_tracer_mesh = CylinderMesh.new()
	cached_tracer_mesh.top_radius = 0.012
	cached_tracer_mesh.bottom_radius = 0.016
	cached_tracer_mesh.height = 1.0
	cached_tracer_mesh.radial_segments = 6
	cached_tracer_mesh.rings = 1
	cached_tracer_mat = StandardMaterial3D.new()
	cached_tracer_mat.albedo_color = Color(1.0, 0.84, 0.35, 0.85)
	cached_tracer_mat.emission_enabled = true
	cached_tracer_mat.emission = Color(1.0, 0.72, 0.18)
	cached_tracer_mat.emission_energy_multiplier = 2.4
	cached_tracer_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	cached_tracer_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED

	cached_hole_mesh = BoxMesh.new()
	cached_hole_mesh.size = Vector3(0.095, 0.095, 0.018)
	cached_hole_mat = StandardMaterial3D.new()
	cached_hole_mat.albedo_color = Color(0.05, 0.05, 0.06)
	cached_hole_mat.roughness = 0.95

	cached_flesh_mesh = SphereMesh.new()
	cached_flesh_mesh.radius = 0.055
	cached_flesh_mesh.height = 0.11
	cached_flesh_mesh.radial_segments = 6
	cached_flesh_mesh.rings = 3
	cached_flesh_mat = StandardMaterial3D.new()
	cached_flesh_mat.albedo_color = Color(0.92, 0.12, 0.12, 0.9)
	cached_flesh_mat.emission_enabled = true
	cached_flesh_mat.emission = Color(0.85, 0.10, 0.10)
	cached_flesh_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA

	cached_spark_mesh = SphereMesh.new()
	cached_spark_mesh.radius = 0.045
	cached_spark_mesh.height = 0.09
	cached_spark_mesh.radial_segments = 6
	cached_spark_mesh.rings = 3
	cached_spark_mat = StandardMaterial3D.new()
	cached_spark_mat.albedo_color = Color(1.0, 0.85, 0.35, 0.9)
	cached_spark_mat.emission_enabled = true
	cached_spark_mat.emission = Color(1.0, 0.72, 0.22)
	cached_spark_mat.emission_energy_multiplier = 2.0
	cached_spark_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA

func play_tone(freq: float, dur: float, vol: float = 0.22, slide_to: float = 0.0, use_beep: bool = false) -> void:
	var pb := beep_pb if use_beep else sfx_pb
	if pb == null or sfx_vol <= 0.005:
		return
	vol *= sfx_vol
	var rate := 22050.0
	var count := int(minf(float(pb.get_frames_available()), dur * rate))
	if count <= 0:
		return
	var frames := PackedVector2Array()
	frames.resize(count)
	var ph := 0.0
	for i in count:
		var t := float(i) / float(count)
		var f := lerpf(freq, slide_to, t) if slide_to > 0.0 else freq
		ph += f / rate
		var env := (1.0 - t) * vol
		var s := sin(ph * TAU) * env
		frames[i] = Vector2(s, s)
	pb.push_buffer(frames)

func play_noise_burst(dur: float, vol: float = 0.3, tone_freq: float = 140.0) -> void:
	if sfx_pb == null or sfx_vol <= 0.005:
		return
	vol *= sfx_vol
	var rate := 22050.0
	var count := int(minf(float(sfx_pb.get_frames_available()), dur * rate))
	if count <= 0:
		return
	var frames := PackedVector2Array()
	frames.resize(count)
	var ph := 0.0
	for i in count:
		var t := float(i) / float(count)
		var env := pow(1.0 - t, 1.8) * vol
		ph += lerpf(tone_freq, 40.0, t) / rate
		var s := (randf_range(-1.0, 1.0) * 0.65 + sin(ph * TAU) * 0.35) * env
		frames[i] = Vector2(s, s)
	sfx_pb.push_buffer(frames)

func play_footstep(crouching: bool, running: bool = false) -> void:
	play_cached_sfx("step_crouch" if crouching else ("step_run" if running else "step_walk"), 1.0)

func play_c4_tick(urgent: bool) -> void:
	play_cached_sfx("c4_urgent" if urgent else "c4_normal", 1.0)
	return
	if beep_pb == null:
		return
	var rate := 22050.0
	var count := int(minf(float(beep_pb.get_frames_available()), 0.11 * rate))
	if count <= 0:
		return
	var frames := PackedVector2Array()
	frames.resize(count)
	var ph1 := 0.0
	var ph2 := 0.0
	var f1: float = 2850.0 if urgent else 2420.0
	var f2: float = 3420.0 if urgent else 2900.0
	for i in count:
		var t := float(i) / float(count)
		var p1 := exp(-t * 18.0) if t < 0.45 else 0.0
		var p2 := exp(-(t - 0.45) * 16.0) if t >= 0.45 else 0.0
		ph1 += f1 / rate
		ph2 += f2 / rate
		var s := (sin(ph1 * TAU) * p1 + sin(ph2 * TAU) * 0.75 * p2) * 0.24
		frames[i] = Vector2(s, s)
	beep_pb.push_buffer(frames)


func bake_mech_click(dur: float = 0.08, pitch: float = 800.0, metal: float = 0.7) -> AudioStreamWAV:
	var rate := 22050.0
	var count := int(dur * rate)
	var samples := PackedFloat32Array()
	samples.resize(count)
	var ph := 0.0
	var lp := 0.0
	for i in count:
		var t := float(i) / rate
		var env := exp(-t * 48.0)
		ph += pitch * (1.0 - t * 2.0) / rate
		var tone := sin(ph * TAU) * metal
		var noise := randf_range(-1.0, 1.0)
		lp = lerpf(lp, noise, 0.35)
		samples[i] = clampf((tone * 0.55 + lp * 0.45) * env * 0.7, -1.0, 1.0)
	return make_wav_from_samples(samples)

func bake_bolt_rack() -> AudioStreamWAV:
	# Two-stage: pull back + release forward (metallic)
	var rate := 22050.0
	var count := int(0.28 * rate)
	var samples := PackedFloat32Array()
	samples.resize(count)
	var ph := 0.0
	var lp := 0.0
	for i in count:
		var t := float(i) / rate
		var stage1 := exp(-t * 22.0) if t < 0.12 else 0.0
		var stage2 := exp(-(t - 0.14) * 28.0) if t >= 0.14 else 0.0
		ph += lerpf(420.0, 180.0, minf(1.0, t * 4.0)) / rate
		var scrape := randf_range(-1.0, 1.0)
		lp = lerpf(lp, scrape, 0.25)
		var clack := sin(ph * TAU * 2.2) * stage2 * 0.6
		var body := lp * (stage1 * 0.5 + stage2 * 0.35) + clack
		samples[i] = clampf(body * 0.85, -1.0, 1.0)
	return make_wav_from_samples(samples)

func bake_weapon_draw() -> AudioStreamWAV:
	var rate := 22050.0
	var count := int(0.22 * rate)
	var samples := PackedFloat32Array()
	samples.resize(count)
	var ph := 0.0
	var lp := 0.0
	for i in count:
		var t := float(i) / rate
		var env := exp(-t * 12.0) * (1.0 if t < 0.15 else exp(-(t - 0.15) * 20.0))
		ph += lerpf(200.0, 90.0, t) / rate
		lp = lerpf(lp, randf_range(-1.0, 1.0), 0.2)
		var rustle := lp * 0.4
		var thud := sin(ph * TAU) * 0.35 * exp(-t * 18.0)
		var click := sin(t * 1400.0 * TAU) * exp(-maxf(0.0, t - 0.08) * 40.0) * 0.25
		samples[i] = clampf((rustle + thud + click) * env * 0.75, -1.0, 1.0)
	return make_wav_from_samples(samples)

func bake_knife_draw() -> AudioStreamWAV:
	var rate := 22050.0
	var count := int(0.26 * rate)
	var samples := PackedFloat32Array()
	samples.resize(count)
	var ph := 0.0
	for i in count:
		var t := float(i) / rate
		var env := exp(-t * 9.0)
		ph += lerpf(900.0, 400.0, t) / rate
		var blade := sin(ph * TAU) * 0.3 + sin(ph * 2.3 * TAU) * 0.15
		var whoosh := randf_range(-1.0, 1.0) * exp(-t * 16.0) * 0.25
		var snap := sin(t * 2200.0 * TAU) * exp(-maxf(0.0, t - 0.05) * 35.0) * 0.2
		samples[i] = clampf((blade + whoosh + snap) * env * 0.7, -1.0, 1.0)
	return make_wav_from_samples(samples)

func bake_reload_sound(kind: String = "rifle") -> AudioStreamWAV:
	var rate := 22050.0
	var dur: float = 0.55 if kind == "rifle" else (0.40 if kind == "pistol" else 0.70)
	var count := int(dur * rate)
	var samples := PackedFloat32Array()
	samples.resize(count)
	var ph := 0.0
	var lp := 0.0
	for i in count:
		var t := float(i) / rate
		var tn := t / dur
		lp = lerpf(lp, randf_range(-1.0, 1.0), 0.22)
		# mag out
		var mag_out := exp(-t * 20.0) * 0.4 if tn < 0.25 else 0.0
		# mag in
		var mag_in := exp(-(t - dur * 0.45) * 25.0) * 0.5 if tn >= 0.4 and tn < 0.7 else 0.0
		# bolt/slide release — louder metallic rack
		var bolt := 0.0
		if tn >= 0.68:
			var bt: float = (tn - 0.68) / 0.32
			ph += lerpf(900.0, 220.0, bt) / rate
			bolt = sin(ph * TAU) * exp(-bt * 10.0) * 0.70
			bolt += lp * exp(-bt * 8.0) * 0.35
			bolt += sin(t * 1800.0 * TAU) * exp(-bt * 25.0) * 0.25
		var body := lp * (mag_out * 1.1 + mag_in * 0.75) + sin(t * 180.0 * TAU) * mag_in * 0.35 + bolt
		samples[i] = clampf(body * 0.95, -1.0, 1.0)
	return make_wav_from_samples(samples)

func bake_inspect_sound(kind: String = "gun") -> AudioStreamWAV:
	var rate := 22050.0
	var count := int(0.18 * rate)
	var samples := PackedFloat32Array()
	samples.resize(count)
	var ph := 0.0
	var lp := 0.0
	for i in count:
		var t := float(i) / rate
		var env := exp(-t * 14.0)
		ph += lerpf(500.0 if kind == "knife" else 280.0, 120.0, t) / rate
		lp = lerpf(lp, randf_range(-1.0, 1.0), 0.18)
		var body := sin(ph * TAU) * 0.35 + lp * 0.25
		if kind == "knife":
			body += sin(ph * 3.0 * TAU) * 0.15 * env
		samples[i] = clampf(body * env * 0.65, -1.0, 1.0)
	return make_wav_from_samples(samples)

const MUSIC_CHORDS := [
	[110.0, 130.81, 164.81, 220.0],
	[87.31, 110.0, 130.81, 174.61],
	[130.81, 164.81, 196.0, 261.63],
	[98.0, 123.47, 146.83, 196.0]
]
const MUSIC_ARP := [0, 2, 1, 2, 3, 2, 1, 2]

func update_menu_music(delta: float) -> void:
	if music_pb == null or phase != "MENU" or menu_music_vol <= 0.01:
		return
	var avail: int = music_pb.get_frames_available()
	if avail <= 256:
		return
	var rate := 22050.0
	var n: int = mini(avail, 1800)
	var frames := PackedVector2Array()
	frames.resize(n)
	# Warm synth-wave groove, 104 BPM, Am - F - C - G
	var beat_sec: float = 60.0 / 104.0
	var bar_sec: float = beat_sec * 4.0
	for i in n:
		music_phase += 1.0 / rate
		var t: float = music_phase
		var bar: int = int(fmod(t / bar_sec, 4.0))
		var in_bar: float = fmod(t, bar_sec)
		var beat_pos: float = in_bar / beat_sec
		var beat_i: int = int(beat_pos)
		var bf: float = (beat_pos - float(beat_i)) * beat_sec
		var chord: Array = MUSIC_CHORDS[bar]
		var root: float = float(chord[0])
		# soft kick on 1 and 3
		var kick: float = 0.0
		if beat_i == 0 or beat_i == 2:
			kick = sin(TAU * (50.0 * bf + 3.0 * (1.0 - exp(-bf * 30.0)))) * exp(-bf * 7.0) * 0.55
		# airy clap on 2 and 4
		var clap: float = 0.0
		if beat_i == 1 or beat_i == 3:
			clap = (randf() * 2.0 - 1.0) * exp(-bf * 24.0) * 0.10
		# hats on every 8th, open hat on the off-beat
		var e_pos: float = beat_pos * 2.0
		var ef: float = (e_pos - floorf(e_pos)) * beat_sec * 0.5
		var off_beat: bool = (int(e_pos) % 2) == 1
		var hat: float = (randf() * 2.0 - 1.0) * exp(-ef * (35.0 if off_beat else 90.0)) * (0.045 if off_beat else 0.028)
		# plucked arpeggio
		var arp_idx: int = int(MUSIC_ARP[int(e_pos) % 8])
		var af: float = float(chord[arp_idx]) * 2.0
		var arp_env: float = exp(-ef * 7.0) * clampf(ef * 300.0, 0.0, 1.0)
		var arp: float = (sin(TAU * af * t) + 0.35 * sin(TAU * af * 2.0 * t) + 0.12 * sin(TAU * af * 3.0 * t)) * arp_env * 0.060
		# round bass on beat 1 and the "and" of 3
		var bass: float = 0.0
		var bass_t: float = -1.0
		if beat_i == 0 or beat_i == 1:
			bass_t = in_bar
		elif beat_i == 2 and bf >= 0.0:
			bass_t = in_bar - 2.0 * beat_sec
		else:
			bass_t = in_bar - 2.5 * beat_sec
		if bass_t >= 0.0:
			bass = (sin(TAU * root * 0.5 * t) + 0.25 * sin(TAU * root * t)) * exp(-bass_t * 2.2) * 0.34 * clampf(bass_t * 200.0, 0.0, 1.0)
		# evolving pad that swells inside each bar
		var swell: float = pow(sin(PI * clampf(in_bar / bar_sec, 0.0, 1.0)), 0.6)
		var pad: float = 0.0
		for k in 4:
			var pf: float = float(chord[k])
			pad += sin(TAU * pf * t * 1.002 + sin(t * 0.7 + float(k)) * 0.8) * 0.020
			pad += sin(TAU * pf * t * 0.998) * 0.016
		pad *= swell
		# bell melody on bars 2 and 4
		var bell: float = 0.0
		if (bar == 1 or bar == 3) and beat_i == 2:
			var bf0: float = float(chord[3]) * 2.0
			bell = (sin(TAU * bf0 * t) + 0.4 * sin(TAU * bf0 * 2.76 * t)) * exp(-bf * 3.0) * 0.045
		var mix: float = kick + clap + hat + arp + bass + pad + bell
		var s: float = clampf(mix * menu_music_vol * 0.85, -0.8, 0.8)
		var pan: float = 0.08 if (int(e_pos) % 2) == 0 else -0.08
		frames[i] = Vector2(s * (1.0 - pan), s * (1.0 + pan))
	music_pb.push_buffer(frames)


var bot_sfx_cd: float = 0.0

func play_gunshot_synth(dur: float, vol: float, punch_hz: float, crack_mix: float, suppressed: bool = false) -> void:
	if sfx_pb == null or vol <= 0.02:
		return
	var rate := 22050.0
	var count := int(minf(float(sfx_pb.get_frames_available()), dur * rate))
	if count <= 0:
		return
	var frames := PackedVector2Array()
	frames.resize(count)
	var ph_low := 0.0
	var ph_mid := 0.0
	var ph_hi := 0.0
	var lp := 0.0
	for i in count:
		var t := float(i) / float(count)
		var trans := exp(-t * (32.0 if suppressed else 14.0))
		var tail := exp(-t * (18.0 if suppressed else 5.5))
		ph_low += lerpf(punch_hz, 32.0, minf(1.0, t * 4.0)) / rate
		ph_mid += lerpf(punch_hz * 2.6, 85.0, t) / rate
		ph_hi += lerpf(punch_hz * 5.5, 400.0, minf(1.0, t * 2.0)) / rate
		var white := randf_range(-1.0, 1.0)
		lp = lerpf(lp, white, 0.18 if suppressed else 0.62)
		var snap := sin(ph_mid * 1.9 * TAU) * exp(-t * 48.0) * 0.50
		var crack_hi := sin(ph_hi * TAU) * exp(-t * 55.0) * 0.22
		var body := (sin(ph_low * TAU) * 0.58 + sin(ph_mid * TAU) * 0.35 + snap + crack_hi) * trans
		var crack := lp * crack_mix * tail
		# Slight stereo width via phase
		var s := clampf((body + crack) * vol, -0.95, 0.95)
		frames[i] = Vector2(s * 0.98, s * 1.02)
	sfx_pb.push_buffer(frames)

func sfx_shoot(wid: String, vol_scale: float = 1.0) -> void:
	if wid == "awp":
		play_cached_sfx("gun_awp", vol_scale)
	elif wid == "ssg08":
		play_cached_sfx("gun_ssg08", vol_scale)
	elif wid in ["scar20", "g3sg1"]:
		play_cached_sfx("gun_autosniper", vol_scale)
	elif wid in ["nova", "sawedoff", "mag7", "xm1014"]:
		play_cached_sfx("gun_shotgun", vol_scale)
	elif wid in ["ak47", "galil"]:
		play_cached_sfx("gun_ak", vol_scale)
	elif wid in ["m4a4", "famas", "aug", "sg553"]:
		play_cached_sfx("gun_m4", vol_scale)
	elif wid == "m4a1s":
		play_cached_sfx("gun_m4s", vol_scale)
	elif wid == "negev":
		play_cached_sfx("gun_negev", vol_scale)
	elif wid in ["mp9", "mac10", "mp7", "p90"]:
		play_cached_sfx("gun_smg", vol_scale)
	elif wid == "mp5sd":
		play_cached_sfx("gun_mp5sd", vol_scale)
	elif wid == "usps":
		play_cached_sfx("gun_usps", vol_scale)
	elif wid == "deagle":
		play_cached_sfx("gun_deagle", vol_scale)
	elif wid in ["knife", "butterfly", "bayonet", "karambit", "talon", "ursus", "skeleton", "huntsman"]:
		play_cached_sfx("knife_swing", vol_scale)
	else:
		play_cached_sfx("gun_pistol", vol_scale)

func to_3d(v2: Vector2, y: float = 0.0) -> Vector3:
	return Vector3((v2.x - 1200.0) * MAP_SCALE, y, (v2.y - 1000.0) * MAP_SCALE)

func to_2d(v3: Vector3) -> Vector2:
	return Vector2(v3.x / MAP_SCALE + 1200.0, v3.z / MAP_SCALE + 1000.0)

func build_environment() -> void:
	var env := Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color(0.52, 0.64, 0.76)
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.76, 0.72, 0.66)
	env.ambient_light_energy = 0.68
	env.fog_enabled = true
	env.fog_light_color = Color(0.68, 0.65, 0.60)
	env.fog_density = 0.0065

	world_env = WorldEnvironment.new()
	world_env.environment = env
	add_child(world_env)
	apply_graphics_settings()

	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-46, 38, 0)
	sun.light_energy = 0.88
	sun.light_color = Color(0.96, 0.92, 0.86)
	sun.shadow_enabled = false
	add_child(sun)

	menu_cam = Camera3D.new()
	menu_cam.position = Vector3(0, 22, 34)
	add_child(menu_cam)
	menu_cam.look_at(Vector3(0, 2, 0), Vector3.UP)
	menu_cam.current = true

	spectate_cam = Camera3D.new()
	add_child(spectate_cam)

	map_root = Node3D.new()
	add_child(map_root)

	world_root = Node3D.new()
	add_child(world_root)

func make_noise_tex(col_a: Color, col_b: Color, freq: float = 0.09, sz: int = 64, streak_x: float = 1.0, pattern: String = "noise") -> ImageTexture:
	if graphics_quality == "low":
		sz = mini(sz, 48)
	elif graphics_quality == "medium":
		sz = mini(sz, 64)
	var key := "%d_%d_%.2f_%d_%.1f_%s" % [col_a.to_rgba32(), col_b.to_rgba32(), freq, sz, streak_x, pattern]
	if tex_cache.has(key):
		return tex_cache[key]
	var noise := FastNoiseLite.new()
	noise.seed = 4217
	noise.frequency = freq * (64.0 / float(maxi(16, sz)))
	noise.fractal_octaves = 1 if graphics_quality == "low" else 2
	var img := Image.create(sz, sz, false, Image.FORMAT_RGBA8)
	var mortar_c: Color = col_a.darkened(0.32)
	for y in sz:
		for x in sz:
			var n: float = clampf((noise.get_noise_2d(float(x) * streak_x, float(y)) + 1.0) * 0.5, 0.0, 1.0)
			var c: Color = col_a.lerp(col_b, n)
			if pattern == "brick":
				var row: int = y / 16
				var ox: int = (x + (16 if (row % 2) == 1 else 0)) % 32
				var oy: int = y % 16
				if oy <= 1 or ox <= 1:
					c = mortar_c
				else:
					var b_hash: float = float(((row * 7 + (x + (16 if (row % 2) == 1 else 0)) / 32 * 13) % 5)) * 0.045 - 0.09
					c = c.lightened(b_hash) if b_hash >= 0.0 else c.darkened(-b_hash)
			elif pattern == "tile":
				var tx: int = x % 32
				var ty: int = y % 32
				if tx <= 1 or ty <= 1:
					c = mortar_c
				else:
					var t_hash: float = float((((x / 32) * 11 + (y / 32) * 17) % 4)) * 0.03 - 0.045
					c = c.lightened(t_hash) if t_hash >= 0.0 else c.darkened(-t_hash)
			elif pattern == "wood":
				var py: int = y % 16
				if py == 0:
					c = mortar_c
				else:
					var grain: float = sin(float(x) * 0.35 + n * 4.0) * 0.06
					c = c.lightened(grain) if grain >= 0.0 else c.darkened(-grain)
			elif pattern == "metal":
				var rib: int = x % 8
				if rib == 0:
					c = col_a.darkened(0.24)
				elif rib == 1:
					c = col_b.lightened(0.10)
			elif pattern == "concrete":
				if (x % 32 == 0) or (y % 32 == 0):
					c = mortar_c
				else:
					var pit: int = ((x * 73856093) ^ (y * 19349663)) & 255
					if pit < 6:
						c = c.darkened(0.14)
			elif pattern == "sand":
				var grain_h: int = ((x * 73856093) ^ (y * 19349663)) & 255
				var ripple: float = sin(float(y) * 0.30 + n * 6.0) * 0.035
				c = c.lightened(ripple) if ripple >= 0.0 else c.darkened(-ripple)
				if grain_h < 20:
					c = c.darkened(0.06)
				elif grain_h > 240:
					c = c.lightened(0.07)
			elif pattern == "sandstone":
				var band: float = sin(float(y) * 0.55 + n * 3.2) * 0.055
				c = c.lightened(band) if band >= 0.0 else c.darkened(-band)
				var bx: int = (x + (32 if ((y / 24) % 2) == 1 else 0)) % 64
				if (y % 24) <= 1 or bx <= 1:
					c = mortar_c.lerp(c, 0.35)
				elif ((x * 31 + y * 17) & 127) < 4:
					c = c.darkened(0.10)
			elif pattern == "plaster":
				var blot: float = (n - 0.5) * 0.16
				c = c.lightened(blot) if blot >= 0.0 else c.darkened(-blot)
				var crk: int = ((x * 2654435761) ^ (y * 40503)) & 1023
				if crk < 5:
					c = c.darkened(0.18)
				if (y % 32) <= 0:
					c = c.darkened(0.05)
			elif pattern == "flagstone":
				var frow: int = y / 21
				var fx: int = (x + (frow % 3) * 9) % 27
				if (y % 21) <= 1 or fx <= 1:
					c = mortar_c
				else:
					var fh: float = float(((frow * 13 + (x + (frow % 3) * 9) / 27 * 7) % 6)) * 0.03 - 0.07
					c = c.lightened(fh) if fh >= 0.0 else c.darkened(-fh)
			elif pattern == "cobble":
				var crow: int = y / 10
				var cx: int = (x + (5 if (crow % 2) == 1 else 0)) % 10
				var cy: int = y % 10
				var dd: float = Vector2(float(cx) - 4.5, float(cy) - 4.5).length()
				if dd > 4.6:
					c = mortar_c
				else:
					var ch: float = float(((crow * 11 + (x + (5 if (crow % 2) == 1 else 0)) / 10 * 5) % 7)) * 0.035 - 0.10
					c = c.lightened(ch - dd * 0.012) if ch - dd * 0.012 >= 0.0 else c.darkened(-(ch - dd * 0.012))
			elif pattern == "weave":
				var stripe: int = (x / 6) % 2
				c = c.lightened(0.10) if stripe == 0 else c.darkened(0.06)
				if ((x + y) & 1) == 0:
					c = c.darkened(0.04)
			img.set_pixel(x, y, c)
	var itex := ImageTexture.create_from_image(img)
	tex_cache[key] = itex
	return itex

func make_tex_mat(col: Color, freq: float = 0.09, rough: float = 0.92, metal: float = 0.0, uv_scale: float = 0.35, streak_x: float = 1.0, pattern: String = "noise") -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_texture = make_noise_tex(col.darkened(0.14), col.lightened(0.10), freq, 64, streak_x, pattern)
	m.uv1_triplanar = true
	m.uv1_scale = Vector3(uv_scale, uv_scale, uv_scale)
	m.roughness = rough
	m.metallic = metal
	return m

var _mat_cache: Dictionary = {}

func make_mat(col: Color, alpha: float = 1.0, rough: float = 0.85, metal: float = 0.0) -> StandardMaterial3D:
	var key: String = "%d_%d_%d_%d_%d_%d" % [int(col.r * 255.0), int(col.g * 255.0), int(col.b * 255.0), int(alpha * 100.0), int(rough * 100.0), int(metal * 100.0)]
	if _mat_cache.has(key):
		return _mat_cache[key]
	var m := StandardMaterial3D.new()
	m.albedo_color = Color(col.r, col.g, col.b, alpha)
	m.roughness = rough
	m.metallic = metal
	if alpha < 1.0:
		m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	_mat_cache[key] = m
	return m

func st_add_box(st: SurfaceTool, center: Vector3, size: Vector3, rot_deg: Vector3 = Vector3.ZERO) -> void:
	var hx: float = size.x * 0.5
	var hy: float = size.y * 0.5
	var hz: float = size.z * 0.5
	var basis := Basis.from_euler(Vector3(deg_to_rad(rot_deg.x), deg_to_rad(rot_deg.y), deg_to_rad(rot_deg.z)))
	var xf := Transform3D(basis, center)
	var faces := [
		[Vector3(-hx, -hy, hz), Vector3(hx, -hy, hz), Vector3(hx, hy, hz), Vector3(-hx, hy, hz), Vector3(0, 0, 1), size.x, size.y],
		[Vector3(hx, -hy, -hz), Vector3(-hx, -hy, -hz), Vector3(-hx, hy, -hz), Vector3(hx, hy, -hz), Vector3(0, 0, -1), size.x, size.y],
		[Vector3(-hx, -hy, -hz), Vector3(-hx, -hy, hz), Vector3(-hx, hy, hz), Vector3(-hx, hy, -hz), Vector3(-1, 0, 0), size.z, size.y],
		[Vector3(hx, -hy, hz), Vector3(hx, -hy, -hz), Vector3(hx, hy, -hz), Vector3(hx, hy, hz), Vector3(1, 0, 0), size.z, size.y],
		[Vector3(-hx, hy, hz), Vector3(hx, hy, hz), Vector3(hx, hy, -hz), Vector3(-hx, hy, -hz), Vector3(0, 1, 0), size.x, size.z],
		[Vector3(-hx, -hy, -hz), Vector3(hx, -hy, -hz), Vector3(hx, -hy, hz), Vector3(-hx, -hy, hz), Vector3(0, -1, 0), size.x, size.z]
	]
	for f in faces:
		var n: Vector3 = (basis * f[4]).normalized()
		var uw: float = maxf(0.25, float(f[5]) * 0.35)
		var uh: float = maxf(0.25, float(f[6]) * 0.35)
		var p0: Vector3 = xf * f[0]
		var p1: Vector3 = xf * f[1]
		var p2: Vector3 = xf * f[2]
		var p3: Vector3 = xf * f[3]
		st.set_normal(n); st.set_uv(Vector2(0, uh)); st.add_vertex(p0)
		st.set_normal(n); st.set_uv(Vector2(uw, 0)); st.add_vertex(p2)
		st.set_normal(n); st.set_uv(Vector2(uw, uh)); st.add_vertex(p1)
		st.set_normal(n); st.set_uv(Vector2(0, uh)); st.add_vertex(p0)
		st.set_normal(n); st.set_uv(Vector2(0, 0)); st.add_vertex(p3)
		st.set_normal(n); st.set_uv(Vector2(uw, 0)); st.add_vertex(p2)

func st_add_cyl(st: SurfaceTool, center: Vector3, r_top: float, r_bot: float, height: float, segs: int = 10, rot_deg: Vector3 = Vector3.ZERO) -> void:
	var hh: float = height * 0.5
	var basis := Basis.from_euler(Vector3(deg_to_rad(rot_deg.x), deg_to_rad(rot_deg.y), deg_to_rad(rot_deg.z)))
	var xf := Transform3D(basis, center)
	var n_top: Vector3 = (basis * Vector3.UP).normalized()
	var n_bot: Vector3 = (basis * Vector3.DOWN).normalized()
	for i in range(segs):
		var a0: float = TAU * float(i) / float(segs)
		var a1: float = TAU * float(i + 1) / float(segs)
		var c0 := cos(a0); var s0 := sin(a0)
		var c1 := cos(a1); var s1 := sin(a1)
		var b0 := xf * Vector3(c0 * r_bot, -hh, s0 * r_bot)
		var b1 := xf * Vector3(c1 * r_bot, -hh, s1 * r_bot)
		var t0 := xf * Vector3(c0 * r_top, hh, s0 * r_top)
		var t1 := xf * Vector3(c1 * r_top, hh, s1 * r_top)
		var sn0 := (basis * Vector3(c0, 0, s0)).normalized()
		var sn1 := (basis * Vector3(c1, 0, s1)).normalized()
		st.set_normal(sn0); st.set_uv(Vector2(float(i)/segs, 1)); st.add_vertex(b0)
		st.set_normal(sn1); st.set_uv(Vector2(float(i+1)/segs, 1)); st.add_vertex(b1)
		st.set_normal(sn1); st.set_uv(Vector2(float(i+1)/segs, 0)); st.add_vertex(t1)
		st.set_normal(sn0); st.set_uv(Vector2(float(i)/segs, 1)); st.add_vertex(b0)
		st.set_normal(sn1); st.set_uv(Vector2(float(i+1)/segs, 0)); st.add_vertex(t1)
		st.set_normal(sn0); st.set_uv(Vector2(float(i)/segs, 0)); st.add_vertex(t0)
		var tc := xf * Vector3(0, hh, 0)
		st.set_normal(n_top); st.set_uv(Vector2(0.5, 0.5)); st.add_vertex(tc)
		st.set_normal(n_top); st.set_uv(Vector2(0, 0)); st.add_vertex(t0)
		st.set_normal(n_top); st.set_uv(Vector2(1, 0)); st.add_vertex(t1)
		var bc := xf * Vector3(0, -hh, 0)
		st.set_normal(n_bot); st.set_uv(Vector2(0.5, 0.5)); st.add_vertex(bc)
		st.set_normal(n_bot); st.set_uv(Vector2(1, 0)); st.add_vertex(b1)
		st.set_normal(n_bot); st.set_uv(Vector2(0, 0)); st.add_vertex(b0)

var _map_sts: Dictionary = {}
var _map_mats: Dictionary = {}
var _map_col_body: StaticBody3D = null
var nav_obstacles: Array = []
var nav_grid: PackedByteArray = PackedByteArray()
const NAV_W := 96
const NAV_H := 80

func _get_map_st(mat_key: String) -> SurfaceTool:
	if not _map_sts.has(mat_key):
		var st := SurfaceTool.new()
		st.begin(Mesh.PRIMITIVE_TRIANGLES)
		_map_sts[mat_key] = st
	return _map_sts[mat_key]

func add_map_col_box(pos: Vector3, sz: Vector3, rot_deg: Vector3 = Vector3.ZERO) -> void:
	if _map_col_body == null:
		return
	var cs := CollisionShape3D.new()
	var bs := BoxShape3D.new()
	bs.size = sz
	cs.shape = bs
	cs.position = pos
	cs.rotation_degrees = rot_deg
	_map_col_body.add_child(cs)
	if absf(rot_deg.x) < 5.0 and absf(rot_deg.z) < 5.0 and sz.x < 90.0 and sz.z < 75.0:
		if (pos.y - sz.y * 0.5) <= 0.85 and (pos.y + sz.y * 0.5) >= 1.25:
			nav_obstacles.append([pos.x, pos.z, sz.x, sz.z])

func add_map_block_batched(pos: Vector3, sz: Vector3, mat_key: String, rot_deg: Vector3 = Vector3.ZERO, has_col: bool = true) -> void:
	st_add_box(_get_map_st(mat_key), pos, sz, rot_deg)
	if has_col:
		add_map_col_box(pos, sz, rot_deg)

func add_map_roof(pos2: Vector2, w_m: float, d_m: float, roof_y: float = 4.4, mat_key: String = "wall", trim_key: String = "trim", add_light: bool = false) -> void:
	var p3: Vector3 = to_3d(pos2, roof_y)
	add_map_block_batched(p3, Vector3(w_m, 0.45, d_m), mat_key, Vector3.ZERO, true)
	add_map_block_batched(p3 + Vector3(0, 0.28, 0), Vector3(w_m + 0.35, 0.18, d_m + 0.35), trim_key, Vector3.ZERO, false)
	if add_light:
		add_map_block_batched(p3 - Vector3(0, 0.24, 0), Vector3(minf(w_m * 0.45, 2.2), 0.08, minf(d_m * 0.45, 2.2)), "light", Vector3.ZERO, false)

func add_map_arch(pos2: Vector2, w_m: float, d_m: float, pass_h: float = 2.75, top_h: float = 4.6, mat_key: String = "wall", trim_key: String = "trim") -> void:
	var h: float = maxf(0.4, top_h - pass_h)
	var cy: float = pass_h + h * 0.5
	var p3: Vector3 = to_3d(pos2, cy)
	add_map_block_batched(p3, Vector3(w_m, h, d_m), mat_key, Vector3.ZERO, true)
	add_map_block_batched(to_3d(pos2, top_h - 0.16), Vector3(w_m + 0.16, 0.32, d_m + 0.16), trim_key, Vector3.ZERO, false)

func add_map_platform(pos2: Vector2, w_m: float, d_m: float, top_y: float, mat_key: String = "plinth", trim_key: String = "trim") -> void:
	var base_y: float = -0.35
	var h: float = maxf(0.3, top_y - base_y)
	var p3: Vector3 = to_3d(pos2, base_y + h * 0.5)
	add_map_block_batched(p3, Vector3(w_m, h, d_m), mat_key, Vector3.ZERO, true)
	add_map_block_batched(to_3d(pos2, top_y - 0.06), Vector3(w_m + 0.12, 0.12, d_m + 0.12), trim_key, Vector3.ZERO, false)

func add_map_ramp(p0_2d: Vector2, p1_2d: Vector2, width_m: float, y0: float, y1: float, mat_key: String = "plinth") -> void:
	var v0: Vector3 = to_3d(p0_2d, y0)
	var v1: Vector3 = to_3d(p1_2d, y1)
	var diff: Vector3 = v1 - v0
	var horiz_len: float = Vector2(diff.x, diff.z).length()
	if horiz_len < 0.2:
		return
	var slope_len: float = sqrt(horiz_len * horiz_len + diff.y * diff.y)
	var yaw: float = rad_to_deg(atan2(-diff.x, -diff.z))
	var pitch: float = rad_to_deg(atan2(diff.y, horiz_len))
	var mid: Vector3 = (v0 + v1) * 0.5 - Vector3(0, 0.18 * cos(deg_to_rad(pitch)), 0)
	add_map_block_batched(mid, Vector3(width_m, 0.36, slope_len + 0.04), mat_key, Vector3(pitch, yaw, 0), true)
	# Solid stepped retaining base under the entire ramp so it never floats from any angle
	var segs: int = 5
	var seg_l: float = horiz_len / float(segs)
	for s in range(segs):
		var t: float = (float(s) + 0.5) / float(segs)
		var top_y: float = lerpf(y0, y1, t) - 0.18
		var base_y: float = -0.30
		var sh: float = top_y - base_y
		if sh > 0.08:
			var sp: Vector3 = Vector3(lerpf(v0.x, v1.x, t), base_y + sh * 0.5, lerpf(v0.z, v1.z, t))
			add_map_block_batched(sp, Vector3(width_m * 0.96, sh, seg_l + 0.10), mat_key, Vector3(0, yaw, 0), false)

func add_map_railing(p0_2d: Vector2, p1_2d: Vector2, base_y: float, h_m: float = 0.95, thick: float = 0.28, mat_key: String = "trim") -> void:
	var v0: Vector3 = to_3d(p0_2d, base_y)
	var v1: Vector3 = to_3d(p1_2d, base_y)
	var diff: Vector3 = v1 - v0
	var len_m: float = Vector2(diff.x, diff.z).length()
	if len_m < 0.2:
		return
	var yaw: float = rad_to_deg(atan2(-diff.x, -diff.z))
	var mid: Vector3 = (v0 + v1) * 0.5 + Vector3(0, h_m * 0.5, 0)
	add_map_block_batched(mid, Vector3(thick, h_m, len_m), mat_key, Vector3(0, yaw, 0), true)

func add_map_crate(pos2: Vector2, base_y: float, sz: Vector3, yaw_deg: float = 0.0) -> void:
	var p3: Vector3 = to_3d(pos2, base_y + sz.y * 0.5)
	add_map_block_batched(p3, sz, "box", Vector3(0, yaw_deg, 0), true)
	add_map_block_batched(p3 + Vector3(0, sz.y * 0.35, 0), Vector3(sz.x + 0.05, 0.10, sz.z + 0.05), "strap", Vector3(0, yaw_deg, 0), false)

func add_map_barrel(pos2: Vector2, base_y: float, rad: float = 0.42, h_m: float = 1.15) -> void:
	var p3: Vector3 = to_3d(pos2, base_y + h_m * 0.5)
	st_add_cyl(_get_map_st("barrel"), p3, rad, rad, h_m, 10)
	st_add_cyl(_get_map_st("strap"), p3 + Vector3(0, h_m * 0.26, 0), rad + 0.02, rad + 0.02, 0.08, 10)
	st_add_cyl(_get_map_st("strap"), p3 - Vector3(0, h_m * 0.26, 0), rad + 0.02, rad + 0.02, 0.08, 10)
	add_map_col_box(p3, Vector3(rad * 1.9, h_m, rad * 1.9))

func add_map_stairs(p0_2d: Vector2, p1_2d: Vector2, width_m: float, y0: float, y1: float, steps: int = 8, mat_key: String = "plinth") -> void:
	var v0: Vector3 = to_3d(p0_2d, y0)
	var v1: Vector3 = to_3d(p1_2d, y1)
	var diff: Vector3 = v1 - v0
	var horiz_len: float = Vector2(diff.x, diff.z).length()
	if horiz_len < 0.2:
		return
	var yaw: float = rad_to_deg(atan2(-diff.x, -diff.z))
	var pitch: float = rad_to_deg(atan2(diff.y, horiz_len))
	var slope_len: float = sqrt(horiz_len * horiz_len + diff.y * diff.y)
	# Smooth invisible collision ramp so walking/running up stairs never snags
	var mid: Vector3 = (v0 + v1) * 0.5 - Vector3(0, 0.14, 0)
	add_map_col_box(mid, Vector3(width_m, 0.28, slope_len + 0.25), Vector3(pitch, yaw, 0))
	# Visual crisp 3D steps
	var step_d: float = horiz_len / float(steps)
	for i in range(steps):
		var t: float = (float(i) + 0.5) / float(steps)
		var step_top: float = lerpf(y0, y1, float(i + 1) / float(steps))
		var h: float = maxf(0.25, step_top + 0.25)
		var pos: Vector3 = Vector3(lerpf(v0.x, v1.x, t), step_top - h * 0.5, lerpf(v0.z, v1.z, t))
		st_add_box(_get_map_st(mat_key), pos, Vector3(width_m, h, step_d + 0.06), Vector3(0, yaw, 0))

func add_map_building(pos2: Vector2, w_m: float, d_m: float, base_y: float, wall_h: float, mat_key: String = "wall", trim_key: String = "trim", open_n: bool = false, open_s: bool = false, open_w: bool = false, open_e: bool = false, add_light: bool = true) -> void:
	var c: Vector3 = to_3d(pos2, base_y)
	var wt: float = 0.55
	var top_y: float = base_y + wall_h
	# Roof
	add_map_block_batched(Vector3(c.x, top_y + 0.22, c.z), Vector3(w_m + 0.2, 0.44, d_m + 0.2), mat_key, Vector3.ZERO, true)
	add_map_block_batched(Vector3(c.x, top_y + 0.48, c.z), Vector3(w_m + 0.45, 0.16, d_m + 0.45), trim_key, Vector3.ZERO, false)
	if add_light:
		add_map_block_batched(Vector3(c.x, top_y - 0.04, c.z), Vector3(minf(w_m * 0.4, 2.2), 0.08, minf(d_m * 0.4, 2.2)), "light", Vector3.ZERO, false)
	# North / South walls (with optional wide doorway arch!)
	for side in [-1, 1]:
		var is_open: bool = open_n if side == -1 else open_s
		var wz: float = c.z + float(side) * (d_m * 0.5 - wt * 0.5)
		if not is_open:
			add_map_block_batched(Vector3(c.x, base_y + wall_h * 0.5, wz), Vector3(w_m, wall_h, wt), mat_key, Vector3.ZERO, true)
		else:
			var pier_w: float = maxf(0.6, (w_m - 4.8) * 0.5)
			if w_m > 4.4:
				add_map_block_batched(Vector3(c.x - w_m * 0.5 + pier_w * 0.5, base_y + wall_h * 0.5, wz), Vector3(pier_w, wall_h, wt), mat_key, Vector3.ZERO, true)
				add_map_block_batched(Vector3(c.x + w_m * 0.5 - pier_w * 0.5, base_y + wall_h * 0.5, wz), Vector3(pier_w, wall_h, wt), mat_key, Vector3.ZERO, true)
			var arch_h: float = maxf(0.5, wall_h - 2.65)
			add_map_block_batched(Vector3(c.x, top_y - arch_h * 0.5, wz), Vector3(w_m, arch_h, wt), mat_key, Vector3.ZERO, true)
	# West / East walls
	for side in [-1, 1]:
		var is_open: bool = open_w if side == -1 else open_e
		var wx: float = c.x + float(side) * (w_m * 0.5 - wt * 0.5)
		if not is_open:
			add_map_block_batched(Vector3(wx, base_y + wall_h * 0.5, c.z), Vector3(wt, wall_h, d_m), mat_key, Vector3.ZERO, true)
		else:
			var pier_d: float = maxf(0.6, (d_m - 4.8) * 0.5)
			if d_m > 4.4:
				add_map_block_batched(Vector3(wx, base_y + wall_h * 0.5, c.z - d_m * 0.5 + pier_d * 0.5), Vector3(wt, wall_h, pier_d), mat_key, Vector3.ZERO, true)
				add_map_block_batched(Vector3(wx, base_y + wall_h * 0.5, c.z + d_m * 0.5 - pier_d * 0.5), Vector3(wt, wall_h, pier_d), mat_key, Vector3.ZERO, true)
			var arch_h: float = maxf(0.5, wall_h - 2.65)
			add_map_block_batched(Vector3(wx, top_y - arch_h * 0.5, c.z), Vector3(wt, arch_h, d_m), mat_key, Vector3.ZERO, true)

func rebuild_map(map_id: String) -> void:
	for c in map_root.get_children():
		c.queue_free()
	for dw in dropped_weapons:
		if is_instance_valid(dw["node"]):
			dw["node"].queue_free()
	dropped_weapons.clear()

	_map_sts.clear()
	_map_mats.clear()
	nav_obstacles.clear()

	var mdata: Dictionary = MAPS[map_id]
	var fcol_base: Color = Color(mdata["floor_col"]).darkened(0.12)
	var wcol_base: Color = Color(mdata["wall_col"]).darkened(0.08)

	_map_col_body = StaticBody3D.new()
	_map_col_body.collision_layer = 1
	_map_col_body.collision_mask = 0
	map_root.add_child(_map_col_body)

	var mat_light := make_mat(Color(1.0, 0.92, 0.72), 1.0, 0.2)
	mat_light.emission_enabled = true
	mat_light.emission = Color(1.0, 0.88, 0.62)
	mat_light.emission_energy_multiplier = 1.6

	var wall_pat: String = "concrete" if map_id in ["nuke", "vertigo", "train", "cache", "office", "aim_map"] else "brick"
	var floor_pat: String = "tile"
	if map_id == "dust2":
		wall_pat = "sandstone"
		floor_pat = "sand"
	elif map_id == "mirage":
		wall_pat = "plaster"
		floor_pat = "flagstone"
	elif map_id == "inferno":
		wall_pat = "brick"
		floor_pat = "cobble"
	_map_mats["floor"] = make_tex_mat(fcol_base, 0.14, 0.94, 0.0, 0.42, 1.0, floor_pat)
	_map_mats["tile"] = make_tex_mat(fcol_base.darkened(0.10), 0.12, 0.94, 0.0, 0.42, 1.0, "concrete")
	_map_mats["wall"] = make_tex_mat(wcol_base, 0.12, 0.90, 0.0, 0.45, 1.0, wall_pat)
	_map_mats["trim"] = make_tex_mat(Color(mdata["trim_col"]).darkened(0.10), 0.12, 0.88, 0.0, 0.45, 1.0, "concrete")
	_map_mats["plinth"] = make_tex_mat(wcol_base.darkened(0.24), 0.14, 0.92, 0.0, 0.48, 1.0, "concrete")
	_map_mats["box"] = make_tex_mat(Color(mdata["box_col"]).darkened(0.06), 0.16, 0.85, 0.0, 0.65, 0.3, "wood")
	_map_mats["strap"] = make_mat(Color(0.16, 0.13, 0.10), 1.0, 0.78)
	_map_mats["door"] = make_tex_mat(Color(0.20, 0.30, 0.40) if map_id in ["dust2", "nuke", "cache", "train"] else Color(0.36, 0.22, 0.14), 0.14, 0.62, 0.30, 0.55, 1.0, "metal" if map_id in ["dust2", "nuke", "cache", "train"] else "wood")
	_map_mats["barrel"] = make_tex_mat(Color(0.18, 0.34, 0.48) if map_id != "inferno" else Color(0.42, 0.22, 0.14), 0.16, 0.55, 0.40, 0.65, 1.0, "metal")
	_map_mats["bg"] = make_tex_mat(wcol_base.darkened(0.16), 0.10, 0.92, 0.0, 0.30, 1.0, wall_pat)
	_map_mats["roof"] = make_tex_mat(Color(mdata["trim_col"]).darkened(0.24), 0.14, 0.86, 0.0, 0.40, 1.0, "tile")
	_map_mats["win"] = make_mat(Color(0.10, 0.15, 0.22), 1.0, 0.20, 0.45)
	_map_mats["metal"] = make_tex_mat(Color(0.26, 0.30, 0.36), 0.16, 0.42, 0.72, 0.55, 1.0, "metal")
	_map_mats["water"] = make_mat(Color(0.10, 0.38, 0.44, 0.86), 0.86, 0.12, 0.22)
	_map_mats["light"] = mat_light
	_map_mats["leaf"] = make_tex_mat(Color(0.20, 0.40, 0.17), 0.20, 0.85, 0.0, 1.2, 1.0, "noise")
	_map_mats["cloth"] = make_tex_mat(Color(0.72, 0.30, 0.22) if map_id == "dust2" else (Color(0.24, 0.42, 0.52) if map_id == "mirage" else Color(0.78, 0.66, 0.34)), 0.30, 0.95, 0.0, 1.6, 1.0, "weave")

	# Main Floor
	add_map_block_batched(Vector3(0, -0.35, 0), Vector3(MAP_W, 0.5, MAP_H), "floor", Vector3.ZERO, true)

	# Bombsite & Spawn markers (2 Label3D markers for A & B)
	var sites: Dictionary = mdata["sites"]
	for k in sites.keys():
		var r: Rect2 = sites[k]
		var lbl3d := Label3D.new()
		lbl3d.text = "SITE " + str(k)
		lbl3d.font_size = 96
		lbl3d.modulate = Color(1.0, 0.35, 0.25, 0.9)
		lbl3d.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		lbl3d.position = to_3d(r.position + r.size * 0.5, 4.4)
		map_root.add_child(lbl3d)

	# Batched Walls, Crates, Doors
	for w in mdata["walls"]:
		var wx: float = float(w[0]) * MAP_SCALE
		var wz: float = float(w[1]) * MAP_SCALE
		var ww: float = float(w[2]) * MAP_SCALE
		var wd: float = float(w[3]) * MAP_SCALE
		var wh: float = float(w[4])
		var wtype: String = str(w[5])
		var center := Vector3(wx - MAP_W * 0.5 + ww * 0.5, wh * 0.5 - 0.1, wz - MAP_H * 0.5 + wd * 0.5)
		var sz := Vector3(ww, wh, wd)

		add_map_block_batched(center, sz, wtype if wtype in ["wall", "box", "door"] else "wall", Vector3.ZERO, true)
		if wtype == "wall":
			add_map_block_batched(center + Vector3(0, wh * 0.5 - 0.16, 0), Vector3(ww + 0.18, 0.36, wd + 0.18), "trim", Vector3.ZERO, false)
			add_map_block_batched(center + Vector3(0, -wh * 0.5 + 0.22, 0), Vector3(ww + 0.14, 0.45, wd + 0.14), "plinth", Vector3.ZERO, false)
		elif wtype == "box":
			add_map_block_batched(center + Vector3(0, wh * 0.22, 0), Vector3(ww + 0.05, 0.16, wd + 0.05), "strap", Vector3.ZERO, false)
			add_map_block_batched(center + Vector3(0, wh * 0.5 - 0.07, 0), Vector3(ww + 0.06, 0.14, wd + 0.06), "strap", Vector3.ZERO, false)

	# Batched Barrels
	var st_barrel := _get_map_st("barrel")
	for bpos2 in ([] if mdata.has("props") else [Vector2(1740, 320), Vector2(2150, 560), Vector2(360, 480), Vector2(1180, 740)]):
		var bp3 := to_3d(bpos2, 0.5)
		st_add_cyl(st_barrel, bp3, 0.42, 0.42, 1.2, 10)
		var bcs := CollisionShape3D.new()
		var bcyl := CylinderShape3D.new()
		bcyl.radius = 0.42; bcyl.height = 1.2
		bcs.shape = bcyl; bcs.position = bp3
		_map_col_body.add_child(bcs)

	# Background Skyline Buildings (batched!)
	for bg in [
		[Vector3(-62, 9, -30), Vector3(16, 18, 22)],
		[Vector3(-60, 12, 18), Vector3(14, 24, 18)],
		[Vector3(-64, 7, -2), Vector3(12, 14, 14)],
		[Vector3(62, 10, -24), Vector3(18, 20, 22)],
		[Vector3(60, 13, 22), Vector3(15, 26, 18)],
		[Vector3(64, 8, 0), Vector3(12, 16, 16)],
		[Vector3(-26, 11, -54), Vector3(24, 22, 16)],
		[Vector3(26, 9, -54), Vector3(20, 18, 16)],
		[Vector3(0, 14, -58), Vector3(16, 28, 14)],
		[Vector3(-22, 9, 56), Vector3(22, 18, 16)],
		[Vector3(22, 11, 56), Vector3(22, 22, 16)]
	]:
		var bpos: Vector3 = bg[0]
		var bsz: Vector3 = bg[1]
		add_map_block_batched(bpos, bsz, "bg", Vector3.ZERO, false)
		add_map_block_batched(bpos + Vector3(0, bsz.y * 0.5 + 0.35, 0), Vector3(bsz.x + 0.8, 0.7, bsz.z + 0.8), "roof", Vector3.ZERO, false)
		add_map_block_batched(bpos + Vector3(0, bsz.y * 0.5 + 1.2, 0), Vector3(bsz.x * 0.55, 1.2, bsz.z * 0.55), "roof", Vector3.ZERO, false)
		for fl in range(3, int(bsz.y) - 2, 5):
			add_map_block_batched(Vector3(bpos.x, float(fl), bpos.z), Vector3(bsz.x + 0.15, 1.1, bsz.z * 0.72), "win", Vector3.ZERO, false)
			add_map_block_batched(Vector3(bpos.x, float(fl), bpos.z), Vector3(bsz.x * 0.72, 1.1, bsz.z + 0.15), "win", Vector3.ZERO, false)

	# Full Multi-Level Relief, Stairs, Ramps, Enclosed Buildings & Landmarks per Map!
	build_map_extras(map_id)

	# Commit all batched SurfaceTools into ~12 MeshInstance3D draw calls total!
	for mat_key in _map_sts.keys():
		var st: SurfaceTool = _map_sts[mat_key]
		var arr_mesh := st.commit()
		if arr_mesh.get_surface_count() > 0:
			var mi := MeshInstance3D.new()
			mi.mesh = arr_mesh
			mi.material_override = _map_mats[mat_key]
			map_root.add_child(mi)

	_map_sts.clear()

	bomb_mesh = build_c4_model()
	bomb_mesh.visible = false
	map_root.add_child(bomb_mesh)
	build_nav_grid()

func build_nav_grid() -> void:
	nav_grid.resize(NAV_W * NAV_H)
	nav_grid.fill(0)
	for ix in range(NAV_W):
		nav_grid[ix] = 1
		nav_grid[(NAV_H - 1) * NAV_W + ix] = 1
	for iz in range(NAV_H):
		nav_grid[iz * NAV_W] = 1
		nav_grid[iz * NAV_W + (NAV_W - 1)] = 1
	for ob in nav_obstacles:
		var cx: float = float(ob[0])
		var cz: float = float(ob[1])
		var hw: float = float(ob[2]) * 0.5 + 0.46
		var hd: float = float(ob[3]) * 0.5 + 0.46
		var x0: int = clampi(int(floor(cx - hw + MAP_W * 0.5)), 0, NAV_W - 1)
		var x1: int = clampi(int(floor(cx + hw + MAP_W * 0.5)), 0, NAV_W - 1)
		var z0: int = clampi(int(floor(cz - hd + MAP_H * 0.5)), 0, NAV_H - 1)
		var z1: int = clampi(int(floor(cz + hd + MAP_H * 0.5)), 0, NAV_H - 1)
		for ix in range(x0, x1 + 1):
			for iz in range(z0, z1 + 1):
				nav_grid[iz * NAV_W + ix] = 1

func _nearest_walkable_cell(cx: int, cz: int) -> Vector2i:
	cx = clampi(cx, 1, NAV_W - 2)
	cz = clampi(cz, 1, NAV_H - 2)
	if nav_grid.size() == NAV_W * NAV_H and nav_grid[cz * NAV_W + cx] == 0:
		return Vector2i(cx, cz)
	for r in range(1, 8):
		for dx in range(-r, r + 1):
			for dz in range(-r, r + 1):
				if abs(dx) != r and abs(dz) != r:
					continue
				var nx: int = clampi(cx + dx, 1, NAV_W - 2)
				var nz: int = clampi(cz + dz, 1, NAV_H - 2)
				if nav_grid[nz * NAV_W + nx] == 0:
					return Vector2i(nx, nz)
	return Vector2i(cx, cz)

func compute_grid_path(from_pos: Vector3, to_2d: Vector2) -> Array:
	if nav_grid.size() != NAV_W * NAV_H:
		return [to_2d]
	var sx: int = int(floor(from_pos.x + MAP_W * 0.5))
	var sz: int = int(floor(from_pos.z + MAP_H * 0.5))
	var gx_f: float = to_2d.x * MAP_SCALE
	var gz_f: float = to_2d.y * MAP_SCALE
	var gx: int = int(floor(gx_f))
	var gz: int = int(floor(gz_f))
	var s_cell := _nearest_walkable_cell(sx, sz)
	var g_cell := _nearest_walkable_cell(gx, gz)
	if s_cell == g_cell:
		return [to_2d]
	var start_idx: int = s_cell.y * NAV_W + s_cell.x
	var goal_idx: int = g_cell.y * NAV_W + g_cell.x
	var parent := PackedInt32Array()
	parent.resize(NAV_W * NAV_H)
	parent.fill(-1)
	parent[start_idx] = start_idx
	var queue := PackedInt32Array([start_idx])
	var head: int = 0
	var found: bool = false
	var dirs := [Vector2i(1,0), Vector2i(-1,0), Vector2i(0,1), Vector2i(0,-1), Vector2i(1,1), Vector2i(1,-1), Vector2i(-1,1), Vector2i(-1,-1)]
	while head < queue.size():
		var cur: int = queue[head]
		head += 1
		if cur == goal_idx:
			found = true
			break
		var cx: int = cur % NAV_W
		var cz: int = cur / NAV_W
		for d in dirs:
			var nx: int = cx + d.x
			var nz: int = cz + d.y
			if nx <= 0 or nx >= NAV_W - 1 or nz <= 0 or nz >= NAV_H - 1:
				continue
			var nidx: int = nz * NAV_W + nx
			if parent[nidx] != -1 or nav_grid[nidx] == 1:
				continue
			if d.x != 0 and d.y != 0:
				if nav_grid[cz * NAV_W + nx] == 1 or nav_grid[nz * NAV_W + cx] == 1:
					continue
			parent[nidx] = cur
			queue.append(nidx)
	if not found:
		return [to_2d]
	var rev: Array = []
	var cur: int = goal_idx
	while cur != start_idx:
		var px: float = (float(cur % NAV_W) + 0.5) / MAP_SCALE
		var pz: float = (float(cur / NAV_W) + 0.5) / MAP_SCALE
		rev.append(Vector2(px, pz))
		cur = parent[cur]
	rev.reverse()
	var out: Array = []
	for i in range(rev.size()):
		out.append(rev[i])
	out.append(to_2d)
	return out

func add_map_block(pos: Vector3, sz: Vector3, mat: Material, rot_deg: Vector3 = Vector3.ZERO, has_col: bool = true) -> void:
	var sb := StaticBody3D.new()
	sb.collision_layer = 1 if has_col else 0
	sb.collision_mask = 0
	sb.position = pos
	sb.rotation_degrees = rot_deg
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = sz
	mi.mesh = bm
	mi.material_override = mat
	sb.add_child(mi)
	if has_col:
		var cs := CollisionShape3D.new()
		var bs := BoxShape3D.new()
		bs.size = sz
		cs.shape = bs
		sb.add_child(cs)
	map_root.add_child(sb)

func _add_map_box(sz: Vector3, pos: Vector3, col: Color) -> void:
	if map_root == null:
		return
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = sz
	mi.mesh = bm
	mi.position = pos
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mi.material_override = make_tex_mat(col, 0.08, 0.9, 0.0, 0.4, 1.0, "concrete")
	map_root.add_child(mi)
	var body := StaticBody3D.new()
	var colsh := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = sz
	colsh.shape = box
	body.add_child(colsh)
	body.collision_layer = 1
	mi.add_child(body)

func _add_map_cyl(r: float, h: float, pos: Vector3, col: Color) -> void:
	if map_root == null:
		return
	var mi := MeshInstance3D.new()
	var cm := CylinderMesh.new()
	cm.top_radius = r
	cm.bottom_radius = r
	cm.height = h
	cm.radial_segments = 10
	mi.mesh = cm
	mi.position = pos
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mi.material_override = make_tex_mat(col, 0.08, 0.88, 0.05, 0.35, 1.0, "concrete")
	map_root.add_child(mi)

func _build_generated_props(mdata: Dictionary) -> void:
	# Props, awnings and palms for the generated (original) layouts.
	for p in mdata.get("props", []):
		var kind: String = str(p[0])
		var pos2 := Vector2(float(p[1]), float(p[2]))
		if kind == "crate":
			add_map_crate(pos2, float(p[7]), Vector3(float(p[3]), float(p[4]), float(p[5])), float(p[6]))
		elif kind == "barrel":
			add_map_barrel(pos2, float(p[3]))
		elif kind == "pillar":
			var pr: float = float(p[3])
			var ph: float = float(p[4])
			var p3: Vector3 = to_3d(pos2, ph * 0.5 - 0.1)
			st_add_cyl(_get_map_st("wall"), p3, pr, pr * 1.05, ph, 12)
			st_add_cyl(_get_map_st("trim"), to_3d(pos2, ph - 0.25), pr * 1.25, pr * 1.25, 0.30, 12)
			st_add_cyl(_get_map_st("plinth"), to_3d(pos2, 0.20), pr * 1.3, pr * 1.3, 0.50, 12)
			add_map_col_box(p3, Vector3(pr * 1.8, ph, pr * 1.8))
	for aw in mdata.get("awnings", []):
		var apos := Vector2(float(aw[0]), float(aw[1]))
		var aw_w: float = float(aw[2])
		var aw_d: float = float(aw[3])
		var aw_y: float = float(aw[4])
		# cloth canopy on four posts (no collision on the canopy, posts are thin)
		add_map_block_batched(to_3d(apos, aw_y), Vector3(aw_w, 0.10, aw_d), "cloth", Vector3(2.5, 0.0, 0.0), false)
		add_map_block_batched(to_3d(apos, aw_y + 0.10), Vector3(aw_w + 0.2, 0.08, 0.14), "strap", Vector3.ZERO, false)
		add_map_block_batched(to_3d(apos, aw_y + 0.10), Vector3(0.14, 0.08, aw_d + 0.2), "strap", Vector3.ZERO, false)
		for sx in [-0.5, 0.5]:
			for sz in [-0.5, 0.5]:
				var pp: Vector2 = apos + Vector2(sx * aw_w, sz * aw_d) / MAP_SCALE
				st_add_cyl(_get_map_st("strap"), to_3d(pp, aw_y * 0.5 - 0.1), 0.09, 0.09, aw_y, 6)
	for pm in mdata.get("palms", []):
		var ppos := Vector2(float(pm[0]), float(pm[1]))
		var trunk_h: float = 4.4
		st_add_cyl(_get_map_st("strap"), to_3d(ppos, trunk_h * 0.5 - 0.1), 0.20, 0.30, trunk_h, 8)
		add_map_col_box(to_3d(ppos, 1.0), Vector3(0.5, 2.0, 0.5))
		for fi in 7:
			var ang: float = float(fi) / 7.0 * TAU
			var leaf_c: Vector3 = to_3d(ppos, trunk_h - 0.1) + Vector3(cos(ang) * 1.25, -0.25, sin(ang) * 1.25)
			add_map_block_batched(leaf_c, Vector3(2.6, 0.07, 0.55), "leaf", Vector3(0.0, -rad_to_deg(ang), 18.0), false)
		add_map_block_batched(to_3d(ppos, trunk_h + 0.05), Vector3(0.7, 0.5, 0.7), "leaf", Vector3.ZERO, false)

func build_map_extras(map_id: String) -> void:

	var mdata: Dictionary = MAPS[map_id]
	if mdata.has("props"):
		_build_generated_props(mdata)
	# Landmark props per map (CS2-inspired silhouettes)
	match map_id:
		"__legacy_dust2":
			_add_map_box(Vector3(18, 1.2, 14), Vector3(-8, 0.6, -22), Color(0.55, 0.38, 0.22))
			_add_map_box(Vector3(3.5, 2.2, 3.5), Vector3(22, 1.1, -28), Color(0.22, 0.32, 0.55))
			_add_map_box(Vector3(4.0, 1.6, 5.0), Vector3(-20, 0.8, 18), Color(0.50, 0.35, 0.20))
			_add_map_cyl(1.1, 2.4, Vector3(2, 1.2, -6), Color(0.45, 0.32, 0.18))
			_add_map_box(Vector3(2.2, 1.4, 2.2), Vector3(10, 0.7, -12), Color(0.52, 0.36, 0.22))
			_add_map_box(Vector3(2.2, 1.4, 2.2), Vector3(12.5, 0.7, -12), Color(0.52, 0.36, 0.22))
			_add_map_box(Vector3(5.0, 0.35, 8.0), Vector3(-6, 0.2, 5), Color(0.62, 0.50, 0.34))
			_add_map_box(Vector3(1.8, 2.8, 1.8), Vector3(18, 1.4, 8), Color(0.48, 0.40, 0.28))
			_add_map_cyl(0.7, 1.2, Vector3(-14, 0.6, -8), Color(0.25, 0.28, 0.18))
			_add_map_cyl(0.7, 1.2, Vector3(-12, 0.6, -9), Color(0.25, 0.28, 0.18))
		"__legacy_mirage":
			_add_map_box(Vector3(7, 4.0, 7), Vector3(12, 2.0, -8), Color(0.74, 0.64, 0.44))
			_add_map_box(Vector3(4.5, 2.2, 4.5), Vector3(-14, 1.1, 10), Color(0.58, 0.50, 0.36))
			_add_map_cyl(0.9, 4.2, Vector3(0, 2.1, 0), Color(0.68, 0.58, 0.40))
			_add_map_box(Vector3(3.0, 1.5, 6.0), Vector3(6, 0.75, 12), Color(0.60, 0.52, 0.38))
			_add_map_box(Vector3(2.5, 1.2, 2.5), Vector3(-8, 0.6, -4), Color(0.55, 0.48, 0.35))
			_add_map_box(Vector3(8, 0.3, 3), Vector3(0, 0.15, -14), Color(0.70, 0.60, 0.42))
			_add_map_cyl(0.55, 1.4, Vector3(8, 0.7, 4), Color(0.45, 0.38, 0.28))
		"__legacy_inferno":
			_add_map_box(Vector3(5.5, 2.8, 3.5), Vector3(-10, 1.4, 12), Color(0.55, 0.42, 0.30))
			_add_map_box(Vector3(3.5, 1.6, 9.0), Vector3(15, 0.8, -5), Color(0.48, 0.38, 0.28))
			_add_map_cyl(0.65, 3.2, Vector3(5, 1.6, 8), Color(0.40, 0.32, 0.25))
			_add_map_box(Vector3(2.0, 1.3, 2.0), Vector3(-4, 0.65, -8), Color(0.50, 0.40, 0.30))
			_add_map_box(Vector3(2.0, 1.3, 2.0), Vector3(-2, 0.65, -8), Color(0.50, 0.40, 0.30))
			_add_map_box(Vector3(6, 0.25, 4), Vector3(0, 0.12, 0), Color(0.35, 0.32, 0.28))
		"vertigo":
			_add_map_box(Vector3(10, 0.4, 10), Vector3(0, 3.6, 0), Color(0.36, 0.39, 0.43))
			_add_map_box(Vector3(2.2, 4.2, 2.2), Vector3(-7, 2.1, -7), Color(0.30, 0.32, 0.36))
			_add_map_box(Vector3(2.2, 4.2, 2.2), Vector3(7, 2.1, 7), Color(0.30, 0.32, 0.36))
			_add_map_box(Vector3(1.5, 1.2, 4.0), Vector3(0, 0.6, 8), Color(0.28, 0.30, 0.34))
			_add_map_box(Vector3(4.0, 1.0, 1.5), Vector3(8, 0.5, 0), Color(0.28, 0.30, 0.34))
		_:
			pass
	if map_id == "__legacy_dust2":
		# 1. Elevated T-Spawn Terrace (y = +1.8m) + 2 wide ramps down to Outside Tunnels & Outside Long + Suicide view
		add_map_platform(Vector2(940, 1800), 28.0, 11.0, 1.8, "plinth", "trim")
		add_map_ramp(Vector2(590, 1760), Vector2(400, 1760), 5.5, 1.8, 0.0, "plinth")
		add_map_ramp(Vector2(1290, 1760), Vector2(1500, 1760), 5.5, 1.8, 0.0, "plinth")
		add_map_stairs(Vector2(960, 1662), Vector2(960, 1460), 5.2, 1.8, 0.0, 9, "plinth")
		# 2. Enclosed Upper & Lower B Tunnels ("Тёмка") aligned flush with platform
		add_map_platform(Vector2(260, 1120), 12.0, 15.0, 0.8, "plinth", "trim")
		add_map_ramp(Vector2(260, 1460), Vector2(260, 1308), 5.5, 0.0, 0.8, "plinth")
		add_map_building(Vector2(310, 1120), 10.8, 15.0, 0.8, 3.8, "wall", "trim", true, true, false, true, true)
		add_map_ramp(Vector2(260, 932), Vector2(260, 760), 4.8, 0.8, 0.0, "plinth")
		add_map_stairs(Vector2(410, 1030), Vector2(560, 1030), 3.6, 0.8, 0.0, 6, "plinth")
		add_map_building(Vector2(620, 960), 9.5, 7.0, 0.0, 4.2, "wall", "trim", true, false, true, true, true)
		# 3. B Site Platform & Back Plat (y = +1.25m) + B Doors Arch
		add_map_platform(Vector2(340, 320), 14.0, 11.0, 0.55, "plinth", "trim")
		add_map_platform(Vector2(240, 160), 9.0, 4.5, 1.25, "plinth", "trim")
		add_map_ramp(Vector2(360, 290), Vector2(360, 216), 3.6, 0.55, 1.25, "plinth")
		add_map_arch(Vector2(680, 440), 5.5, 1.4, 2.7, 4.6, "wall", "trim")
		# 4. Mid: Top Mid ramp, Xbox, Mid Doors Arch, CT-Mid Overpass Arch
		add_map_ramp(Vector2(1120, 1280), Vector2(1120, 1080), 6.5, 0.6, 0.0, "plinth")
		add_map_arch(Vector2(1130, 600), 10.0, 1.8, 2.8, 4.5, "wall", "trim")
		add_map_arch(Vector2(1140, 280), 15.0, 3.5, 2.9, 4.8, "wall", "trim")
		# 5. Short A / Catwalk (y = +2.0m) flush-aligned with Stairs from Mid & Stairs to A Site
		add_map_stairs(Vector2(1600, 1060), Vector2(1600, 860), 4.8, 0.0, 2.0, 10, "plinth")
		add_map_platform(Vector2(1600, 580), 5.4, 22.4, 2.0, "plinth", "trim")
		add_map_stairs(Vector2(1668, 340), Vector2(1832, 340), 4.6, 2.0, 1.4, 5, "plinth")
		# 6. Enclosed Long A Doors Building + Long A Pit + A Ramp + Elevated A Site (y = +1.4m)
		add_map_building(Vector2(1980, 1320), 17.2, 8.0, 0.0, 4.4, "wall", "trim", true, true, false, false, true)
		add_map_platform(Vector2(2180, 1480), 8.0, 7.0, -0.45, "plinth", "trim")
		add_map_ramp(Vector2(2040, 1460), Vector2(2040, 1320), 4.8, -0.45, 0.0, "plinth")
		add_map_platform(Vector2(2020, 320), 15.0, 12.0, 1.4, "plinth", "trim")
		add_map_ramp(Vector2(2020, 660), Vector2(2020, 470), 6.8, 0.0, 1.4, "plinth")
		add_map_ramp(Vector2(1650, 240), Vector2(1832, 240), 5.6, 0.0, 1.4, "plinth")
		# Cars, Railings, Crates & Barrels (legacy)
		add_map_block_batched(to_3d(Vector2(2220, 620), 0.55), Vector3(2.2, 1.1, 4.2), "door", Vector3.ZERO, true)
		add_map_block_batched(to_3d(Vector2(2220, 620), 1.15), Vector3(1.9, 0.6, 2.2), "metal", Vector3.ZERO, false)
		add_map_block_batched(to_3d(Vector2(180, 620), 0.55), Vector3(2.2, 1.1, 4.0), "door", Vector3(0, 22, 0), true)
		add_map_railing(Vector2(1535, 420), Vector2(1535, 700), 2.0, 0.95, 0.30, "trim")
		add_map_railing(Vector2(580, 1800), Vector2(820, 1800), 1.8, 0.95, 0.30, "trim")
		add_map_crate(Vector2(1140, 860), 0.0, Vector3(1.6, 1.5, 1.6), 12.0)
		add_map_crate(Vector2(1980, 310), 1.4, Vector3(1.5, 1.4, 1.5), 0.0)
		add_map_crate(Vector2(1980, 310), 2.8, Vector3(1.2, 1.1, 1.2), 18.0)
		add_map_crate(Vector2(270, 320), 0.55, Vector3(1.5, 1.3, 1.5), 8.0)
		add_map_barrel(Vector2(2150, 1280), 0.0)
		add_map_barrel(Vector2(2120, 1255), 0.0)
		add_map_barrel(Vector2(220, 440), 0.55)
		add_map_barrel(Vector2(1500, 1520), 0.0)

	elif map_id == "__legacy_mirage":
		# T Spawn & T-Apps Stairs + Enclosed B Apartments + Balcony Ramp to B Site
		add_map_platform(Vector2(2140, 820), 10.0, 20.0, 0.7, "plinth", "trim")
		add_map_stairs(Vector2(2080, 560), Vector2(2080, 340), 4.6, 0.7, 1.8, 8, "plinth")
		add_map_platform(Vector2(1140, 290), 28.0, 8.0, 1.8, "plinth", "trim")
		add_map_building(Vector2(980, 290), 18.0, 8.0, 1.8, 3.8, "wall", "trim", false, true, true, true, true)
		add_map_ramp(Vector2(790, 340), Vector2(608, 340), 3.8, 1.8, 0.6, "plinth")
		# B Site + Van + Market Building
		add_map_platform(Vector2(420, 380), 15.0, 12.0, 0.6, "plinth", "trim")
		add_map_block_batched(to_3d(Vector2(260, 260), 1.25), Vector3(4.2, 1.3, 2.2), "metal", Vector3.ZERO, true)
		add_map_building(Vector2(440, 860), 13.0, 9.5, 0.0, 4.4, "trim", "wall", true, true, false, true, true)
		# Mid: Top Mid Ramp, Catwalk, Window (elevated 1.8m), Connector Stairs (0 -> 1.2m)
		add_map_ramp(Vector2(1740, 820), Vector2(1540, 820), 6.0, 0.7, 0.0, "plinth")
		add_map_platform(Vector2(880, 800), 5.8, 7.0, 1.8, "plinth", "trim")
		add_map_building(Vector2(880, 800), 5.8, 7.0, 1.8, 3.4, "trim", "wall", false, true, true, true, true)
		add_map_stairs(Vector2(1135, 980), Vector2(1135, 1260), 3.2, 0.0, 1.2, 8, "plinth")
		add_map_building(Vector2(1135, 1140), 4.0, 11.2, 0.4, 4.0, "wall", "trim", true, true, false, false, true)
		# A Site (y = +1.2m) + A Ramp + Palace (y = +2.0m)
		add_map_platform(Vector2(1240, 1560), 16.0, 13.0, 1.2, "plinth", "trim")
		add_map_ramp(Vector2(1660, 1470), Vector2(1440, 1470), 4.6, 0.0, 1.2, "plinth")
		add_map_platform(Vector2(1820, 1620), 22.0, 9.0, 2.0, "plinth", "trim")
		add_map_building(Vector2(1820, 1620), 22.0, 9.0, 2.0, 3.8, "trim", "wall", false, false, true, true, true)
		add_map_ramp(Vector2(1545, 1560), Vector2(1440, 1560), 4.6, 2.0, 1.2, "plinth")
		add_map_crate(Vector2(1440, 1160), 0.0, Vector3(2.0, 1.4, 2.0), 0.0)
		add_map_crate(Vector2(1440, 1160), 1.4, Vector3(1.5, 1.0, 1.5), 14.0)
		add_map_railing(Vector2(1050, 1460), Vector2(1050, 1700), 1.2, 0.90, 0.28, "trim")
		add_map_barrel(Vector2(1380, 1640), 1.2)
		add_map_barrel(Vector2(480, 340), 0.6)
		add_map_block_batched(to_3d(Vector2(960, 1740), 1.15), Vector3(2.8, 2.3, 2.8), "door", Vector3.ZERO, true)

	elif map_id == "__legacy_inferno":
		# T-Spawn Terrace -> T Ramp -> Mid & Banana Slope up to B Site (y = +1.6m)
		add_map_platform(Vector2(1150, 1820), 22.0, 8.5, 1.2, "plinth", "trim")
		add_map_ramp(Vector2(1150, 1680), Vector2(1150, 1460), 7.0, 1.2, 0.0, "plinth")
		add_map_ramp(Vector2(290, 1320), Vector2(290, 740), 5.2, 0.0, 1.6, "plinth")
		add_map_platform(Vector2(340, 340), 15.0, 13.0, 1.6, "plinth", "trim")
		add_map_crate(Vector2(180, 960), 0.0, Vector3(2.2, 1.3, 1.4), 0.0)
		add_map_barrel(Vector2(420, 420), 1.6)
		add_map_barrel(Vector2(455, 435), 1.6)
		add_map_crate(Vector2(1960, 360), 0.8, Vector3(1.6, 1.4, 1.6), 10.0)
		st_add_cyl(_get_map_st("wall"), to_3d(Vector2(340, 340), 2.05), 1.6, 1.8, 0.9, 12)
		add_map_col_box(to_3d(Vector2(340, 340), 2.05), Vector3(3.2, 0.9, 3.2))
		# Enclosed A Apartments (y = +2.0m) + Balcony + Boiler Stairs + Library Building + A Site (y = +0.8m)
		add_map_platform(Vector2(2040, 960), 10.5, 19.0, 2.0, "plinth", "trim")
		add_map_stairs(Vector2(2040, 1440), Vector2(2040, 1220), 4.6, 0.0, 2.0, 9, "plinth")
		add_map_building(Vector2(2040, 960), 11.5, 20.0, 2.0, 3.6, "trim", "wall", true, true, true, false, true)
		add_map_ramp(Vector2(2040, 720), Vector2(2040, 520), 4.6, 2.0, 0.8, "plinth")
		add_map_platform(Vector2(2020, 340), 15.0, 12.0, 0.8, "plinth", "trim")
		add_map_building(Vector2(1420, 760), 10.5, 12.0, 0.0, 4.3, "wall", "trim", true, true, true, true, true)
		add_map_building(Vector2(1180, 280), 14.8, 5.5, 0.0, 4.4, "wall", "trim", true, true, true, true, true)
		add_map_building(Vector2(680, 280), 10.0, 8.0, 0.0, 4.3, "trim", "wall", true, true, false, true, true)

	elif map_id == "nuke":
		# Enclosed Lobby, Hut, Silos, A Site (y = +0.8m), Heaven Ramp & Catwalk (y = +2.4m), Ramp Room down to B
		for sx in [-38.0, 38.0]:
			st_add_cyl(_get_map_st("wall"), Vector3(sx, 12.0, -48.0), 4.5, 6.2, 24.0, 14)
		add_map_building(Vector2(1180, 1460), 18.0, 10.0, 0.0, 4.4, "wall", "trim", true, true, true, true, true)
		add_map_platform(Vector2(1980, 340), 15.0, 12.0, 0.8, "plinth", "trim")
		add_map_ramp(Vector2(1690, 640), Vector2(1690, 490), 4.4, 0.0, 0.8, "plinth")
		add_map_building(Vector2(1900, 360), 9.5, 9.5, 0.8, 3.6, "trim", "metal", true, true, true, false, true)
		add_map_platform(Vector2(1580, 320), 4.5, 8.5, 2.4, "metal", "trim")
		add_map_stairs(Vector2(1580, 600), Vector2(1580, 420), 3.8, 0.0, 2.4, 10, "metal")
		add_map_building(Vector2(360, 1020), 12.0, 24.0, 0.0, 4.3, "wall", "trim", true, true, false, true, true)
		add_map_platform(Vector2(360, 340), 14.0, 11.0, -0.6, "metal", "trim")
		add_map_ramp(Vector2(270, 660), Vector2(270, 460), 4.4, 0.0, -0.6, "metal")

	elif map_id == "overpass":
		# Overhead Overpass Bridge + T-Spawn Terrace + Toilets + Monster Tunnel + Bank & Heaven
		add_map_platform(Vector2(1160, 1800), 22.0, 8.0, 1.4, "plinth", "trim")
		add_map_ramp(Vector2(1160, 1660), Vector2(1160, 1440), 7.0, 1.4, 0.0, "plinth")
		add_map_building(Vector2(1180, 860), 14.0, 12.0, 0.0, 4.3, "wall", "trim", true, true, true, true, true)
		add_map_building(Vector2(240, 1020), 12.5, 24.0, 0.0, 4.3, "wall", "trim", true, true, false, true, true)
		add_map_building(Vector2(2040, 960), 11.5, 20.0, 0.0, 4.3, "wall", "trim", true, true, true, false, true)
		add_map_platform(Vector2(2000, 340), 14.0, 11.0, 1.4, "plinth", "trim")
		add_map_ramp(Vector2(2000, 620), Vector2(2000, 460), 5.5, 0.0, 1.4, "plinth")
		add_map_platform(Vector2(340, 340), 14.0, 11.0, 0.6, "plinth", "trim")
		add_map_block_batched(to_3d(Vector2(1200, 1000), 5.0), Vector3(88.0, 1.2, 6.5), "plinth", Vector3.ZERO, false)
		for px in [500, 950, 1450, 1900]:
			add_map_block_batched(to_3d(Vector2(float(px), 1000), 2.3), Vector3(2.0, 5.2, 5.6), "plinth", Vector3.ZERO, true)
		add_map_barrel(Vector2(1980, 400), 1.4)
		add_map_crate(Vector2(390, 420), 0.6, Vector3(1.5, 1.3, 1.5), 0.0)

	elif map_id in ["ancient", "anubis"]:
		# Raised Stone Terraces, Stairs, Enclosed Donut/Temple, Pyramid & Anubis Water Canal + Bridge
		add_map_platform(Vector2(1160, 1800), 22.0, 8.0, 1.2, "plinth", "trim")
		add_map_ramp(Vector2(1160, 1660), Vector2(1160, 1440), 7.0, 1.2, 0.0, "plinth")
		add_map_building(Vector2(1180, 880), 14.0, 14.0, 0.0, 4.4, "trim", "wall", true, true, true, true, true)
		add_map_building(Vector2(240, 1020), 11.5, 22.0, 0.0, 4.3, "wall", "trim", true, true, false, true, true)
		add_map_building(Vector2(2020, 960), 10.0, 16.0, 0.0, 4.3, "wall", "trim", true, true, true, false, true)
		add_map_platform(Vector2(2000, 340), 14.0, 11.0, 1.2, "plinth", "trim")
		add_map_stairs(Vector2(2000, 640), Vector2(2000, 460), 5.5, 0.0, 1.2, 7, "plinth")
		add_map_platform(Vector2(340, 340), 14.0, 11.0, 1.0, "plinth", "trim")
		add_map_stairs(Vector2(340, 640), Vector2(340, 460), 5.5, 0.0, 1.0, 6, "plinth")
		add_map_block_batched(Vector3(0, 10, -56), Vector3(18, 16, 18), "trim", Vector3(0, 45, 0), false)
		if map_id == "anubis":
			add_map_block_batched(to_3d(Vector2(1180, 1140), 0.04), Vector3(24.0, 0.08, 6.5), "water", Vector3.ZERO, false)
			add_map_block_batched(to_3d(Vector2(1180, 1140), 0.30), Vector3(4.8, 0.45, 7.2), "plinth", Vector3.ZERO, true)

	elif map_id == "vertigo":
		# Skyscraper Construction: Crane, Elevated A & B Sites (+1.8m), Ramps, Stairs, Elevator Hall
		add_map_block_batched(Vector3(34, 18, -36), Vector3(2.2, 36.0, 2.2), "trim", Vector3.ZERO, false)
		add_map_block_batched(Vector3(22, 35, -36), Vector3(26.0, 1.8, 1.8), "trim", Vector3.ZERO, false)
		add_map_building(Vector2(1180, 860), 14.0, 12.0, 0.0, 4.3, "metal", "trim", true, true, true, true, true)
		add_map_platform(Vector2(2000, 340), 15.0, 12.0, 1.8, "metal", "trim")
		add_map_ramp(Vector2(2010, 940), Vector2(2010, 500), 5.0, 0.0, 1.8, "metal")
		add_map_platform(Vector2(340, 340), 15.0, 12.0, 1.6, "metal", "trim")
		add_map_stairs(Vector2(260, 820), Vector2(260, 480), 4.4, 0.0, 1.6, 9, "metal")

	elif map_id == "train":
		# 3D Train Cars + Brown Halls Roof + T Stairs + Overhead Gantry + Z-Connector
		add_map_platform(Vector2(1160, 1800), 22.0, 8.0, 1.0, "plinth", "trim")
		add_map_stairs(Vector2(1160, 1660), Vector2(1160, 1460), 6.0, 1.0, 0.0, 6, "plinth")
		add_map_building(Vector2(240, 980), 12.0, 24.0, 0.0, 4.3, "wall", "trim", true, true, false, true, true)
		add_map_building(Vector2(1180, 520), 10.0, 8.0, 0.0, 4.3, "wall", "trim", true, true, true, true, true)
		add_map_block_batched(to_3d(Vector2(1200, 500), 4.5), Vector3(48.0, 0.6, 3.0), "metal", Vector3.ZERO, false)
		for gx in [720, 1680]:
			add_map_block_batched(to_3d(Vector2(float(gx), 500), 2.1), Vector3(0.9, 4.6, 2.4), "metal", Vector3.ZERO, true)
		add_map_barrel(Vector2(1800, 460), 0.0)
		add_map_crate(Vector2(560, 480), 0.0, Vector3(1.5, 1.4, 1.5), 15.0)
		for tpos in [Vector2(1920, 420), Vector2(2120, 580), Vector2(300, 400), Vector2(480, 560)]:
			add_map_block_batched(to_3d(tpos, 1.25), Vector3(3.2, 2.5, 9.5), "door", Vector3.ZERO, true)
			add_map_block_batched(to_3d(tpos, 2.55), Vector3(3.0, 0.25, 9.2), "metal", Vector3.ZERO, false)

	elif map_id == "office":
		# Complete Indoor Office Building + Ceiling + Fluorescent Lights + Garage Ramp + Desks
		add_map_block_batched(Vector3(0, 4.6, 0), Vector3(MAP_W, 0.45, MAP_H), "wall", Vector3.ZERO, false)
		for lx in range(-32, 36, 16):
			for lz in range(-24, 28, 16):
				add_map_block_batched(Vector3(float(lx), 4.35, float(lz)), Vector3(2.8, 0.08, 1.2), "light", Vector3.ZERO, false)
		add_map_platform(Vector2(1980, 340), 14.0, 11.0, 0.8, "plinth", "trim")
		add_map_ramp(Vector2(1980, 620), Vector2(1980, 460), 5.0, 0.0, 0.8, "plinth")
		for dpos in [Vector2(1180, 880), Vector2(1600, 560), Vector2(720, 560), Vector2(1800, 1240)]:
			add_map_block_batched(to_3d(dpos, 0.45), Vector3(2.8, 0.9, 1.3), "box", Vector3.ZERO, true)

	elif map_id in ["cache", "cobblestone", "italy"]:
		# Elevated Spawns & Sites + Ramps + Stairs + Enclosed Halls/Market/Castle
		add_map_platform(Vector2(1160, 1800), 22.0, 8.0, 1.4, "plinth", "trim")
		add_map_stairs(Vector2(1160, 1660), Vector2(1160, 1460), 6.5, 1.4, 0.0, 8, "plinth")
		add_map_building(Vector2(240, 1020), 12.5, 24.0, 0.0, 4.3, "wall", "trim", true, true, false, true, true)
		add_map_building(Vector2(2040, 960), 11.5, 20.0, 0.0, 4.3, "wall", "trim", true, true, true, false, true)
		add_map_building(Vector2(1180, 860), 14.0, 12.0, 0.0, 4.3, "wall", "trim", true, true, true, true, true)
		add_map_platform(Vector2(2000, 340), 14.0, 11.0, 1.2, "plinth", "trim")
		add_map_ramp(Vector2(2000, 620), Vector2(2000, 460), 5.5, 0.0, 1.2, "plinth")
		add_map_platform(Vector2(340, 340), 14.0, 11.0, 1.0, "plinth", "trim")
		add_map_stairs(Vector2(340, 620), Vector2(340, 460), 5.0, 0.0, 1.0, 6, "plinth")
		if map_id == "italy":
			st_add_cyl(_get_map_st("wall"), to_3d(Vector2(1180, 420), 0.7), 1.5, 1.7, 0.9, 12)

	elif map_id == "aim_map":
		# Symmetrical Aim Botz / 1v1 Arena with side elevated catwalks & ramps
		add_map_platform(Vector2(240, 1000), 6.0, 26.0, 1.4, "plinth", "trim")
		add_map_ramp(Vector2(240, 1520), Vector2(240, 1320), 4.5, 0.0, 1.4, "plinth")
		add_map_ramp(Vector2(240, 480), Vector2(240, 680), 4.5, 0.0, 1.4, "plinth")
		add_map_platform(Vector2(2160, 1000), 6.0, 26.0, 1.4, "plinth", "trim")
		add_map_ramp(Vector2(2160, 1520), Vector2(2160, 1320), 4.5, 0.0, 1.4, "plinth")
		add_map_ramp(Vector2(2160, 480), Vector2(2160, 680), 4.5, 0.0, 1.4, "plinth")

func build_character_model(parent: Node3D, team: String) -> void:
	var is_t := (team == "T")
	var jacket_col := Color(0.46, 0.35, 0.23) if is_t else Color(0.14, 0.21, 0.31)
	var vest_col := Color(0.18, 0.16, 0.14) if is_t else Color(0.10, 0.15, 0.22)
	var pants_col := Color(0.28, 0.25, 0.20) if is_t else Color(0.12, 0.16, 0.23)
	var boot_col := Color(0.09, 0.08, 0.08)
	var skin_col := Color(0.76, 0.60, 0.48)
	var gear_col := Color(0.62, 0.20, 0.14) if is_t else Color(0.11, 0.19, 0.29)
	var is_menu_agent: bool = (parent.name == "MenuCharModel")
	var glove_col: Color = GLOVE_SKINS.get(equipped_glove, GLOVE_SKINS["default"])["palm"] if is_menu_agent else Color(0.12, 0.12, 0.14)

	if not char_mat_cache.has(team):
		char_mat_cache[team] = {
			"jacket": make_tex_mat(jacket_col, 0.22, 0.88, 0.0, 3.0, 1.0, "weave"),
			"pants": make_tex_mat(pants_col, 0.22, 0.90, 0.0, 3.0, 1.0, "weave"),
			"vest": make_tex_mat(vest_col, 0.22, 0.78, 0.08, 2.5),
			"boot": make_mat(boot_col, 1.0, 0.62),
			"skin": make_mat(skin_col, 1.0, 0.74),
			"glove": make_mat(glove_col, 1.0, 0.68),
			"gear": make_mat(gear_col, 1.0, 0.72)
		}
	var cmats: Dictionary = char_mat_cache[team]
	var mat_jacket: Material = cmats["jacket"]
	var mat_pants: Material = cmats["pants"]
	var mat_vest: Material = cmats["vest"]
	var mat_boot: Material = cmats["boot"]
	var mat_skin: Material = cmats["skin"]
	var mat_glove: Material = make_mat(glove_col, 1.0, 0.68) if is_menu_agent else cmats["glove"]
	var mat_gear: Material = cmats["gear"]

	# Articulated Legs (Thigh + Knee Pad + Shin + Tactical Boot)
	for i in 2:
		var lx: float = -0.13 if i == 0 else 0.13
		var leg_piv := Node3D.new()
		leg_piv.name = "LegL" if i == 0 else "LegR"
		leg_piv.position = Vector3(lx, -0.10, 0)
		parent.add_child(leg_piv)

		var thigh := MeshInstance3D.new()
		var thm := CapsuleMesh.new()
		thm.radius = 0.092; thm.height = 0.36
		thigh.mesh = thm; thigh.position = Vector3(0, -0.16, 0); thigh.material_override = mat_pants
		leg_piv.add_child(thigh)

		var shin := MeshInstance3D.new()
		var shm2 := CapsuleMesh.new()
		shm2.radius = 0.078; shm2.height = 0.34
		shin.mesh = shm2; shin.position = Vector3(0, -0.46, 0.01); shin.material_override = mat_pants
		leg_piv.add_child(shin)

		var knee := MeshInstance3D.new()
		var km := BoxMesh.new()
		km.size = Vector3(0.13, 0.12, 0.08)
		knee.mesh = km; knee.position = Vector3(0, -0.32, -0.075); knee.material_override = mat_vest
		leg_piv.add_child(knee)

		var boot := MeshInstance3D.new()
		var bm := BoxMesh.new()
		bm.size = Vector3(0.13, 0.12, 0.25)
		boot.mesh = bm; boot.position = Vector3(0, -0.66, -0.045); boot.material_override = mat_boot
		leg_piv.add_child(boot)

		if i == 1:
			var holster := MeshInstance3D.new()
			var hlm := BoxMesh.new(); hlm.size = Vector3(0.06, 0.16, 0.11)
			holster.mesh = hlm; holster.position = Vector3(0.09, -0.18, 0.0); holster.material_override = mat_vest
			leg_piv.add_child(holster)

	# CS2-style tactical torso: bulkier plate carrier, shoulders, pouches
	var torso := MeshInstance3D.new()
	var tm := CapsuleMesh.new()
	tm.radius = 0.23; tm.height = 0.58
	torso.name = "TorsoMesh"
	torso.mesh = tm; torso.scale = Vector3(1.18, 1.0, 0.78); torso.position = Vector3(0, 0.18, 0); torso.material_override = mat_jacket
	parent.add_child(torso)

	var vest := MeshInstance3D.new()
	var vm := BoxMesh.new()
	vm.size = Vector3(0.46, 0.42, 0.30)
	vest.mesh = vm; vest.position = Vector3(0, 0.24, 0.01); vest.material_override = mat_vest
	parent.add_child(vest)

	# Shoulder pads
	for sx in [-1.0, 1.0]:
		var shoulder := MeshInstance3D.new()
		var sm := BoxMesh.new(); sm.size = Vector3(0.14, 0.10, 0.18)
		shoulder.mesh = sm; shoulder.position = Vector3(sx * 0.28, 0.38, 0.0); shoulder.material_override = mat_vest
		parent.add_child(shoulder)
	# Collar / neck protection
	var collar := MeshInstance3D.new()
	var cm2 := BoxMesh.new(); cm2.size = Vector3(0.22, 0.08, 0.16)
	collar.mesh = cm2; collar.position = Vector3(0, 0.46, 0.02); collar.material_override = mat_jacket
	parent.add_child(collar)

	for px in [-0.11, 0.0, 0.11]:
		var pouch := MeshInstance3D.new()
		var pm2 := BoxMesh.new(); pm2.size = Vector3(0.08, 0.12, 0.05)
		pouch.mesh = pm2; pouch.position = Vector3(px, 0.15, -0.155); pouch.material_override = mat_gear
		parent.add_child(pouch)

	var belt := MeshInstance3D.new()
	var blm := BoxMesh.new(); blm.size = Vector3(0.44, 0.06, 0.29)
	belt.mesh = blm; belt.position = Vector3(0, -0.02, 0); belt.material_override = mat_boot
	parent.add_child(belt)

	for sx in [-0.24, 0.24]:
		var sh := MeshInstance3D.new()
		var shm := SphereMesh.new()
		shm.radius = 0.10; shm.height = 0.18
		sh.mesh = shm; sh.position = Vector3(sx, 0.39, 0); sh.material_override = mat_vest if not is_t else mat_jacket
		parent.add_child(sh)

	# Articulated Arms + Forearms + Tactical Gloves
	for i in 2:
		var ax: float = -0.27 if i == 0 else 0.27
		var arm_piv := Node3D.new()
		arm_piv.name = "ArmL" if i == 0 else "ArmR"
		arm_piv.position = Vector3(ax, 0.37, 0)
		parent.add_child(arm_piv)

		var uarm := MeshInstance3D.new()
		var uam := CapsuleMesh.new(); uam.radius = 0.092; uam.height = 0.28
		uarm.mesh = uam; uarm.position = Vector3(0, -0.12, -0.05); uarm.rotation_degrees = Vector3(28, 0, 0); uarm.material_override = mat_skin if is_t else mat_jacket
		arm_piv.add_child(uarm)

		var farm := MeshInstance3D.new()
		var fam := CapsuleMesh.new(); fam.radius = 0.078; fam.height = 0.24
		farm.mesh = fam; farm.position = Vector3(-0.04 if i == 1 else 0.04, -0.21, -0.18); farm.rotation_degrees = Vector3(76, 0, 0); farm.material_override = mat_skin if is_t else mat_jacket
		arm_piv.add_child(farm)

		var glove := MeshInstance3D.new()
		var glm := SphereMesh.new(); glm.radius = 0.062; glm.height = 0.11
		glove.mesh = glm; glove.position = Vector3(-0.06 if i == 1 else 0.06, -0.23, -0.30); glove.material_override = mat_glove
		arm_piv.add_child(glove)

	# Neck, Head, Balaclava / Helmet + NVG + Eyes
	var neck := MeshInstance3D.new()
	var nm := CylinderMesh.new()
	nm.top_radius = 0.072; nm.bottom_radius = 0.082; nm.height = 0.12
	neck.mesh = nm; neck.position = Vector3(0, 0.49, 0); neck.material_override = mat_skin
	parent.add_child(neck)

	var head_piv := Node3D.new()
	head_piv.name = "HeadPiv"
	head_piv.position = Vector3(0, 0.64, 0)
	parent.add_child(head_piv)

	var head := MeshInstance3D.new()
	var hm := SphereMesh.new()
	hm.radius = 0.148; hm.height = 0.30
	head.mesh = hm; head.position = Vector3(0, 0.02, 0.01); head.material_override = mat_skin
	head_piv.add_child(head)
	# Jaw / face volume
	var jaw := MeshInstance3D.new()
	var jm := BoxMesh.new(); jm.size = Vector3(0.16, 0.10, 0.14)
	jaw.mesh = jm; jaw.position = Vector3(0, -0.06, 0.04); jaw.material_override = mat_skin
	head_piv.add_child(jaw)

	if is_t:
		# CS2 T Agent: tan keffiyeh headwrap, face mask, diagonal ammo bandolier
		var wrap := MeshInstance3D.new()
		var wpm := SphereMesh.new(); wpm.radius = 0.168; wpm.height = 0.19
		wrap.mesh = wpm; wrap.position = Vector3(0, 0.06, 0.01); wrap.material_override = make_mat(Color(0.56, 0.44, 0.30), 1.0, 0.85)
		if not is_menu_agent: wrap.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		head_piv.add_child(wrap)
		var mask := MeshInstance3D.new()
		var mkm := CylinderMesh.new()
		mkm.top_radius = 0.162; mkm.bottom_radius = 0.172; mkm.height = 0.15
		mask.mesh = mkm; mask.position = Vector3(0, -0.065, 0); mask.material_override = make_mat(Color(0.52, 0.40, 0.26), 1.0, 0.88)
		if not is_menu_agent: mask.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		head_piv.add_child(mask)
		var bandolier := MeshInstance3D.new()
		var bdm := BoxMesh.new(); bdm.size = Vector3(0.065, 0.56, 0.31)
		bandolier.mesh = bdm; bandolier.position = Vector3(0, 0.20, 0); bandolier.rotation_degrees = Vector3(0, 0, 34)
		bandolier.material_override = make_mat(Color(0.42, 0.32, 0.18), 1.0, 0.55, 0.35)
		if not is_menu_agent: bandolier.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		parent.add_child(bandolier)
	else:
		# CS2 CT SAS Agent: tactical hood + gas mask with twin round goggles, snout, side filter canister & shoulder radio antenna
		var hood := MeshInstance3D.new()
		var hsm := SphereMesh.new(); hsm.radius = 0.178; hsm.height = 0.32
		hood.mesh = hsm; hood.position = Vector3(0, 0.02, 0); hood.material_override = mat_jacket
		if not is_menu_agent: hood.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		head_piv.add_child(hood)
		var resp := MeshInstance3D.new()
		var rpm := CylinderMesh.new(); rpm.top_radius = 0.158; rpm.bottom_radius = 0.166; rpm.height = 0.15
		resp.mesh = rpm; resp.position = Vector3(0, -0.06, -0.02); resp.material_override = make_mat(Color(0.10, 0.11, 0.13), 1.0, 0.55)
		if not is_menu_agent: resp.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		head_piv.add_child(resp)
		var snout := MeshInstance3D.new()
		var snm := CylinderMesh.new(); snm.top_radius = 0.042; snm.bottom_radius = 0.052; snm.height = 0.075
		snout.mesh = snm; snout.position = Vector3(0, -0.06, -0.175); snout.rotation_degrees = Vector3(90, 0, 0)
		snout.material_override = make_mat(Color(0.08, 0.09, 0.11), 1.0, 0.45, 0.3)
		if not is_menu_agent: snout.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		head_piv.add_child(snout)
		var canister := MeshInstance3D.new()
		var cnm := CylinderMesh.new(); cnm.top_radius = 0.046; cnm.bottom_radius = 0.046; cnm.height = 0.065
		canister.mesh = cnm; canister.position = Vector3(0.095, -0.075, -0.14); canister.rotation_degrees = Vector3(70, -35, 0)
		canister.material_override = make_mat(Color(0.14, 0.17, 0.22), 1.0, 0.45, 0.45)
		if not is_menu_agent: canister.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		head_piv.add_child(canister)
		for gx in [-0.058, 0.058]:
			var lens := MeshInstance3D.new()
			var lnm := CylinderMesh.new(); lnm.top_radius = 0.040; lnm.bottom_radius = 0.044; lnm.height = 0.032
			lens.mesh = lnm; lens.position = Vector3(gx, 0.028, -0.158); lens.rotation_degrees = Vector3(90, 0, 0)
			lens.material_override = make_mat(Color(0.06, 0.10, 0.12), 1.0, 0.12, 0.85)
			if not is_menu_agent: lens.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			head_piv.add_child(lens)
		var ant := MeshInstance3D.new()
		var anm := CylinderMesh.new(); anm.top_radius = 0.005; anm.bottom_radius = 0.008; anm.height = 0.28
		ant.mesh = anm; ant.position = Vector3(-0.18, 0.56, 0.08); ant.material_override = mat_boot
		if not is_menu_agent: ant.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		parent.add_child(ant)

	# ---- extra agent detailing: headgear, backpack, chest rig, boot soles ----
	var no_shadow: bool = not is_menu_agent
	if not is_t:
		var helmet := MeshInstance3D.new()
		var hlm2 := SphereMesh.new(); hlm2.radius = 0.192; hlm2.height = 0.20
		helmet.mesh = hlm2; helmet.position = Vector3(0, 0.10, 0.01); helmet.material_override = mat_vest
		if no_shadow: helmet.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		head_piv.add_child(helmet)
		var nvg := MeshInstance3D.new()
		var nvgm := BoxMesh.new(); nvgm.size = Vector3(0.07, 0.05, 0.06)
		nvg.mesh = nvgm; nvg.position = Vector3(0, 0.15, -0.17); nvg.material_override = make_mat(Color(0.08, 0.09, 0.10), 1.0, 0.4, 0.5)
		if no_shadow: nvg.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		head_piv.add_child(nvg)
		for hx in [-0.17, 0.17]:
			var rail := MeshInstance3D.new()
			var rlm := BoxMesh.new(); rlm.size = Vector3(0.02, 0.05, 0.16)
			rail.mesh = rlm; rail.position = Vector3(hx, 0.07, -0.02); rail.material_override = make_mat(Color(0.10, 0.11, 0.12), 1.0, 0.45, 0.4)
			if no_shadow: rail.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			head_piv.add_child(rail)
		var pack := MeshInstance3D.new()
		var pkm := BoxMesh.new(); pkm.size = Vector3(0.34, 0.40, 0.14)
		pack.mesh = pkm; pack.position = Vector3(0, 0.22, 0.24); pack.material_override = mat_vest
		if no_shadow: pack.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		parent.add_child(pack)
		var radio := MeshInstance3D.new()
		var rdm := BoxMesh.new(); rdm.size = Vector3(0.07, 0.10, 0.04)
		radio.mesh = rdm; radio.position = Vector3(-0.20, 0.36, -0.15); radio.material_override = make_mat(Color(0.08, 0.09, 0.10), 1.0, 0.5, 0.4)
		if no_shadow: radio.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		parent.add_child(radio)
	else:
		var goggles := MeshInstance3D.new()
		var ggm := BoxMesh.new(); ggm.size = Vector3(0.22, 0.05, 0.05)
		goggles.mesh = ggm; goggles.position = Vector3(0, 0.12, -0.15); goggles.rotation_degrees = Vector3(-12, 0, 0)
		goggles.material_override = make_mat(Color(0.10, 0.14, 0.16), 1.0, 0.15, 0.6)
		if no_shadow: goggles.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		head_piv.add_child(goggles)
		var satchel := MeshInstance3D.new()
		var sm2 := BoxMesh.new(); sm2.size = Vector3(0.28, 0.30, 0.12)
		satchel.mesh = sm2; satchel.position = Vector3(0.0, 0.18, 0.21); satchel.material_override = make_mat(Color(0.34, 0.28, 0.18), 1.0, 0.85)
		if no_shadow: satchel.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		parent.add_child(satchel)
		for sx2 in [-0.16, 0.16]:
			var ammo := MeshInstance3D.new()
			var amm := BoxMesh.new(); amm.size = Vector3(0.07, 0.12, 0.05)
			ammo.mesh = amm; ammo.position = Vector3(sx2, 0.08, -0.17); ammo.material_override = mat_gear
			if no_shadow: ammo.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			parent.add_child(ammo)
	# chest plate trim line + belt buckle
	var plate := MeshInstance3D.new()
	var plm := BoxMesh.new(); plm.size = Vector3(0.30, 0.20, 0.03)
	plate.mesh = plm; plate.position = Vector3(0, 0.27, -0.165); plate.material_override = make_mat(vest_col.lightened(0.10), 1.0, 0.5, 0.25)
	if no_shadow: plate.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	parent.add_child(plate)
	var buckle := MeshInstance3D.new()
	var bkm := BoxMesh.new(); bkm.size = Vector3(0.05, 0.04, 0.02)
	buckle.mesh = bkm; buckle.position = Vector3(0, -0.02, -0.152); buckle.material_override = make_mat(Color(0.62, 0.62, 0.66), 1.0, 0.3, 0.9)
	if no_shadow: buckle.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	parent.add_child(buckle)

	# Visible Facial Features on -Z front
	var mat_eye_w := make_mat(Color(0.96, 0.96, 0.98), 1.0, 0.3)
	var mat_pupil := make_mat(Color(0.06, 0.06, 0.08), 1.0, 0.2)
	for ex in [-0.052, 0.052]:
		var eye := MeshInstance3D.new()
		var em := SphereMesh.new(); em.radius = 0.022; em.height = 0.040
		eye.mesh = em; eye.position = Vector3(ex, 0.02, -0.142); eye.material_override = mat_eye_w
		head_piv.add_child(eye)
		var pup := MeshInstance3D.new()
		var pm := SphereMesh.new(); pm.radius = 0.012; pm.height = 0.022
		pup.mesh = pm; pup.position = Vector3(ex, 0.02, -0.160); pup.material_override = mat_pupil
		head_piv.add_child(pup)

	# Prominent Weapon Holder in bot's hands pointing straight along -Z look direction
	var wh := Node3D.new()
	wh.name = "WeaponHolder"
	wh.position = Vector3(0.18, 0.18, -0.44)
	wh.scale = Vector3(1.25, 1.25, 1.25)
	parent.add_child(wh)

func update_bot_weapon_mesh(bot: Dictionary) -> void:
	var body: CharacterBody3D = bot["node"]
	if body == null:
		return
	var wh: Node3D = body.get_node_or_null("WeaponHolder")
	if wh == null:
		return
	for c in wh.get_children():
		c.queue_free()
	var wid: String = str(get_active_weapon(bot)["id"])
	var dark := Color(0.13, 0.14, 0.16)
	var metal_c := Color(0.24, 0.26, 0.30)
	if wid in ["glock", "usps", "p2000", "p250", "deagle", "fiveseven", "tec9", "cz75", "dualies"]:
		add_gun_part(wh, Vector3(0.04, 0.05, 0.22), Vector3(0, 0, -0.02), Color(0.7, 0.72, 0.76) if wid == "deagle" else dark, 0.6)
		add_gun_part(wh, Vector3(0.035, 0.09, 0.05), Vector3(0, -0.05, 0.04), dark, 0.3)
	elif wid in ["awp", "ssg08", "scar20", "g3sg1"]:
		var sc_c: Color = Color(0.18, 0.36, 0.20) if wid == "awp" else (Color(0.65, 0.55, 0.40) if wid == "scar20" else Color(0.28, 0.34, 0.42))
		add_gun_part(wh, Vector3(0.06, 0.08, 0.58), Vector3(0, 0, -0.05), sc_c, 0.3)
		add_gun_cyl(wh, 0.015, 0.45, Vector3(0, 0.02, -0.45), metal_c, 0.7)
		add_gun_cyl(wh, 0.024, 0.24, Vector3(0, 0.07, -0.05), dark, 0.5)
	elif wid in ["knife", "butterfly", "bayonet", "karambit", "talon", "ursus", "skeleton", "huntsman"]:
		add_gun_part(wh, Vector3(0.015, 0.045, 0.22), Vector3(0, 0, -0.06), Color(0.75, 0.78, 0.82), 0.85)
	elif wid == "negev":
		add_gun_part(wh, Vector3(0.07, 0.09, 0.56), Vector3(0, 0, -0.06), dark, 0.5)
		add_gun_part(wh, Vector3(0.10, 0.11, 0.13), Vector3(0, -0.08, -0.06), Color(0.22, 0.30, 0.20), 0.3)
		add_gun_cyl(wh, 0.016, 0.36, Vector3(0, 0.015, -0.46), metal_c, 0.8)
	else:
		var body_col := Color(0.48, 0.28, 0.12) if wid == "ak47" else dark
		add_gun_part(wh, Vector3(0.055, 0.08, 0.48), Vector3(0, 0, -0.04), body_col, 0.4)
		add_gun_cyl(wh, 0.013, 0.30, Vector3(0, 0.015, -0.38), metal_c, 0.7)
		add_gun_part(wh, Vector3(0.036, 0.12, 0.05), Vector3(0, -0.08, -0.08), dark, 0.4)
		add_gun_part(wh, Vector3(0.038, 0.15, 0.06), Vector3(0, -0.09, -0.05), dark, 0.4, Vector3(-14, 0, 0))
		add_gun_cyl(wh, 0.015, 0.32, Vector3(0, 0.01, -0.38), metal_c, 0.65)

func build_c4_model() -> MeshInstance3D:
	var root := MeshInstance3D.new()
	var brick := BoxMesh.new()
	brick.size = Vector3(0.36, 0.12, 0.24)
	root.mesh = brick
	root.material_override = make_tex_mat(Color(0.34, 0.36, 0.26), 0.25, 0.85, 0.0, 2.0)

	var pad := MeshInstance3D.new()
	var pm := BoxMesh.new()
	pm.size = Vector3(0.18, 0.03, 0.16)
	pad.mesh = pm; pad.position = Vector3(-0.04, 0.065, 0.0)
	pad.material_override = make_mat(Color(0.14, 0.15, 0.17), 1.0, 0.5)
	root.add_child(pad)

	var scr := MeshInstance3D.new()
	var sm := BoxMesh.new()
	sm.size = Vector3(0.12, 0.015, 0.05)
	scr.mesh = sm; scr.position = Vector3(-0.04, 0.082, -0.045)
	var scr_m := make_mat(Color(0.15, 0.65, 0.25), 1.0, 0.2)
	scr_m.emission_enabled = true; scr_m.emission = Color(0.15, 0.7, 0.25); scr_m.emission_energy_multiplier = 1.2
	scr.material_override = scr_m
	root.add_child(scr)

	var wire_r := MeshInstance3D.new()
	var wrm := CylinderMesh.new()
	wrm.top_radius = 0.01; wrm.bottom_radius = 0.01; wrm.height = 0.20
	wire_r.mesh = wrm; wire_r.rotation_degrees = Vector3(0, 0, 90); wire_r.position = Vector3(0.08, 0.065, 0.04)
	wire_r.material_override = make_mat(Color(0.85, 0.15, 0.15))
	root.add_child(wire_r)

	bomb_led_mesh = MeshInstance3D.new()
	var lm := SphereMesh.new()
	lm.radius = 0.025; lm.height = 0.05
	bomb_led_mesh.mesh = lm; bomb_led_mesh.position = Vector3(0.11, 0.075, -0.06)
	var lmat := make_mat(Color(1.0, 0.1, 0.1))
	lmat.emission_enabled = true; lmat.emission = Color(1.0, 0.1, 0.1); lmat.emission_energy_multiplier = 3.0
	bomb_led_mesh.material_override = lmat
	root.add_child(bomb_led_mesh)
	return root

var _gun_detail_tex: Dictionary = {}
var _gun_mat_cache: Dictionary = {}

func _gun_detail(kind: String) -> ImageTexture:
	if _gun_detail_tex.has(kind):
		return _gun_detail_tex[kind]
	var sz: int = 48
	var noise := FastNoiseLite.new()
	noise.seed = 991
	noise.frequency = 0.22
	var img := Image.create(sz, sz, false, Image.FORMAT_RGBA8)
	for y in sz:
		for x in sz:
			var v: float = 0.88
			if kind == "steel":
				# brushed along X + micro scratches
				var n1: float = noise.get_noise_2d(float(x) * 0.12, float(y) * 2.4)
				v = 0.86 + n1 * 0.10
				if ((x * 92821 + y * 68917) & 255) < 5:
					v -= 0.10
			elif kind == "wood":
				var n2: float = noise.get_noise_2d(float(x) * 0.35, float(y) * 3.0)
				v = 0.84 + sin(float(y) * 0.9 + n2 * 4.0) * 0.07 + n2 * 0.05
			elif kind == "cloth":
				v = 0.86 + (0.05 if ((x / 3 + y / 3) & 1) == 0 else -0.03)
			else:
				# polymer: fine stipple
				var st: int = ((x * 73856093) ^ (y * 19349663)) & 255
				v = 0.90 + (0.05 if st > 235 else (-0.05 if st < 20 else 0.0))
			img.set_pixel(x, y, Color(v, v, v, 1.0))
	var tx := ImageTexture.create_from_image(img)
	_gun_detail_tex[kind] = tx
	return tx

func make_gun_mat(col: Color, rough: float, metal: float) -> StandardMaterial3D:
	var key: String = "%d_%d_%d_%d_%d_%s" % [int(col.r * 255.0), int(col.g * 255.0), int(col.b * 255.0), int(rough * 100.0), int(metal * 100.0), graphics_quality]
	if _gun_mat_cache.has(key):
		return _gun_mat_cache[key]
	var m := StandardMaterial3D.new()
	m.albedo_color = col
	m.roughness = rough
	m.metallic = metal
	if graphics_quality != "low":
		var kind: String = "poly"
		if metal > 0.55:
			kind = "steel"
		elif col.r > col.g * 1.2 and col.g > col.b * 1.15 and metal < 0.35:
			kind = "wood"
		elif metal < 0.2 and col.r < 0.5 and col.g < 0.5:
			kind = "cloth"
		m.albedo_texture = _gun_detail(kind)
		m.uv1_triplanar = true
		m.uv1_scale = Vector3(14.0, 14.0, 14.0)
		m.texture_filter = BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		if metal > 0.4:
			m.metallic_specular = 0.7
	_gun_mat_cache[key] = m
	return m

func add_gun_part(parent: Node3D, sz: Vector3, pos: Vector3, col: Color, metal: float = 0.2, rot_deg: Vector3 = Vector3.ZERO) -> void:
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = sz
	mi.mesh = bm
	mi.position = pos
	mi.rotation_degrees = rot_deg
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mi.material_override = make_gun_mat(col, 0.38 if metal > 0.4 else 0.72, metal)
	parent.add_child(mi)

func add_gun_cyl(parent: Node3D, r: float, h: float, pos: Vector3, col: Color, metal: float = 0.6, rot_deg: Vector3 = Vector3(90, 0, 0), r_bot: float = -1.0) -> void:
	var mi := MeshInstance3D.new()
	var cm := CylinderMesh.new()
	cm.top_radius = r
	cm.bottom_radius = r if r_bot < 0.0 else r_bot
	cm.height = h
	cm.radial_segments = 10 if graphics_quality == "low" else 14
	mi.mesh = cm
	mi.position = pos
	mi.rotation_degrees = rot_deg
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mi.material_override = make_gun_mat(col, 0.34 if metal > 0.4 else 0.68, metal)
	parent.add_child(mi)

func add_gun_sphere(parent: Node3D, r: float, pos: Vector3, col: Color, metal: float = 0.3) -> void:
	var mi := MeshInstance3D.new()
	var sm := SphereMesh.new()
	sm.radius = r
	sm.height = r * 2.0
	sm.radial_segments = 8 if graphics_quality == "low" else 12
	sm.rings = 6 if graphics_quality == "low" else 8
	mi.mesh = sm
	mi.position = pos
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mi.material_override = make_mat(col, 1.0, 0.5, metal)
	parent.add_child(mi)

func add_hand_fingers(parent: Node3D, palm_pos: Vector3, is_right: bool, finger_col: Color, pose: String = "rifle") -> void:
	# Realistic glove fingers: proximal / middle / distal segments + thumb with proper curl per pose
	var side_s: float = -1.0 if is_right else 1.0
	var tip_col: Color = finger_col.darkened(0.18)
	var pad_col: Color = finger_col.darkened(0.28)
	var armor_col: Color = finger_col.lightened(0.08)
	var is_k_pose: bool = pose in ["karambit", "talon", "butterfly", "m9", "ursus", "skeleton", "huntsman"]
	# Thumb first (more anatomical)
	var th_piv := Node3D.new()
	th_piv.name = ("R" if is_right else "L") + "Thumb"
	if is_k_pose:
		th_piv.position = palm_pos + Vector3(side_s * 0.018, -0.004, -0.038)
		th_piv.rotation_degrees = Vector3(12, side_s * -35, side_s * 55)
	elif pose == "pistol":
		th_piv.position = palm_pos + Vector3(side_s * 0.020, 0.002, -0.034)
		th_piv.rotation_degrees = Vector3(8, side_s * -28, side_s * 48)
	elif pose == "knife_offhand":
		th_piv.position = palm_pos + Vector3(side_s * 0.016, 0.0, -0.032)
		th_piv.rotation_degrees = Vector3(6, side_s * -20, side_s * 40)
	else:
		th_piv.position = palm_pos + Vector3(side_s * 0.022, 0.004, -0.036)
		th_piv.rotation_degrees = Vector3(10, side_s * -30, side_s * 50)
	th_piv.set_meta("rest_rot", th_piv.rotation_degrees)
	th_piv.set_meta("rest_pos", th_piv.position)
	parent.add_child(th_piv)
	add_gun_cyl(th_piv, 0.011, 0.026, Vector3(0, 0, 0.012), finger_col, 0.22, Vector3(90, 0, 0))
	var th_mid := Node3D.new()
	th_mid.name = th_piv.name + "Mid"
	th_mid.position = Vector3(0, 0, 0.026)
	th_mid.rotation_degrees = Vector3(18, 0, side_s * 12)
	th_piv.add_child(th_mid)
	add_gun_cyl(th_mid, 0.010, 0.020, Vector3(0, 0, 0.010), finger_col.darkened(0.06), 0.22, Vector3(90, 0, 0))
	add_gun_cyl(th_mid, 0.0085, 0.016, Vector3(0, 0, 0.028), tip_col, 0.18, Vector3(90, 0, 0))
	# Soft pad under thumb tip
	add_gun_part(th_mid, Vector3(0.014, 0.008, 0.012), Vector3(side_s * -0.002, -0.006, 0.030), pad_col, 0.05)

	for fi in 4:
		var z_off: float = -0.028 + float(fi) * 0.019
		var len_scale: float = 0.92 if fi == 0 else (1.05 if fi == 1 else (1.00 if fi == 2 else 0.82))
		var f_len: float = 0.030 * len_scale
		var m_len: float = 0.024 * len_scale
		var d_len: float = 0.020 * len_scale
		var f_rad: float = 0.0105
		var m_rad: float = 0.0095
		var d_rad: float = 0.0085
		var f_pos: Vector3 = palm_pos + Vector3(side_s * 0.004, 0.016, z_off)
		var f_rot := Vector3(0, 0, 52 if is_right else -52)
		var m_rot := Vector3(0, 0, 30 if is_right else -30)
		var d_rot := Vector3(0, 0, 28 if is_right else -28)
		if is_right and (pose == "rifle" or pose == "pistol") and fi == 0:
			# Index along trigger / rail
			f_pos = palm_pos + Vector3(side_s * 0.004, 0.018, -0.034)
			f_rot = Vector3(48, side_s * 10, 8)
			m_rot = Vector3(22, 0, 0)
			d_rot = Vector3(24, 0, 0)
			f_len = 0.032; m_len = 0.024; d_len = 0.020
		elif is_right and pose == "talon" and fi == 0:
			f_pos = palm_pos + Vector3(side_s * 0.003, 0.018, -0.026)
			f_rot = Vector3(12, 8, 50)
			m_rot = Vector3(0, 0, 26)
			d_rot = Vector3(0, 0, 28)
		elif is_k_pose:
			# Closed fist around knife handle
			f_pos = palm_pos + Vector3(side_s * 0.003, 0.012, z_off * 0.90)
			f_rot = Vector3(6, 0, 72 if is_right else -72)
			m_rot = Vector3(0, 0, 34 if is_right else -34)
			d_rot = Vector3(0, 0, 30 if is_right else -30)
			f_len = 0.026 * len_scale; m_len = 0.020 * len_scale; d_len = 0.017 * len_scale
		elif pose == "knife_offhand":
			f_pos = palm_pos + Vector3(side_s * 0.005, 0.016, z_off)
			f_rot = Vector3(4.0 * float(fi), 0, -(38.0 + float(fi) * 5.0))
			m_rot = Vector3(0, 0, -(28.0 + float(fi) * 3.0))
			d_rot = Vector3(0, 0, -24.0)
		elif pose == "pistol" and not is_right:
			f_pos = palm_pos + Vector3(0.004, 0.018, z_off + 0.004)
			f_rot = Vector3(14, 20, -64)
			m_rot = Vector3(0, 0, -26)
			d_rot = Vector3(0, 0, -24)
		var f_piv := Node3D.new()
		f_piv.name = ("R" if is_right else "L") + "Finger%d" % fi
		f_piv.position = f_pos
		f_piv.rotation_degrees = f_rot
		f_piv.set_meta("rest_rot", f_rot)
		f_piv.set_meta("rest_pos", f_pos)
		parent.add_child(f_piv)
		# Proximal
		add_gun_cyl(f_piv, f_rad, f_len, Vector3(0, 0, f_len * 0.5), finger_col, 0.20, Vector3(90, 0, 0))
		add_gun_part(f_piv, Vector3(f_rad * 1.6, f_rad * 0.55, f_len * 0.55), Vector3(side_s * -0.002, -f_rad * 0.55, f_len * 0.35), armor_col, 0.15)
		var m_node := Node3D.new()
		m_node.name = f_piv.name + "Mid"
		m_node.position = Vector3(0, 0, f_len)
		m_node.rotation_degrees = m_rot
		m_node.set_meta("rest_rot", m_rot)
		f_piv.add_child(m_node)
		add_gun_cyl(m_node, m_rad, m_len, Vector3(0, 0, m_len * 0.5), finger_col.darkened(0.05), 0.20, Vector3(90, 0, 0))
		var d_node := Node3D.new()
		d_node.name = f_piv.name + "Tip"
		d_node.position = Vector3(0, 0, m_len)
		d_node.rotation_degrees = d_rot
		d_node.set_meta("rest_rot", d_rot)
		m_node.add_child(d_node)
		add_gun_cyl(d_node, d_rad, d_len, Vector3(0, 0, d_len * 0.5), tip_col, 0.18, Vector3(90, 0, 0))
		# Fingertip pad
		add_gun_part(d_node, Vector3(d_rad * 1.7, d_rad * 0.7, d_len * 0.45), Vector3(0, -d_rad * 0.45, d_len * 0.55), pad_col, 0.05)

func _add_arm_chain(forearm: Node3D, is_right: bool, sleeve_c: Color, skin_c: Color, cuff_c: Color, is_k_pose: bool) -> void:
	# Tapered forearm: glove cuff -> exposed wrist strap -> rolled sleeve -> loose upper sleeve
	var side: float = 1.0 if is_right else -1.0
	var sleeve_dark: Color = sleeve_c.darkened(0.16)
	var sleeve_light: Color = sleeve_c.lightened(0.08)
	# glove cuff (padded, slightly flared)
	add_gun_cyl(forearm, 0.030, 0.034, Vector3(side * 0.002, 0.0, 0.016), cuff_c, 0.10, Vector3(90, 0, 0), 0.027)
	add_gun_cyl(forearm, 0.031, 0.008, Vector3(side * 0.002, 0.0, 0.034), cuff_c.darkened(0.25), 0.10, Vector3(90, 0, 0))
	# wrist strap with buckle
	add_gun_cyl(forearm, 0.027, 0.014, Vector3(side * 0.002, 0.0, 0.044), cuff_c.lightened(0.10), 0.35, Vector3(90, 0, 0))
	add_gun_part(forearm, Vector3(0.012, 0.006, 0.010), Vector3(side * 0.002, 0.027, 0.044), Color(0.62, 0.64, 0.68), 0.85)
	# sleeve: rolled cuff then widening tube
	add_gun_cyl(forearm, 0.036, 0.020, Vector3(side * 0.003, -0.001, 0.066), sleeve_light, 0.05, Vector3(90, 0, 0))
	add_gun_cyl(forearm, 0.040, 0.075, Vector3(side * 0.004, -0.002, 0.112), sleeve_c, 0.05, Vector3(90, 0, 0), 0.036)
	add_gun_cyl(forearm, 0.046, 0.090, Vector3(side * 0.006, -0.004, 0.194), sleeve_dark, 0.05, Vector3(90, 0, 0), 0.040)
	add_gun_cyl(forearm, 0.050, 0.070, Vector3(side * 0.008, -0.006, 0.274), sleeve_c.darkened(0.08), 0.05, Vector3(90, 0, 0), 0.046)
	# fabric folds / seam on top
	add_gun_part(forearm, Vector3(0.006, 0.006, 0.150), Vector3(side * 0.004, 0.040, 0.150), sleeve_light, 0.03)
	add_gun_part(forearm, Vector3(0.050, 0.008, 0.008), Vector3(side * 0.005, 0.030, 0.138), sleeve_dark, 0.03, Vector3(0, 0, 8.0 * side))
	add_gun_part(forearm, Vector3(0.056, 0.008, 0.008), Vector3(side * 0.006, 0.034, 0.210), sleeve_dark, 0.03, Vector3(0, 0, -10.0 * side))

func _build_glove_hand(hand: Node3D, is_right: bool, glove_c: Color, knuckle_c: Color, pose: String) -> void:
	var side: float = 1.0 if is_right else -1.0
	var seam: Color = glove_c.darkened(0.22)
	var pad: Color = glove_c.darkened(0.12)
	# palm body (slightly wedge shaped: wider at the knuckles)
	add_gun_part(hand, Vector3(0.050, 0.050, 0.060), Vector3(side * 0.008, -0.004, 0.012), glove_c, 0.12)
	add_gun_part(hand, Vector3(0.056, 0.046, 0.034), Vector3(side * 0.010, -0.002, -0.020), glove_c.lightened(0.03), 0.12)
	# thenar / hypothenar pads
	add_gun_part(hand, Vector3(0.026, 0.030, 0.048), Vector3(side * -0.008, -0.022, 0.006), pad, 0.08)
	add_gun_part(hand, Vector3(0.020, 0.028, 0.044), Vector3(side * 0.030, -0.020, 0.012), pad, 0.08)
	# back of hand plate + knuckle guard
	add_gun_part(hand, Vector3(0.046, 0.010, 0.066), Vector3(side * 0.008, 0.024, 0.008), knuckle_c, 0.30)
	add_gun_part(hand, Vector3(0.054, 0.012, 0.014), Vector3(side * 0.010, 0.026, -0.030), knuckle_c.lightened(0.08), 0.35)
	for ki in 4:
		add_gun_cyl(hand, 0.0085, 0.012, Vector3(side * 0.010 + float(ki - 1) * 0.0, 0.028, -0.036 + float(ki) * 0.0), knuckle_c.lightened(0.12), 0.40, Vector3(0, 0, 90))
	# seams
	add_gun_part(hand, Vector3(0.003, 0.052, 0.070), Vector3(side * 0.020, 0.0, 0.008), seam, 0.05)
	add_gun_part(hand, Vector3(0.052, 0.003, 0.003), Vector3(side * 0.008, 0.019, 0.026), seam, 0.05)
	# wrist
	add_gun_cyl(hand, 0.027, 0.032, Vector3(side * 0.003, -0.002, 0.052), glove_c.darkened(0.14), 0.10, Vector3(90, 0, 0), 0.026)
	add_hand_fingers(hand, Vector3(0.0, -0.002, 0.0), is_right, knuckle_c, pose)

func add_fps_arms(parent: Node3D, two_handed: bool, r_palm: Vector3, l_palm: Vector3, r_pose: String = "rifle", l_pose: String = "rifle", r_rot: Vector3 = Vector3.ZERO, l_rot: Vector3 = Vector3.ZERO) -> void:
	var sleeve_c := Color(0.42, 0.32, 0.22) if player_team == "T" else Color(0.16, 0.24, 0.34)
	var skin_c := Color(0.76, 0.60, 0.48)
	var gsk: Dictionary = GLOVE_SKINS.get(equipped_glove, GLOVE_SKINS["default"])
	var glove_c: Color = gsk["palm"]
	var knuckle_c: Color = gsk["knuckle"]
	var cuff_c: Color = gsk["cuff"]
	var is_k_pose: bool = r_pose in ["karambit", "talon", "butterfly", "m9", "ursus", "skeleton", "huntsman"]

	# ArmRight = whole arm root at palm anchor
	var arm_r := Node3D.new()
	arm_r.name = "ArmRight"
	arm_r.position = r_palm
	arm_r.rotation_degrees = r_rot
	arm_r.set_meta("rest_pos", r_palm)
	arm_r.set_meta("rest_rot", r_rot)
	parent.add_child(arm_r)

	# Hand pivot (wrist flexion / palm motion)
	var hand_r := Node3D.new()
	hand_r.name = "HandR"
	hand_r.position = Vector3.ZERO
	hand_r.rotation_degrees = Vector3.ZERO
	hand_r.set_meta("rest_rot", Vector3.ZERO)
	arm_r.add_child(hand_r)
	_build_glove_hand(hand_r, true, glove_c, knuckle_c, r_pose)

	# Forearm pivot behind wrist (extends +Z toward body)
	var forearm_r := Node3D.new()
	forearm_r.name = "ForearmR"
	forearm_r.position = Vector3(0.0, 0.0, 0.052)
	forearm_r.rotation_degrees = Vector3.ZERO
	forearm_r.set_meta("rest_rot", Vector3.ZERO)
	arm_r.add_child(forearm_r)
	_add_arm_chain(forearm_r, true, sleeve_c, skin_c, cuff_c, is_k_pose)

	if two_handed:
		var arm_l := Node3D.new()
		arm_l.name = "ArmLeft"
		arm_l.position = l_palm
		arm_l.rotation_degrees = l_rot
		arm_l.set_meta("rest_pos", l_palm)
		arm_l.set_meta("rest_rot", l_rot)
		parent.add_child(arm_l)

		var hand_l := Node3D.new()
		hand_l.name = "HandL"
		hand_l.position = Vector3.ZERO
		hand_l.rotation_degrees = Vector3.ZERO
		hand_l.set_meta("rest_rot", Vector3.ZERO)
		arm_l.add_child(hand_l)
		_build_glove_hand(hand_l, false, glove_c, knuckle_c, l_pose)

		var forearm_l := Node3D.new()
		forearm_l.name = "ForearmL"
		forearm_l.position = Vector3(0.0, 0.0, 0.052)
		forearm_l.rotation_degrees = Vector3.ZERO
		forearm_l.set_meta("rest_rot", Vector3.ZERO)
		arm_l.add_child(forearm_l)
		_add_arm_chain(forearm_l, false, sleeve_c, skin_c, cuff_c, is_k_pose)

func build_c4_hand_model() -> void:
	if gun_pivot == null:
		return
	_clear_pivot()
	muzzle_flash_mesh = null
	add_fps_arms(gun_pivot, true, Vector3(0.05, -0.05, 0.01), Vector3(-0.08, -0.04, -0.08))
	var c4 := build_c4_model()
	c4.scale = Vector3(0.65, 0.65, 0.65)
	c4.position = Vector3(-0.02, -0.01, -0.13)
	c4.rotation_degrees = Vector3(38, 12, 0)
	gun_pivot.add_child(c4)

func _knife_node(name: String) -> Node3D:
	if gun_pivot == null:
		return null
	var n: Node3D = gun_pivot.get_node_or_null(name)
	if n != null:
		return n
	var ar: Node3D = gun_pivot.get_node_or_null("ArmRight/HandR/" + name)
	return ar

func _rack_curve(d: float, a: float, b: float, c: float) -> float:
	# smooth pull-back from a..b, spring-loaded snap forward from b..c
	if d <= a or d >= c:
		return 0.0
	if d < b:
		var x: float = (d - a) / (b - a)
		return x * x * (3.0 - 2.0 * x)
	var y: float = (d - b) / (c - b)
	return pow(1.0 - y, 2.2)

func _kf(t: float, k: Array) -> float:
	# smooth keyframe sampler: k = [[time, value], ...]
	if t <= float(k[0][0]):
		return float(k[0][1])
	for i in range(1, k.size()):
		if t <= float(k[i][0]):
			var t0: float = float(k[i - 1][0])
			var t1: float = float(k[i][0])
			var u: float = clampf((t - t0) / maxf(0.0001, t1 - t0), 0.0, 1.0)
			u = u * u * (3.0 - 2.0 * u)
			return lerpf(float(k[i - 1][1]), float(k[i][1]), u)
	return float(k[k.size() - 1][1])

func _smooth01(x: float) -> float:
	var t: float = clampf(x, 0.0, 1.0)
	return t * t * t * (t * (t * 6.0 - 15.0) + 10.0)

func _draw_cock_anim(wid: String, d: float, bolt: Node3D, arm_l: Node3D, arm_r: Node3D) -> void:
	# Per-weapon charging / racking motion played while the weapon is being drawn.
	if wid.begins_with("gren_"):
		return
	var kind: String = "rifle"
	if wid in ["glock", "usps", "p2000", "p250", "fiveseven", "tec9", "cz75", "deagle"]:
		kind = "pistol"
	elif wid == "dualies":
		kind = "dual"
	elif wid in ["nova", "sawedoff", "mag7", "xm1014"]:
		kind = "pump"
	elif wid in ["awp", "ssg08"]:
		kind = "bolt"
	elif wid == "negev":
		kind = "cover"
	elif wid in ["mp9", "mac10", "mp7", "mp5sd", "p90"]:
		kind = "smg"
	elif wid in ["scar20", "g3sg1"]:
		kind = "rifle"

	var pull: float = 0.0
	var travel: float = 0.06
	var grab_off := Vector3(-0.016, -0.004, 0.02)
	var reach: float = _smooth01((d - 0.10) / 0.16) * (1.0 - _smooth01((d - 0.74) / 0.20))
	var bolt_rot: float = 0.0

	match kind:
		"pistol":
			pull = _rack_curve(d, 0.28, 0.46, 0.60)
			travel = 0.050 if wid != "deagle" else 0.058
			grab_off = Vector3(-0.022, 0.026, 0.028)
		"smg":
			pull = _rack_curve(d, 0.26, 0.48, 0.62)
			travel = 0.050
			grab_off = Vector3(-0.020, 0.018, 0.030)
		"rifle":
			pull = _rack_curve(d, 0.26, 0.50, 0.66)
			travel = 0.070
			grab_off = Vector3(-0.018, 0.024, 0.040)
		"pump":
			# forward grip slides back and forth twice-ish: pull back, push forward
			var a: float = _rack_curve(d, 0.22, 0.44, 0.52)
			var b: float = _smooth01((d - 0.44) / 0.14) * (1.0 - _smooth01((d - 0.58) / 0.14))
			pull = maxf(a, 0.0)
			travel = 0.085
			grab_off = Vector3(-0.012, -0.012, 0.0)
			pull = pull - 0.0 * b
		"bolt":
			# lift handle, pull back, push forward, lock down (4 stages)
			var lift: float = _smooth01((d - 0.20) / 0.10) * (1.0 - _smooth01((d - 0.74) / 0.08))
			var back: float = _smooth01((d - 0.30) / 0.14) * (1.0 - _smooth01((d - 0.52) / 0.14))
			pull = back
			bolt_rot = 58.0 * lift
			travel = 0.075
			grab_off = Vector3(0.0, 0.012, 0.01)
		"cover":
			pull = _smooth01((d - 0.24) / 0.20) * (1.0 - _smooth01((d - 0.52) / 0.16))
			travel = 0.0
			bolt_rot = -70.0 * pull
			grab_off = Vector3(-0.014, 0.034, -0.02)
		"dual":
			pass

	# --- dual berettas: alternate slides
	if kind == "dual":
		var pr: float = _rack_curve(d, 0.22, 0.38, 0.50)
		var pl: float = _rack_curve(d, 0.42, 0.58, 0.70)
		var dr: Node3D = gun_pivot.get_node_or_null("DualR")
		var dl: Node3D = gun_pivot.get_node_or_null("DualL")
		if dr != null:
			dr.position.z = 0.012 * pr
			dr.rotation_degrees.x = -6.0 * pr
			var bhr: Node3D = dr.get_node_or_null("BoltHandle")
			if bhr != null:
				bhr.position.z = 0.045 * pr
		if dl != null:
			dl.position.z = 0.012 * pl
			dl.rotation_degrees.x = -6.0 * pl
			var bhl: Node3D = dl.get_node_or_null("BoltHandleL")
			if bhl != null:
				bhl.position.z = 0.045 * pl
		return

	# --- moving part
	if bolt != null:
		if not bolt.has_meta("rest_z"):
			bolt.set_meta("rest_z", bolt.position.z)
		if not bolt.has_meta("rest_x"):
			bolt.set_meta("rest_x", bolt.rotation_degrees.x)
		var rz: float = float(bolt.get_meta("rest_z", 0.0))
		bolt.position.z = rz + travel * pull
		if kind == "bolt":
			bolt.rotation_degrees.z = bolt_rot
		elif kind == "cover":
			bolt.rotation_degrees.x = float(bolt.get_meta("rest_x", 0.0)) + bolt_rot
		else:
			bolt.rotation_degrees.z = 8.0 * pull

	# --- support (left) hand grabs the moving part
	if arm_l != null and kind != "bolt":
		var rl: Vector3 = arm_l.get_meta("rest_pos", arm_l.position)
		var rrot_l: Vector3 = arm_l.get_meta("rest_rot", arm_l.rotation_degrees)
		var target: Vector3 = rl + Vector3(0.0, 0.03, 0.06)
		if bolt != null:
			var bz: float = float(bolt.get_meta("rest_z", bolt.position.z))
			target = Vector3(bolt.position.x, bolt.position.y, bz + travel * pull) + grab_off
		if kind == "pump":
			target = rl + Vector3(0.0, 0.0, travel * pull * 1.15)
		arm_l.position = rl.lerp(target, reach)
		arm_l.rotation_degrees = rrot_l.lerp(rrot_l + Vector3(10.0, 12.0, -14.0), reach)
		for fi in 4:
			var fn: Node3D = arm_l.get_node_or_null("HandL/LFinger%d" % fi)
			if fn != null:
				var base: Vector3 = fn.get_meta("rest_rot", fn.rotation_degrees)
				fn.rotation_degrees = base + Vector3(0, 0, -26.0 * reach)
	elif arm_l != null and kind == "bolt":
		# the left hand stays on the forend while the right hand works the bolt
		var rl2: Vector3 = arm_l.get_meta("rest_pos", arm_l.position)
		arm_l.position = rl2

	# --- right hand: bolt-action works the handle with the right hand
	if kind == "bolt" and arm_r != null:
		var rr: Vector3 = arm_r.get_meta("rest_pos", Vector3.ZERO)
		var bz2: float = float(bolt.get_meta("rest_z", 0.0)) if bolt != null else 0.0
		var tgt: Vector3 = Vector3(0.036, 0.022, bz2 + travel * pull + 0.01)
		var rr_w: float = _smooth01((d - 0.16) / 0.12) * (1.0 - _smooth01((d - 0.78) / 0.14))
		arm_r.position = rr.lerp(tgt, rr_w)
		arm_r.rotation_degrees = Vector3(14.0 * rr_w, -10.0 * rr_w, -18.0 * rr_w)


func _clear_pivot() -> void:
	# remove_child first: queue_free alone keeps the old node (and its name) in the tree
	# until end of frame, so new "ArmRight"/"M9Root"/... nodes got renamed (@Node3D@N)
	# and animations/lookups hit dead nodes -> knife vanished after re-equip.
	if gun_pivot == null:
		return
	for c in gun_pivot.get_children():
		gun_pivot.remove_child(c)
		c.queue_free()

func build_weapon_model(wid: String) -> void:

	if gun_pivot == null:
		return
	_clear_pivot()

	var skin_id: String = str(equipped_skins.get(wid, "default"))
	var sk: Dictionary = SKINS.get(skin_id, SKINS["default"])
	var main_c: Color = sk["main"].lightened(0.06)
	var acc_c: Color = sk["accent"].lightened(0.08)
	var met: float = clampf(float(sk["metal"]) + 0.12, 0.0, 1.0)
	var dark := Color(0.12, 0.13, 0.16)
	var metal_c := Color(0.26, 0.28, 0.32)
	var grip_c := Color(0.15, 0.15, 0.17)

	vm_idle_pos = Vector3(0.17, -0.14, -0.40)
	vm_idle_rot = Vector3.ZERO
	var is_two_hand: bool = true
	var r_palm := Vector3(0.0, -0.052, 0.072)
	var l_palm := Vector3(-0.05, -0.04, -0.18)
	var r_pose := "rifle"
	var l_pose := "rifle"
	var r_rot := Vector3.ZERO
	var l_rot := Vector3(12, 18, -22)
	if wid in ["knife", "butterfly", "bayonet", "karambit", "talon", "ursus", "skeleton", "huntsman"]:
		is_two_hand = false  # knives are one-handed: no left arm at all
		l_palm = Vector3(-0.34, -0.055, -0.035)
		l_pose = "knife_offhand"
		l_rot = Vector3(14, 26, 12)

	if wid == "dualies":
		vm_idle_pos = Vector3(0.12, -0.14, -0.38)
		r_palm = Vector3(0.004, -0.044, 0.040)
		l_palm = Vector3(-0.236, -0.044, 0.040)
		r_pose = "pistol"
		l_pose = "pistol"
		l_rot = Vector3(0, 0, 0)
	elif wid in ["glock", "usps", "p250", "deagle", "fiveseven", "tec9", "cz75"]:
		r_palm = Vector3(0.004, -0.044, 0.040)
		l_palm = Vector3(-0.010, -0.052, 0.042)
		r_pose = "pistol"
		l_pose = "pistol"
		l_rot = Vector3(8, 28, -14)
	elif wid == "karambit":
		# Reverse grip: top of palm visible, ring seated on thumb
		vm_idle_pos = Vector3(0.14, -0.11, -0.33)
		vm_idle_rot = Vector3(4.0, 38.0, -34.0)
		r_palm = Vector3(0.0, -0.004, 0.020)
		r_pose = "karambit"
		r_rot = Vector3(-18, 22, 26)
	elif wid == "talon":
		# Reverse grip: top of palm visible, ring seated on index finger
		vm_idle_pos = Vector3(0.14, -0.11, -0.33)
		vm_idle_rot = Vector3(6.0, 36.0, -30.0)
		r_palm = Vector3(0.0, -0.004, 0.020)
		r_pose = "talon"
		r_rot = Vector3(-18, 24, 26)
	elif wid == "butterfly":
		# Handle in palm (raised), blade forward
		vm_idle_pos = Vector3(0.15, -0.13, -0.34)
		vm_idle_rot = Vector3(4.0, 18.0, -12.0)
		r_palm = Vector3(0.0, 0.012, 0.028)
		r_pose = "butterfly"
		r_rot = Vector3(18, 18, 26)
	elif wid == "bayonet":
		vm_idle_pos = Vector3(0.15, -0.14, -0.34)
		vm_idle_rot = Vector3(2.0, 20.0, -8.0)
		r_palm = Vector3(0.004, 0.014, 0.030)
		r_pose = "m9"
		r_rot = Vector3(18, 20, 28)
	elif wid == "skeleton":
		vm_idle_pos = Vector3(0.14, -0.13, -0.34)
		vm_idle_rot = Vector3(2.0, 20.0, -8.0)
		r_palm = Vector3(0.0, 0.014, 0.028)
		r_pose = "skeleton"
		r_rot = Vector3(18, 20, 28)
	elif wid == "ursus":
		vm_idle_pos = Vector3(0.15, -0.14, -0.34)
		vm_idle_rot = Vector3(2.0, 20.0, -8.0)
		r_palm = Vector3(0.004, 0.014, 0.030)
		r_pose = "ursus"
		r_rot = Vector3(18, 20, 28)
	elif wid == "knife":
		vm_idle_pos = Vector3(0.15, -0.13, -0.35)
		vm_idle_rot = Vector3(2.0, 20.0, -8.0)
		r_palm = Vector3(0.004, 0.014, 0.030)
		r_pose = "m9"
		r_rot = Vector3(18, 20, 28)
	elif wid == "huntsman":
		vm_idle_pos = Vector3(0.15, -0.14, -0.33)
		vm_idle_rot = Vector3(2.0, 20.0, -8.0)
		r_palm = Vector3(0.004, 0.014, 0.028)
		r_pose = "huntsman"
		r_rot = Vector3(18, 20, 28)
	elif wid.begins_with("gren_"):
		r_palm = Vector3(0.012, -0.006, 0.020)
		l_palm = Vector3(-0.065, -0.028, -0.055)
		r_pose = "m9"
		l_pose = "pistol"
		l_rot = Vector3(18, 28, -16)
	elif wid in ["awp", "ssg08", "scar20", "g3sg1"]:
		l_palm = Vector3(-0.014, -0.016, -0.17)
	elif wid in ["aug", "famas", "sg553", "m4a4"]:
		l_palm = Vector3(-0.012, -0.024, -0.15)
	elif wid == "negev":
		l_palm = Vector3(-0.018, -0.034, -0.18)
	elif wid in ["nova", "sawedoff", "mag7", "xm1014"]:
		l_palm = Vector3(-0.012, -0.018, -0.20)
	elif wid in ["mp9", "mac10", "mp7", "mp5sd", "p90"]:
		l_palm = Vector3(-0.010, -0.030, -0.12)

	add_fps_arms(gun_pivot, is_two_hand, r_palm, l_palm, r_pose, l_pose, r_rot, l_rot)

	if wid == "ak47":
		# CS2 AK-47: wood stock, stamped receiver, gas tube, slant brake, banana mag
		var wood_c: Color = acc_c if skin_id != "default" else Color(0.52, 0.30, 0.14)
		var wood_d: Color = wood_c.darkened(0.18)
		# Stock
		add_gun_part(gun_pivot, Vector3(0.038, 0.072, 0.175), Vector3(0, -0.012, 0.195), wood_c, 0.12, Vector3(6, 0, 0))
		add_gun_part(gun_pivot, Vector3(0.042, 0.078, 0.018), Vector3(0, -0.018, 0.285), dark, 0.45)  # buttpad
		add_gun_part(gun_pivot, Vector3(0.028, 0.036, 0.055), Vector3(0, 0.010, 0.115), wood_d, 0.15)  # stock neck
		# Receiver
		add_gun_part(gun_pivot, Vector3(0.052, 0.062, 0.255), Vector3(0, 0.0, 0.0), main_c, met)
		add_gun_part(gun_pivot, Vector3(0.050, 0.018, 0.240), Vector3(0, 0.038, 0.0), main_c.darkened(0.08), met)  # top rail area
		add_gun_cyl(gun_pivot, 0.022, 0.200, Vector3(0, 0.034, -0.01), main_c.darkened(0.12), met)  # dust cover curve
		# Bolt / charging handle (right side)
		var bh := Node3D.new(); bh.name = "BoltHandle"; bh.position = Vector3(0.028, 0.016, -0.02); gun_pivot.add_child(bh)
		add_gun_part(bh, Vector3(0.012, 0.018, 0.070), Vector3(0.002, 0, 0), Color(0.58, 0.60, 0.64), 0.90)
		add_gun_part(bh, Vector3(0.022, 0.012, 0.016), Vector3(0.018, 0.002, -0.025), metal_c, 0.88)
		add_gun_sphere(bh, 0.008, Vector3(0.028, 0.002, -0.025), metal_c.lightened(0.1), 0.9)
		# Rear sight
		add_gun_part(gun_pivot, Vector3(0.024, 0.016, 0.028), Vector3(0, 0.056, -0.095), dark, 0.55)
		add_gun_part(gun_pivot, Vector3(0.006, 0.014, 0.010), Vector3(-0.008, 0.066, -0.095), dark, 0.55)
		add_gun_part(gun_pivot, Vector3(0.006, 0.014, 0.010), Vector3(0.008, 0.066, -0.095), dark, 0.55)
		# Pistol grip
		add_gun_part(gun_pivot, Vector3(0.036, 0.078, 0.044), Vector3(0, -0.058, 0.072), wood_c, 0.15, Vector3(-18, 0, 0))
		for gi in 3:
			add_gun_part(gun_pivot, Vector3(0.038, 0.004, 0.040), Vector3(0, -0.040 - float(gi) * 0.016, 0.070 - float(gi) * 0.004), wood_d, 0.12, Vector3(-18, 0, 0))
		# Mag
		add_gun_part(gun_pivot, Vector3(0.032, 0.070, 0.048), Vector3(0, -0.058, -0.048), acc_c, met, Vector3(-10, 0, 0))
		add_gun_part(gun_pivot, Vector3(0.032, 0.068, 0.048), Vector3(0, -0.115, -0.068), acc_c, met, Vector3(-28, 0, 0))
		add_gun_part(gun_pivot, Vector3(0.030, 0.050, 0.044), Vector3(0, -0.160, -0.095), acc_c.darkened(0.1), met, Vector3(-42, 0, 0))
		# Handguard
		add_gun_cyl(gun_pivot, 0.026, 0.165, Vector3(0, 0.0, -0.205), wood_c, 0.18)
		add_gun_part(gun_pivot, Vector3(0.048, 0.008, 0.150), Vector3(0, 0.024, -0.205), wood_d, 0.15)
		add_gun_part(gun_pivot, Vector3(0.048, 0.008, 0.150), Vector3(0, -0.024, -0.205), wood_d, 0.15)
		# Gas tube + barrel
		add_gun_cyl(gun_pivot, 0.010, 0.155, Vector3(0, 0.032, -0.205), metal_c, 0.78)
		add_gun_cyl(gun_pivot, 0.009, 0.320, Vector3(0, 0.010, -0.400), metal_c, 0.82)
		# Front sight block
		add_gun_part(gun_pivot, Vector3(0.018, 0.038, 0.024), Vector3(0, 0.028, -0.460), metal_c, 0.75)
		add_gun_part(gun_pivot, Vector3(0.004, 0.016, 0.008), Vector3(0, 0.050, -0.460), dark, 0.7)
		# Slant compensator
		add_gun_part(gun_pivot, Vector3(0.022, 0.020, 0.036), Vector3(0, 0.010, -0.560), dark, 0.80, Vector3(-14, 0, 0))
		add_gun_cyl(gun_pivot, 0.011, 0.020, Vector3(0, 0.010, -0.540), metal_c, 0.85)
	elif wid == "m4a1s":
		# CS2 M4A1-S: suppressor, cut-down handguard, telescoping stock
		var body_c: Color = main_c if skin_id != "default" else Color(0.18, 0.20, 0.22)
		# Stock
		add_gun_part(gun_pivot, Vector3(0.030, 0.048, 0.090), Vector3(0, -0.005, 0.230), dark, 0.35)
		add_gun_part(gun_pivot, Vector3(0.034, 0.052, 0.014), Vector3(0, -0.005, 0.280), dark.lightened(0.1), 0.40)
		add_gun_cyl(gun_pivot, 0.014, 0.070, Vector3(0, 0.005, 0.175), metal_c, 0.70)
		# Receiver
		add_gun_part(gun_pivot, Vector3(0.048, 0.058, 0.220), Vector3(0, 0.0, 0.02), body_c, met)
		add_gun_part(gun_pivot, Vector3(0.042, 0.014, 0.200), Vector3(0, 0.034, 0.02), dark, 0.50)  # top rail
		for ri in 6:
			add_gun_part(gun_pivot, Vector3(0.040, 0.003, 0.012), Vector3(0, 0.042, -0.06 + float(ri) * 0.028), metal_c, 0.75)
		var bh := Node3D.new(); bh.name = "BoltHandle"; bh.position = Vector3(-0.026, 0.020, -0.04); gun_pivot.add_child(bh)
		add_gun_part(bh, Vector3(0.014, 0.012, 0.036), Vector3(0, 0, 0), metal_c, 0.88)
		add_gun_part(bh, Vector3(0.008, 0.018, 0.008), Vector3(-0.008, 0.008, 0), metal_c, 0.90)
		# Carry handle / rear sight
		add_gun_part(gun_pivot, Vector3(0.020, 0.022, 0.040), Vector3(0, 0.048, 0.08), dark, 0.50)
		# Grip
		add_gun_part(gun_pivot, Vector3(0.034, 0.072, 0.040), Vector3(0, -0.055, 0.070), grip_c, 0.18, Vector3(-16, 0, 0))
		for gi in 4:
			add_gun_part(gun_pivot, Vector3(0.036, 0.003, 0.036), Vector3(0, -0.035 - float(gi) * 0.014, 0.068), grip_c.darkened(0.15), 0.15, Vector3(-16, 0, 0))
		# Mag
		add_gun_part(gun_pivot, Vector3(0.030, 0.095, 0.040), Vector3(0, -0.070, -0.02), acc_c, met, Vector3(-4, 0, 0))
		add_gun_part(gun_pivot, Vector3(0.028, 0.008, 0.036), Vector3(0, -0.120, -0.02), dark, 0.40)
		# Handguard short
		add_gun_part(gun_pivot, Vector3(0.044, 0.048, 0.140), Vector3(0, 0.0, -0.155), body_c.darkened(0.05), met)
		add_gun_part(gun_pivot, Vector3(0.038, 0.010, 0.130), Vector3(0, 0.026, -0.155), dark, 0.45)
		# Barrel + long suppressor
		add_gun_cyl(gun_pivot, 0.008, 0.120, Vector3(0, 0.008, -0.280), metal_c, 0.82)
		add_gun_cyl(gun_pivot, 0.016, 0.175, Vector3(0, 0.008, -0.420), dark, 0.55)  # suppressor body
		add_gun_cyl(gun_pivot, 0.018, 0.018, Vector3(0, 0.008, -0.340), metal_c, 0.70)  # suppressor collar
		add_gun_cyl(gun_pivot, 0.014, 0.014, Vector3(0, 0.008, -0.505), metal_c.darkened(0.1), 0.75)  # end cap
		for si in 5:
			add_gun_cyl(gun_pivot, 0.017, 0.006, Vector3(0, 0.008, -0.360 - float(si) * 0.028), dark.lightened(0.08), 0.50)
	elif wid == "m4a4":
		var body_c: Color = main_c if skin_id != "default" else Color(0.20, 0.22, 0.24)
		add_gun_part(gun_pivot, Vector3(0.030, 0.048, 0.090), Vector3(0, -0.005, 0.230), dark, 0.35)
		add_gun_part(gun_pivot, Vector3(0.034, 0.052, 0.014), Vector3(0, -0.005, 0.280), dark.lightened(0.1), 0.40)
		add_gun_cyl(gun_pivot, 0.014, 0.070, Vector3(0, 0.005, 0.175), metal_c, 0.70)
		add_gun_part(gun_pivot, Vector3(0.048, 0.058, 0.230), Vector3(0, 0.0, 0.02), body_c, met)
		add_gun_part(gun_pivot, Vector3(0.042, 0.014, 0.210), Vector3(0, 0.034, 0.02), dark, 0.50)
		for ri in 7:
			add_gun_part(gun_pivot, Vector3(0.040, 0.003, 0.012), Vector3(0, 0.042, -0.07 + float(ri) * 0.028), metal_c, 0.75)
		var bh := Node3D.new(); bh.name = "BoltHandle"; bh.position = Vector3(-0.026, 0.020, -0.04); gun_pivot.add_child(bh)
		add_gun_part(bh, Vector3(0.014, 0.012, 0.036), Vector3(0, 0, 0), metal_c, 0.88)
		add_gun_part(gun_pivot, Vector3(0.020, 0.022, 0.040), Vector3(0, 0.048, 0.08), dark, 0.50)
		add_gun_part(gun_pivot, Vector3(0.034, 0.072, 0.040), Vector3(0, -0.055, 0.070), grip_c, 0.18, Vector3(-16, 0, 0))
		add_gun_part(gun_pivot, Vector3(0.030, 0.100, 0.040), Vector3(0, -0.072, -0.02), acc_c, met, Vector3(-4, 0, 0))
		# Longer handguard + birdcage flash hider
		add_gun_part(gun_pivot, Vector3(0.044, 0.048, 0.200), Vector3(0, 0.0, -0.180), body_c.darkened(0.05), met)
		add_gun_part(gun_pivot, Vector3(0.038, 0.010, 0.190), Vector3(0, 0.026, -0.180), dark, 0.45)
		add_gun_cyl(gun_pivot, 0.009, 0.180, Vector3(0, 0.008, -0.340), metal_c, 0.82)
		add_gun_cyl(gun_pivot, 0.013, 0.028, Vector3(0, 0.008, -0.440), metal_c, 0.85)
		for fi in 3:
			add_gun_part(gun_pivot, Vector3(0.004, 0.014, 0.016), Vector3(0, 0.008 + float(fi - 1) * 0.010, -0.455), dark, 0.7)
	elif wid == "awp":
		# CS2 AWP: long barrel, large scope, bipod studs, mag, cheek rest
		var body_c: Color = main_c if skin_id != "default" else Color(0.16, 0.28, 0.18)
		# Stock + cheek
		add_gun_part(gun_pivot, Vector3(0.040, 0.070, 0.220), Vector3(0, -0.010, 0.200), body_c, met, Vector3(3, 0, 0))
		add_gun_part(gun_pivot, Vector3(0.036, 0.028, 0.100), Vector3(0, 0.030, 0.220), body_c.lightened(0.05), met)  # cheek rest
		add_gun_part(gun_pivot, Vector3(0.044, 0.076, 0.020), Vector3(0, -0.012, 0.315), dark, 0.40)  # pad
		# Receiver
		add_gun_part(gun_pivot, Vector3(0.050, 0.058, 0.180), Vector3(0, 0.0, 0.02), body_c.darkened(0.05), met)
		var bh := Node3D.new(); bh.name = "BoltHandle"; bh.position = Vector3(0.030, 0.020, 0.02); gun_pivot.add_child(bh)
		add_gun_part(bh, Vector3(0.014, 0.016, 0.050), Vector3(0, 0, 0), metal_c, 0.90)
		add_gun_part(bh, Vector3(0.010, 0.036, 0.010), Vector3(0.012, 0.020, -0.010), metal_c, 0.92, Vector3(0, 0, 25))
		add_gun_sphere(bh, 0.010, Vector3(0.016, 0.040, -0.010), metal_c.lightened(0.05), 0.92)
		# Scope - multi-part
		add_gun_cyl(gun_pivot, 0.022, 0.160, Vector3(0, 0.070, -0.02), dark, 0.55)
		add_gun_cyl(gun_pivot, 0.026, 0.030, Vector3(0, 0.070, -0.095), metal_c, 0.70)  # front bell
		add_gun_cyl(gun_pivot, 0.024, 0.024, Vector3(0, 0.070, 0.055), metal_c, 0.70)  # rear
		add_gun_cyl(gun_pivot, 0.014, 0.020, Vector3(0, 0.070, -0.115), Color(0.05, 0.05, 0.08), 0.2)  # lens dark
		add_gun_cyl(gun_pivot, 0.012, 0.016, Vector3(0, 0.070, 0.070), Color(0.08, 0.12, 0.18), 0.3)
		add_gun_part(gun_pivot, Vector3(0.016, 0.012, 0.040), Vector3(0, 0.052, -0.02), dark, 0.50)  # mount
		add_gun_part(gun_pivot, Vector3(0.016, 0.012, 0.040), Vector3(0, 0.052, 0.04), dark, 0.50)
		# Grip
		add_gun_part(gun_pivot, Vector3(0.034, 0.070, 0.038), Vector3(0, -0.055, 0.055), grip_c, 0.18, Vector3(-14, 0, 0))
		# Mag
		add_gun_part(gun_pivot, Vector3(0.028, 0.055, 0.042), Vector3(0, -0.050, -0.04), acc_c, met, Vector3(-6, 0, 0))
		# Forend
		add_gun_part(gun_pivot, Vector3(0.044, 0.050, 0.200), Vector3(0, -0.005, -0.160), body_c, met)
		add_gun_part(gun_pivot, Vector3(0.040, 0.010, 0.180), Vector3(0, 0.024, -0.160), dark, 0.40)
		# Barrel long
		add_gun_cyl(gun_pivot, 0.010, 0.380, Vector3(0, 0.010, -0.380), metal_c, 0.85)
		add_gun_cyl(gun_pivot, 0.014, 0.040, Vector3(0, 0.010, -0.280), dark, 0.60)  # barrel band
		add_gun_cyl(gun_pivot, 0.016, 0.028, Vector3(0, 0.010, -0.560), metal_c, 0.80)  # muzzle brake
		add_gun_part(gun_pivot, Vector3(0.008, 0.020, 0.018), Vector3(0.012, 0.010, -0.560), dark, 0.7)
		add_gun_part(gun_pivot, Vector3(0.008, 0.020, 0.018), Vector3(-0.012, 0.010, -0.560), dark, 0.7)
	elif wid == "deagle":
		# CS2 Desert Eagle: large slide, heavy barrel, magazine, muzzle
		var d_main: Color = main_c if skin_id != "default" else Color(0.72, 0.74, 0.78)
		var d_slide: Color = d_main if skin_id != "default" else Color(0.68, 0.70, 0.74)
		var d_grip: Color = acc_c if skin_id != "default" else Color(0.14, 0.14, 0.16)
		var bh := Node3D.new(); bh.name = "BoltHandle"; bh.position = Vector3(0, 0.0, 0); gun_pivot.add_child(bh)
		# Slide
		add_gun_part(bh, Vector3(0.038, 0.042, 0.210), Vector3(0, 0.028, -0.050), d_slide, met)
		add_gun_part(bh, Vector3(0.036, 0.012, 0.180), Vector3(0, 0.050, -0.050), d_slide.darkened(0.08), met)
		# Serrations rear
		for si in 5:
			add_gun_part(bh, Vector3(0.040, 0.028, 0.004), Vector3(0, 0.028, 0.040 - float(si) * 0.010), d_slide.darkened(0.15), met)
		# Front sight / rear sight
		add_gun_part(bh, Vector3(0.008, 0.010, 0.012), Vector3(0, 0.056, -0.145), Color(0.9, 0.9, 0.92), 0.3)
		add_gun_part(bh, Vector3(0.016, 0.012, 0.014), Vector3(0, 0.056, 0.045), dark, 0.5)
		# Frame
		add_gun_part(gun_pivot, Vector3(0.034, 0.022, 0.160), Vector3(0, -0.002, -0.030), dark, 0.35)
		# Grip
		add_gun_part(gun_pivot, Vector3(0.034, 0.095, 0.050), Vector3(0, -0.050, 0.040), d_grip, 0.15, Vector3(-12, 0, 0))
		for gi in 5:
			add_gun_part(gun_pivot, Vector3(0.036, 0.004, 0.046), Vector3(0, -0.025 - float(gi) * 0.014, 0.038), d_grip.darkened(0.12), 0.12, Vector3(-12, 0, 0))
		# Trigger guard
		add_gun_part(gun_pivot, Vector3(0.028, 0.028, 0.008), Vector3(0, -0.025, -0.02), dark, 0.4)
		add_gun_part(gun_pivot, Vector3(0.008, 0.028, 0.040), Vector3(0.010, -0.025, -0.04), dark, 0.4)
		# Mag
		add_gun_part(gun_pivot, Vector3(0.028, 0.040, 0.038), Vector3(0, -0.095, 0.035), metal_c, 0.70, Vector3(-12, 0, 0))
		# Barrel protruding
		add_gun_cyl(gun_pivot, 0.012, 0.090, Vector3(0, 0.022, -0.175), metal_c, 0.88)
		add_gun_cyl(gun_pivot, 0.014, 0.018, Vector3(0, 0.022, -0.220), metal_c.darkened(0.1), 0.85)
	elif wid == "glock" or wid == "usps" or wid == "p2000" or wid == "p250" or wid == "fiveseven" or wid == "tec9" or wid == "cz75":
		var bh := Node3D.new(); bh.name = "BoltHandle"; bh.position = Vector3(0, 0, 0); gun_pivot.add_child(bh)
		var slide_len: float = 0.185 if wid != "deagle" else 0.210
		add_gun_part(bh, Vector3(0.034, 0.036, slide_len), Vector3(0, 0.024, -0.040), main_c, met)
		add_gun_part(bh, Vector3(0.032, 0.008, slide_len * 0.9), Vector3(0, 0.044, -0.040), main_c.darkened(0.1), met)
		for si in 4:
			add_gun_part(bh, Vector3(0.036, 0.024, 0.004), Vector3(0, 0.024, 0.035 - float(si) * 0.009), main_c.darkened(0.18), met)
		add_gun_part(bh, Vector3(0.008, 0.008, 0.012), Vector3(0, 0.046, -0.120), Color(0.9, 0.9, 0.9), 0.25)
		add_gun_part(bh, Vector3(0.014, 0.010, 0.012), Vector3(0, 0.046, 0.040), dark, 0.5)
		var p_frame_c: Color = Color(0.54, 0.46, 0.34) if (wid == "glock" and skin_id == "default") else dark
		var p_grip_c: Color = Color(0.54, 0.46, 0.34) if (wid == "glock" and skin_id == "default") else acc_c
		add_gun_part(gun_pivot, Vector3(0.030, 0.016, 0.160), Vector3(0, -0.002, -0.030), p_frame_c, 0.3)
		add_gun_part(gun_pivot, Vector3(0.030, 0.080, 0.048), Vector3(0, -0.042, 0.038), p_grip_c, 0.22, Vector3(-13, 0, 0))
		if wid == "usps":
			add_gun_cyl(gun_pivot, 0.015, 0.150, Vector3(0, 0.020, -0.200), dark, 0.55)
			add_gun_cyl(gun_pivot, 0.017, 0.020, Vector3(0, 0.020, -0.130), metal_c, 0.7)
		elif wid == "tec9":
			add_gun_cyl(gun_pivot, 0.017, 0.130, Vector3(0, 0.022, -0.180), dark, 0.70)
			for th in [-0.13, -0.17, -0.21]:
				add_gun_cyl(gun_pivot, 0.018, 0.008, Vector3(0, 0.022, th), metal_c, 0.85)
			add_gun_part(gun_pivot, Vector3(0.026, 0.130, 0.034), Vector3(0, -0.075, -0.070), dark, 0.40, Vector3(4, 0, 0))
		elif wid == "cz75":
			add_gun_part(gun_pivot, Vector3(0.026, 0.070, 0.032), Vector3(0, -0.045, -0.090), acc_c, 0.4)
	elif wid == "butterfly":
		var b_root := Node3D.new()
		b_root.name = "ButterflyRoot"
		b_root.position = r_palm + Vector3(0.0, 0.0, 0.02)
		b_root.rotation_degrees = Vector3(52, 6, -6)
		b_root.set_meta("rest_pos", b_root.position)
		b_root.set_meta("rest_rot", b_root.rotation_degrees)
		gun_pivot.add_child(b_root)
		# Blade - flatter, longer, with false edge
		var blade := Node3D.new(); blade.name = "BBlade"; blade.position = Vector3(0, 0, -0.010); b_root.add_child(blade)
		add_gun_part(blade, Vector3(0.0035, 0.032, 0.130), Vector3(0, 0.002, -0.060), main_c, met)
		add_gun_part(blade, Vector3(0.0025, 0.014, 0.050), Vector3(0, -0.008, -0.115), main_c.lightened(0.12), met, Vector3(18, 0, 0))
		add_gun_part(blade, Vector3(0.0045, 0.005, 0.100), Vector3(0, 0.016, -0.055), acc_c, met * 0.6)
		add_gun_part(blade, Vector3(0.002, 0.008, 0.040), Vector3(0, 0.010, -0.125), main_c.darkened(0.15), met)  # tip
		# Pivot / zen pins
		add_gun_cyl(b_root, 0.009, 0.024, Vector3(0, 0, 0.0), metal_c, 0.95, Vector3(0, 0, 90))
		add_gun_cyl(b_root, 0.005, 0.016, Vector3(0, 0, 0.0), Color(0.75, 0.75, 0.78), 0.98, Vector3(0, 0, 90))
		add_gun_sphere(b_root, 0.007, Vector3(0.012, 0, 0), metal_c, 0.9)
		add_gun_sphere(b_root, 0.007, Vector3(-0.012, 0, 0), metal_c, 0.9)
		# Safe handle
		var bh1 := Node3D.new(); bh1.name = "BHandle1"; bh1.position = Vector3(0, -0.011, 0.002); bh1.set_meta("rest_rot", Vector3.ZERO); b_root.add_child(bh1)
		add_gun_part(bh1, Vector3(0.015, 0.013, 0.115), Vector3(0, 0, 0.055), dark, 0.50)
		add_gun_part(bh1, Vector3(0.011, 0.009, 0.095), Vector3(0, 0.005, 0.055), metal_c.darkened(0.2), 0.65)
		for hz in [0.025, 0.045, 0.065, 0.085, 0.105]:
			add_gun_cyl(bh1, 0.0032, 0.013, Vector3(0, 0.0, hz), metal_c.lightened(0.12), 0.88, Vector3(0, 0, 90))
		add_gun_cyl(bh1, 0.008, 0.014, Vector3(0, 0, 0.115), acc_c, 0.75, Vector3(0, 0, 90))
		add_gun_part(bh1, Vector3(0.012, 0.008, 0.016), Vector3(0, -0.008, 0.108), metal_c, 0.85)  # latch
		# Bite handle
		var bh2 := Node3D.new(); bh2.name = "BHandle2"; bh2.position = Vector3(0, 0.011, 0.002); bh2.set_meta("rest_rot", Vector3.ZERO); b_root.add_child(bh2)
		add_gun_part(bh2, Vector3(0.015, 0.013, 0.115), Vector3(0, 0, 0.055), dark, 0.50)
		add_gun_part(bh2, Vector3(0.011, 0.009, 0.095), Vector3(0, -0.005, 0.055), metal_c.darkened(0.2), 0.65)
		for hz in [0.025, 0.045, 0.065, 0.085, 0.105]:
			add_gun_cyl(bh2, 0.0032, 0.013, Vector3(0, 0.0, hz), metal_c.lightened(0.12), 0.88, Vector3(0, 0, 90))
		add_gun_cyl(bh2, 0.008, 0.014, Vector3(0, 0, 0.115), acc_c, 0.75, Vector3(0, 0, 90))
		add_gun_part(bh2, Vector3(0.012, 0.008, 0.018), Vector3(0, 0.008, 0.108), metal_c, 0.85)
	elif wid == "bayonet" or wid == "knife":
		var m9_root := Node3D.new(); m9_root.name = "M9Root" if wid == "bayonet" else "StdKnifeRoot"
		m9_root.position = r_palm + Vector3(-0.004, 0.006, 0.012)
		m9_root.rotation_degrees = Vector3(48, 20, -12)
		m9_root.set_meta("rest_pos", m9_root.position)
		m9_root.set_meta("rest_rot", m9_root.rotation_degrees)
		gun_pivot.add_child(m9_root)
		# Handle with rings
		add_gun_cyl(m9_root, 0.015, 0.115, Vector3(0, 0.0, 0.040), Color(0.18, 0.22, 0.16) if wid == "bayonet" else dark, 0.25)
		for rg in [0.0, 0.022, 0.044, 0.066, 0.088]:
			add_gun_cyl(m9_root, 0.017, 0.008, Vector3(0, 0.0, rg), dark, 0.35)
		add_gun_cyl(m9_root, 0.019, 0.014, Vector3(0, 0.0, 0.100), metal_c, 0.80)  # pommel
		# Crossguard
		add_gun_part(m9_root, Vector3(0.048, 0.012, 0.014), Vector3(0, 0.0, -0.022), metal_c, 0.85)
		add_gun_part(m9_root, Vector3(0.010, 0.022, 0.010), Vector3(0.022, 0.008, -0.022), metal_c, 0.85)
		add_gun_part(m9_root, Vector3(0.010, 0.022, 0.010), Vector3(-0.022, 0.008, -0.022), metal_c, 0.85)
		# Blade
		add_gun_part(m9_root, Vector3(0.004, 0.038, 0.200), Vector3(0, 0.010, -0.125), main_c, 0.92)
		add_gun_part(m9_root, Vector3(0.003, 0.012, 0.190), Vector3(0, -0.008, -0.125), main_c.lightened(0.2), 0.95)
		add_gun_part(m9_root, Vector3(0.005, 0.008, 0.150), Vector3(0, 0.018, -0.110), main_c.darkened(0.25), 0.88)
		# Clip point
		add_gun_part(m9_root, Vector3(0.003, 0.018, 0.045), Vector3(0, 0.006, -0.235), main_c.lightened(0.15), 0.94, Vector3(-22, 0, 0))
		if wid == "bayonet":
			for sb_i in 5:
				add_gun_part(m9_root, Vector3(0.005, 0.006, 0.008), Vector3(0, 0.022, -0.055 - float(sb_i) * 0.022), main_c.darkened(0.1), 0.88, Vector3(20, 0, 0))
	elif wid == "karambit":
		var k_root := Node3D.new(); k_root.name = "KarambitRoot"
		k_root.position = r_palm + Vector3(0.008, -0.006, -0.012)
		k_root.rotation_degrees = Vector3(-50, 16, -12)
		k_root.set_meta("rest_pos", k_root.position)
		k_root.set_meta("rest_rot", k_root.rotation_degrees)
		gun_pivot.add_child(k_root)
		# Finger ring
		for seg in 10:
			var ang: float = float(seg) * TAU / 10.0
			add_gun_part(k_root, Vector3(0.012, 0.006, 0.012), Vector3(0, sin(ang) * 0.020, 0.058 + cos(ang) * 0.020), dark, 0.45, Vector3(-rad_to_deg(ang), 0, 0))
		add_gun_cyl(k_root, 0.012, 0.008, Vector3(0, 0, 0.058), metal_c, 0.7, Vector3(0, 0, 0))
		# Handle
		add_gun_part(k_root, Vector3(0.014, 0.024, 0.085), Vector3(0, 0.002, 0.0), dark, 0.30, Vector3(-6, 0, 0))
		add_gun_part(k_root, Vector3(0.016, 0.010, 0.016), Vector3(0, 0.004, -0.040), acc_c, 0.70)
		# Curved blade segments
		add_gun_part(k_root, Vector3(0.005, 0.028, 0.055), Vector3(0, 0.012, -0.065), main_c, 0.92, Vector3(18, 0, 0))
		add_gun_part(k_root, Vector3(0.0045, 0.024, 0.050), Vector3(0, 0.036, -0.105), main_c, 0.94, Vector3(42, 0, 0))
		add_gun_part(k_root, Vector3(0.004, 0.016, 0.042), Vector3(0, 0.068, -0.135), main_c.lightened(0.15), 0.96, Vector3(68, 0, 0))
		add_gun_part(k_root, Vector3(0.003, 0.008, 0.025), Vector3(0, 0.090, -0.155), main_c.lightened(0.25), 0.97, Vector3(85, 0, 0))
	elif wid == "talon":
		var t_root := Node3D.new(); t_root.name = "TalonRoot"
		t_root.position = r_palm + Vector3(0.008, -0.006, -0.012)
		t_root.rotation_degrees = Vector3(-48, 18, -10)
		t_root.set_meta("rest_pos", t_root.position)
		t_root.set_meta("rest_rot", t_root.rotation_degrees)
		gun_pivot.add_child(t_root)
		for seg in 10:
			var ang: float = float(seg) * TAU / 10.0
			add_gun_part(t_root, Vector3(0.012, 0.006, 0.012), Vector3(0, sin(ang) * 0.020, 0.058 + cos(ang) * 0.020), Color(0.82, 0.78, 0.70), 0.25, Vector3(-rad_to_deg(ang), 0, 0))
		add_gun_part(t_root, Vector3(0.014, 0.024, 0.080), Vector3(0, 0.002, 0.0), Color(0.78, 0.74, 0.65), 0.20, Vector3(-6, 0, 0))
		add_gun_part(t_root, Vector3(0.005, 0.030, 0.060), Vector3(0, 0.014, -0.070), main_c, 0.92, Vector3(22, 0, 0))
		add_gun_part(t_root, Vector3(0.0045, 0.026, 0.055), Vector3(0, 0.042, -0.115), main_c, 0.94, Vector3(48, 0, 0))
		add_gun_part(t_root, Vector3(0.004, 0.014, 0.040), Vector3(0, 0.075, -0.148), main_c.lightened(0.12), 0.96, Vector3(72, 0, 0))
	elif wid == "ursus":
		var u_root := Node3D.new(); u_root.name = "UrsusRoot"
		u_root.position = r_palm + Vector3(-0.004, 0.006, 0.014)
		u_root.rotation_degrees = Vector3(44, 18, -10)
		u_root.set_meta("rest_pos", u_root.position)
		u_root.set_meta("rest_rot", u_root.rotation_degrees)
		gun_pivot.add_child(u_root)
		add_gun_cyl(u_root, 0.014, 0.100, Vector3(0, 0, 0.035), dark, 0.30)
		add_gun_part(u_root, Vector3(0.040, 0.010, 0.012), Vector3(0, 0, -0.020), metal_c, 0.85)
		add_gun_part(u_root, Vector3(0.004, 0.036, 0.175), Vector3(0, 0.008, -0.110), main_c, 0.92)
		add_gun_part(u_root, Vector3(0.003, 0.012, 0.165), Vector3(0, -0.008, -0.110), main_c.lightened(0.18), 0.95)
		add_gun_part(u_root, Vector3(0.003, 0.016, 0.040), Vector3(0, 0.004, -0.205), main_c.lightened(0.1), 0.94, Vector3(-18, 0, 0))
	elif wid == "skeleton":
		var s_root := Node3D.new(); s_root.name = "SkeletonRoot"
		s_root.position = r_palm + Vector3(-0.004, 0.006, 0.014)
		s_root.rotation_degrees = Vector3(44, 18, -10)
		s_root.set_meta("rest_pos", s_root.position)
		s_root.set_meta("rest_rot", s_root.rotation_degrees)
		gun_pivot.add_child(s_root)
		# Skeletonized handle
		add_gun_part(s_root, Vector3(0.012, 0.028, 0.100), Vector3(0, 0, 0.035), dark, 0.40)
		for hi in 4:
			add_gun_part(s_root, Vector3(0.014, 0.004, 0.012), Vector3(0, 0.010, 0.010 + float(hi) * 0.022), metal_c, 0.7)
			add_gun_part(s_root, Vector3(0.014, 0.004, 0.012), Vector3(0, -0.010, 0.010 + float(hi) * 0.022), metal_c, 0.7)
		add_gun_part(s_root, Vector3(0.036, 0.010, 0.012), Vector3(0, 0, -0.020), metal_c, 0.85)
		add_gun_part(s_root, Vector3(0.004, 0.034, 0.170), Vector3(0, 0.006, -0.110), main_c, 0.92)
		add_gun_part(s_root, Vector3(0.003, 0.010, 0.160), Vector3(0, -0.008, -0.110), main_c.lightened(0.2), 0.95)
	elif wid == "huntsman":
		var h_root := Node3D.new(); h_root.name = "HuntsmanRoot"
		h_root.position = r_palm + Vector3(-0.004, 0.006, 0.012)
		h_root.rotation_degrees = Vector3(46, 16, -10)
		h_root.set_meta("rest_pos", h_root.position)
		h_root.set_meta("rest_rot", h_root.rotation_degrees)
		gun_pivot.add_child(h_root)
		add_gun_cyl(h_root, 0.015, 0.110, Vector3(0, 0, 0.038), Color(0.35, 0.22, 0.12), 0.15)
		for rg in [0.0, 0.025, 0.050, 0.075]:
			add_gun_cyl(h_root, 0.017, 0.008, Vector3(0, 0, rg), dark, 0.30)
		add_gun_part(h_root, Vector3(0.042, 0.012, 0.014), Vector3(0, 0, -0.022), metal_c, 0.85)
		add_gun_part(h_root, Vector3(0.005, 0.040, 0.195), Vector3(0, 0.010, -0.125), main_c, 0.92)
		add_gun_part(h_root, Vector3(0.003, 0.012, 0.185), Vector3(0, -0.008, -0.125), main_c.lightened(0.18), 0.95)
		# Gut hook
		add_gun_part(h_root, Vector3(0.004, 0.014, 0.022), Vector3(0, 0.018, -0.210), main_c, 0.92, Vector3(25, 0, 0))
	elif wid == "galil":
		var gal_c: Color = main_c if skin_id != "default" else Color(0.32, 0.35, 0.30)
		add_gun_part(gun_pivot, Vector3(0.028, 0.060, 0.160), Vector3(0, -0.008, 0.180), dark, 0.45)
		add_gun_part(gun_pivot, Vector3(0.050, 0.060, 0.240), Vector3(0, 0.0, 0.0), gal_c, met)
		add_gun_part(gun_pivot, Vector3(0.040, 0.024, 0.220), Vector3(0, 0.040, 0.0), dark, 0.40)
		var bh := Node3D.new(); bh.name = "BoltHandle"; bh.position = Vector3(0.028, 0.020, -0.01); gun_pivot.add_child(bh)
		add_gun_part(bh, Vector3(0.016, 0.014, 0.040), Vector3(0.006, 0.004, 0), metal_c, 0.85, Vector3(0, 0, 20))
		add_gun_part(gun_pivot, Vector3(0.034, 0.070, 0.040), Vector3(0, -0.055, 0.065), grip_c, 0.2, Vector3(-16, 0, 0))
		add_gun_part(gun_pivot, Vector3(0.030, 0.090, 0.042), Vector3(0, -0.065, -0.03), acc_c, met, Vector3(-8, 0, 0))
		add_gun_part(gun_pivot, Vector3(0.042, 0.050, 0.160), Vector3(0, 0.0, -0.170), gal_c.darkened(0.05), met)
		add_gun_cyl(gun_pivot, 0.010, 0.220, Vector3(0, 0.012, -0.320), metal_c, 0.80)
		add_gun_cyl(gun_pivot, 0.014, 0.030, Vector3(0, 0.012, -0.430), dark, 0.70)
	elif wid == "famas":
		add_gun_part(gun_pivot, Vector3(0.048, 0.070, 0.280), Vector3(0, -0.004, 0.04), main_c, met)
		add_gun_part(gun_pivot, Vector3(0.026, 0.014, 0.220), Vector3(0, 0.068, -0.02), dark, 0.50)
		add_gun_part(gun_pivot, Vector3(0.024, 0.028, 0.024), Vector3(0, 0.050, 0.08), dark, 0.50)
		add_gun_part(gun_pivot, Vector3(0.024, 0.028, 0.024), Vector3(0, 0.050, -0.12), dark, 0.50)
		var bh := Node3D.new(); bh.name = "BoltHandle"; bh.position = Vector3(0.0, 0.042, -0.02); gun_pivot.add_child(bh)
		add_gun_part(bh, Vector3(0.016, 0.012, 0.032), Vector3(0, 0, 0), metal_c, 0.85)
		add_gun_part(gun_pivot, Vector3(0.034, 0.070, 0.042), Vector3(0, -0.052, 0.05), grip_c, 0.2, Vector3(-14, 0, 0))
		add_gun_cyl(gun_pivot, 0.011, 0.220, Vector3(0, 0.012, -0.220), metal_c, 0.78)
		add_gun_part(gun_pivot, Vector3(0.034, 0.110, 0.046), Vector3(0, -0.075, 0.14), acc_c, met, Vector3(-4, 0, 0))
	elif wid == "aug":
		var aug_c: Color = main_c if skin_id != "default" else Color(0.24, 0.30, 0.20)
		add_gun_part(gun_pivot, Vector3(0.050, 0.078, 0.320), Vector3(0, -0.004, 0.04), aug_c, met)
		add_gun_part(gun_pivot, Vector3(0.024, 0.022, 0.110), Vector3(0, 0.048, -0.02), dark, 0.50)
		add_gun_cyl(gun_pivot, 0.020, 0.150, Vector3(0, 0.072, -0.02), dark, 0.60)
		add_gun_cyl(gun_pivot, 0.024, 0.026, Vector3(0, 0.072, -0.090), metal_c, 0.70)
		add_gun_cyl(gun_pivot, 0.022, 0.024, Vector3(0, 0.072, 0.050), metal_c, 0.70)
		var bh := Node3D.new(); bh.name = "BoltHandle"; bh.position = Vector3(-0.026, 0.020, -0.06); gun_pivot.add_child(bh)
		add_gun_part(bh, Vector3(0.014, 0.012, 0.030), Vector3(0, 0, 0), metal_c, 0.85)
		add_gun_part(gun_pivot, Vector3(0.034, 0.068, 0.040), Vector3(0, -0.055, 0.08), grip_c, 0.2, Vector3(-14, 0, 0))
		add_gun_part(gun_pivot, Vector3(0.030, 0.100, 0.040), Vector3(0, -0.070, 0.12), acc_c, met, Vector3(-2, 0, 0))
		add_gun_cyl(gun_pivot, 0.010, 0.200, Vector3(0, 0.012, -0.280), metal_c, 0.80)
	elif wid == "sg553":
		add_gun_part(gun_pivot, Vector3(0.048, 0.060, 0.240), Vector3(0, 0.0, 0.02), main_c, met)
		add_gun_part(gun_pivot, Vector3(0.028, 0.050, 0.100), Vector3(0, -0.005, 0.200), dark, 0.40)
		add_gun_cyl(gun_pivot, 0.018, 0.100, Vector3(0, 0.065, -0.04), dark, 0.55)
		add_gun_part(gun_pivot, Vector3(0.034, 0.070, 0.040), Vector3(0, -0.055, 0.07), grip_c, 0.2, Vector3(-16, 0, 0))
		add_gun_part(gun_pivot, Vector3(0.030, 0.090, 0.040), Vector3(0, -0.065, -0.02), acc_c, met)
		add_gun_part(gun_pivot, Vector3(0.042, 0.048, 0.160), Vector3(0, 0.0, -0.160), main_c.darkened(0.05), met)
		add_gun_cyl(gun_pivot, 0.010, 0.240, Vector3(0, 0.010, -0.320), metal_c, 0.80)
		var bh := Node3D.new(); bh.name = "BoltHandle"; bh.position = Vector3(0.028, 0.018, -0.02); gun_pivot.add_child(bh)
		add_gun_part(bh, Vector3(0.014, 0.012, 0.036), Vector3(0, 0, 0), metal_c, 0.85)
	elif wid == "ssg08":
		add_gun_part(gun_pivot, Vector3(0.038, 0.060, 0.180), Vector3(0, -0.008, 0.180), main_c, met)
		add_gun_part(gun_pivot, Vector3(0.046, 0.052, 0.160), Vector3(0, 0.0, 0.02), main_c.darkened(0.05), met)
		add_gun_cyl(gun_pivot, 0.018, 0.120, Vector3(0, 0.060, -0.02), dark, 0.55)
		add_gun_cyl(gun_pivot, 0.022, 0.024, Vector3(0, 0.060, -0.075), metal_c, 0.70)
		add_gun_part(gun_pivot, Vector3(0.032, 0.065, 0.036), Vector3(0, -0.050, 0.05), grip_c, 0.2, Vector3(-12, 0, 0))
		add_gun_part(gun_pivot, Vector3(0.026, 0.045, 0.038), Vector3(0, -0.045, -0.03), acc_c, met)
		add_gun_part(gun_pivot, Vector3(0.040, 0.045, 0.160), Vector3(0, -0.002, -0.140), main_c, met)
		add_gun_cyl(gun_pivot, 0.009, 0.320, Vector3(0, 0.010, -0.340), metal_c, 0.85)
		var bh := Node3D.new(); bh.name = "BoltHandle"; bh.position = Vector3(0.028, 0.018, 0.02); gun_pivot.add_child(bh)
		add_gun_part(bh, Vector3(0.012, 0.014, 0.040), Vector3(0, 0, 0), metal_c, 0.90)
		add_gun_part(bh, Vector3(0.008, 0.030, 0.008), Vector3(0.010, 0.016, -0.005), metal_c, 0.90, Vector3(0, 0, 20))
	elif wid in ["scar20", "g3sg1"]:
		add_gun_part(gun_pivot, Vector3(0.040, 0.055, 0.140), Vector3(0, -0.005, 0.180), dark, 0.40)
		add_gun_part(gun_pivot, Vector3(0.048, 0.055, 0.200), Vector3(0, 0.0, 0.02), main_c, met)
		add_gun_cyl(gun_pivot, 0.018, 0.110, Vector3(0, 0.058, -0.02), dark, 0.55)
		add_gun_part(gun_pivot, Vector3(0.034, 0.068, 0.038), Vector3(0, -0.052, 0.06), grip_c, 0.2, Vector3(-14, 0, 0))
		add_gun_part(gun_pivot, Vector3(0.030, 0.080, 0.040), Vector3(0, -0.060, -0.02), acc_c, met)
		add_gun_part(gun_pivot, Vector3(0.044, 0.048, 0.180), Vector3(0, 0.0, -0.160), main_c.darkened(0.05), met)
		add_gun_cyl(gun_pivot, 0.010, 0.280, Vector3(0, 0.010, -0.340), metal_c, 0.82)
		var bh := Node3D.new(); bh.name = "BoltHandle"; bh.position = Vector3(0.028, 0.018, -0.02); gun_pivot.add_child(bh)
		add_gun_part(bh, Vector3(0.014, 0.012, 0.036), Vector3(0, 0, 0), metal_c, 0.85)
	elif wid == "negev":
		add_gun_part(gun_pivot, Vector3(0.050, 0.065, 0.260), Vector3(0, 0.0, 0.02), main_c, met)
		add_gun_part(gun_pivot, Vector3(0.036, 0.050, 0.100), Vector3(0, -0.005, 0.200), dark, 0.40)
		add_gun_part(gun_pivot, Vector3(0.055, 0.070, 0.100), Vector3(0, -0.020, -0.08), acc_c, met)  # box mag
		add_gun_part(gun_pivot, Vector3(0.034, 0.065, 0.040), Vector3(0, -0.055, 0.07), grip_c, 0.2, Vector3(-14, 0, 0))
		add_gun_part(gun_pivot, Vector3(0.044, 0.050, 0.140), Vector3(0, 0.0, -0.160), main_c.darkened(0.05), met)
		add_gun_cyl(gun_pivot, 0.012, 0.220, Vector3(0, 0.015, -0.300), metal_c, 0.80)
		add_gun_cyl(gun_pivot, 0.020, 0.050, Vector3(0, 0.015, -0.420), dark, 0.65)  # bipod / brake
		var bh := Node3D.new(); bh.name = "BoltHandle"; bh.position = Vector3(0.030, 0.020, -0.02); gun_pivot.add_child(bh)
		add_gun_part(bh, Vector3(0.014, 0.014, 0.040), Vector3(0, 0, 0), metal_c, 0.85)
	elif wid in ["p90", "mp7", "mp5sd", "mac10", "mp9"]:
		add_gun_part(gun_pivot, Vector3(0.044, 0.055, 0.220), Vector3(0, 0.0, 0.0), main_c, met)
		if wid == "p90":
			add_gun_part(gun_pivot, Vector3(0.040, 0.028, 0.140), Vector3(0, 0.040, -0.02), acc_c, met)  # top mag
			add_gun_part(gun_pivot, Vector3(0.038, 0.055, 0.120), Vector3(0, -0.010, 0.140), dark, 0.35)
		else:
			add_gun_part(gun_pivot, Vector3(0.028, 0.080, 0.036), Vector3(0, -0.055, -0.02), acc_c, met)
			add_gun_part(gun_pivot, Vector3(0.030, 0.045, 0.080), Vector3(0, -0.005, 0.160), dark, 0.35)
		add_gun_part(gun_pivot, Vector3(0.032, 0.060, 0.036), Vector3(0, -0.050, 0.06), grip_c, 0.2, Vector3(-14, 0, 0))
		add_gun_part(gun_pivot, Vector3(0.040, 0.045, 0.100), Vector3(0, 0.0, -0.140), main_c.darkened(0.05), met)
		if wid == "mp5sd":
			add_gun_cyl(gun_pivot, 0.016, 0.160, Vector3(0, 0.010, -0.280), dark, 0.50)
		else:
			add_gun_cyl(gun_pivot, 0.009, 0.160, Vector3(0, 0.010, -0.260), metal_c, 0.80)
		var bh := Node3D.new(); bh.name = "BoltHandle"; bh.position = Vector3(0.024, 0.018, -0.02); gun_pivot.add_child(bh)
		add_gun_part(bh, Vector3(0.012, 0.012, 0.030), Vector3(0, 0, 0), metal_c, 0.85)
	elif wid in ["nova", "sawedoff", "mag7", "xm1014"]:
		add_gun_part(gun_pivot, Vector3(0.042, 0.055, 0.200), Vector3(0, 0.0, 0.02), main_c, met)
		if wid != "sawedoff":
			add_gun_part(gun_pivot, Vector3(0.036, 0.050, 0.140), Vector3(0, -0.005, 0.180), Color(0.45, 0.26, 0.12) if skin_id == "default" else acc_c, 0.15)
		add_gun_part(gun_pivot, Vector3(0.034, 0.065, 0.038), Vector3(0, -0.050, 0.06), grip_c, 0.2, Vector3(-14, 0, 0))
		add_gun_part(gun_pivot, Vector3(0.040, 0.045, 0.140), Vector3(0, 0.0, -0.140), main_c.darkened(0.05), met)
		add_gun_cyl(gun_pivot, 0.014, 0.200 if wid != "sawedoff" else 0.100, Vector3(0, 0.010, -0.280 if wid != "sawedoff" else -0.200), metal_c, 0.75)
		add_gun_part(gun_pivot, Vector3(0.028, 0.035, 0.050), Vector3(0, -0.030, -0.04), dark, 0.40)  # pump / forend
		var bh := Node3D.new(); bh.name = "BoltHandle"; bh.position = Vector3(0.0, 0.025, -0.02); gun_pivot.add_child(bh)
		add_gun_part(bh, Vector3(0.020, 0.014, 0.040), Vector3(0, 0, 0), metal_c, 0.80)
	elif wid == "dualies":
		# Right gun
		add_gun_part(gun_pivot, Vector3(0.028, 0.032, 0.160), Vector3(0.02, 0.020, -0.04), main_c, met)
		add_gun_part(gun_pivot, Vector3(0.026, 0.070, 0.042), Vector3(0.02, -0.040, 0.03), grip_c, 0.2, Vector3(-12, 0, 0))
		# Left gun
		add_gun_part(gun_pivot, Vector3(0.028, 0.032, 0.160), Vector3(-0.18, 0.020, -0.04), main_c, met)
		add_gun_part(gun_pivot, Vector3(0.026, 0.070, 0.042), Vector3(-0.18, -0.040, 0.03), grip_c, 0.2, Vector3(-12, 0, 0))
		var bh := Node3D.new(); bh.name = "BoltHandle"; bh.position = Vector3(0.02, 0.02, 0); gun_pivot.add_child(bh)
	elif wid == "gren_he":
		var gr := Node3D.new(); gr.name = "GrenadeRoot"; gr.position = r_palm + Vector3(-0.004, 0.012, -0.01); gun_pivot.add_child(gr)
		add_gun_cyl(gr, 0.030, 0.072, Vector3.ZERO, Color(0.22, 0.36, 0.18), 0.35, Vector3.ZERO)
		add_gun_cyl(gr, 0.014, 0.022, Vector3(0, 0.042, 0), metal_c, 0.8, Vector3.ZERO)
		add_gun_part(gr, Vector3(0.012, 0.048, 0.018), Vector3(0.024, 0.024, 0), dark, 0.7, Vector3(0, 0, -18)) # Spoon
		add_gun_cyl(gr, 0.012, 0.004, Vector3(-0.016, 0.045, 0), Color(0.85, 0.85, 0.88), 0.9, Vector3(90, 0, 0)) # Pin ring
	elif wid == "gren_flash":
		var gr := Node3D.new(); gr.name = "GrenadeRoot"; gr.position = r_palm + Vector3(-0.004, 0.012, -0.01); gun_pivot.add_child(gr)
		add_gun_cyl(gr, 0.024, 0.088, Vector3.ZERO, Color(0.58, 0.62, 0.66), 0.72, Vector3.ZERO)
		add_gun_cyl(gr, 0.025, 0.018, Vector3(0, 0.015, 0), Color(0.18, 0.45, 0.85), 0.4, Vector3.ZERO) # Blue band
		add_gun_part(gr, Vector3(0.010, 0.052, 0.016), Vector3(0.020, 0.028, 0), dark, 0.7, Vector3(0, 0, -14))
		add_gun_cyl(gr, 0.012, 0.004, Vector3(-0.014, 0.050, 0), Color(0.85, 0.85, 0.88), 0.9, Vector3(90, 0, 0))
	elif wid == "gren_smoke":
		var gr := Node3D.new(); gr.name = "GrenadeRoot"; gr.position = r_palm + Vector3(-0.004, 0.012, -0.01); gun_pivot.add_child(gr)
		add_gun_cyl(gr, 0.026, 0.095, Vector3.ZERO, Color(0.32, 0.38, 0.30), 0.4, Vector3.ZERO)
		add_gun_cyl(gr, 0.027, 0.016, Vector3(0, 0.022, 0), Color(0.85, 0.78, 0.20), 0.3, Vector3.ZERO)
		add_gun_part(gr, Vector3(0.010, 0.054, 0.016), Vector3(0.022, 0.030, 0), dark, 0.7, Vector3(0, 0, -14))
		add_gun_cyl(gr, 0.012, 0.004, Vector3(-0.014, 0.054, 0), Color(0.85, 0.85, 0.88), 0.9, Vector3(90, 0, 0))
	elif wid == "gren_molly":
		var gr := Node3D.new(); gr.name = "GrenadeRoot"; gr.position = r_palm + Vector3(-0.004, 0.014, -0.01); gun_pivot.add_child(gr)
		add_gun_cyl(gr, 0.026, 0.085, Vector3(0, -0.008, 0), Color(0.65, 0.36, 0.10), 0.2, Vector3.ZERO) # Bottle
		add_gun_cyl(gr, 0.012, 0.042, Vector3(0, 0.048, 0), Color(0.45, 0.62, 0.42), 0.15, Vector3.ZERO) # Neck
		add_gun_part(gr, Vector3(0.014, 0.038, 0.014), Vector3(0, 0.075, -0.006), Color(0.85, 0.80, 0.70), 0.0, Vector3(22, 0, 0)) # Wick
	else:
		# Standard tactical knife with finger guard, serrated spine, and drop-point edge
		var k_std := Node3D.new(); k_std.name = "StdKnifeRoot"; k_std.position = r_palm + Vector3(-0.005, -0.012, -0.030); k_std.rotation_degrees = Vector3(42, 48, -42); k_std.set_meta("rest_pos", k_std.position); k_std.set_meta("rest_rot", k_std.rotation_degrees); gun_pivot.add_child(k_std)
		add_gun_cyl(k_std, 0.015, 0.115, Vector3(0, 0.0, 0.032), dark, 0.35)
		add_gun_part(k_std, Vector3(0.020, 0.052, 0.014), Vector3(0, 0.006, -0.026), acc_c, 0.78)
		add_gun_part(k_std, Vector3(0.008, 0.034, 0.185), Vector3(0, 0.012, -0.120), main_c, 0.88)
		add_gun_part(k_std, Vector3(0.005, 0.009, 0.180), Vector3(0, -0.003, -0.120), main_c.lightened(0.25), 0.94)
		add_gun_part(k_std, Vector3(0.006, 0.020, 0.060), Vector3(0, 0.015, -0.220), main_c.lightened(0.18), 0.92, Vector3(-20, 0, 0))


	if not (wid in ["knife", "butterfly", "bayonet", "karambit", "talon", "ursus", "skeleton", "huntsman", "gren_he", "gren_flash", "gren_smoke", "gren_molly"]):
		# Trigger guard + visible curved trigger
		add_gun_part(gun_pivot, Vector3(0.014, 0.006, 0.052), Vector3(0, -0.050, 0.042), dark, 0.5)
		add_gun_part(gun_pivot, Vector3(0.014, 0.026, 0.007), Vector3(0, -0.036, 0.016), dark, 0.5)
		add_gun_part(gun_pivot, Vector3(0.007, 0.020, 0.008), Vector3(0, -0.034, 0.040), Color(0.68, 0.70, 0.75), 0.85, Vector3(22, 0, 0))

	muzzle_flash_mesh = MeshInstance3D.new()
	var msm := SphereMesh.new()
	msm.radius = 0.075
	msm.height = 0.15
	muzzle_flash_mesh.mesh = msm
	muzzle_flash_mesh.position = Vector3(0, 0.02, -0.54)
	var fm := StandardMaterial3D.new()
	fm.albedo_color = Color(1.0, 0.85, 0.2)
	fm.emission_enabled = true
	fm.emission = Color(1.0, 0.75, 0.15)
	fm.emission_energy_multiplier = 3.0
	muzzle_flash_mesh.material_override = fm
	muzzle_flash_mesh.visible = false
	gun_pivot.add_child(muzzle_flash_mesh)

func make_panel_style() -> StyleBoxFlat:
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(0.07, 0.09, 0.13, 0.94)
	sb.border_color = Color(0.95, 0.55, 0.15, 0.88)
	sb.set_border_width_all(2)
	sb.set_corner_radius_all(12)
	sb.set_content_margin_all(18)
	return sb

func style_hud_btn(btn: Button, bg: Color, border: Color, font_sz: int = 16) -> void:
	var normal := StyleBoxFlat.new()
	normal.bg_color = bg
	normal.border_color = border
	normal.set_border_width_all(2)
	normal.set_corner_radius_all(10)
	var pressed := StyleBoxFlat.new()
	pressed.bg_color = bg.lightened(0.22)
	pressed.border_color = Color(1, 1, 1, 0.95)
	pressed.set_border_width_all(2)
	pressed.set_corner_radius_all(10)
	btn.add_theme_stylebox_override("normal", normal)
	btn.add_theme_stylebox_override("hover", normal)
	btn.add_theme_stylebox_override("pressed", pressed)
	btn.add_theme_font_size_override("font_size", font_sz)

func register_movable(key: String, ctrl: Control) -> void:
	movable_hud[key] = ctrl
	hud_scales[key] = 1.0
	hud_alphas[key] = 1.0
	ctrl.gui_input.connect(func(ev: InputEvent):
		if not edit_hud_mode:
			return
		if ev is InputEventScreenTouch and ev.pressed:
			select_hud_edit_key(key)
		elif (not OS.has_feature("mobile")) and ev is InputEventMouseButton and ev.pressed:
			select_hud_edit_key(key)
		elif ev is InputEventScreenDrag:
			select_hud_edit_key(key)
			ctrl.position += ev.relative
		elif (not OS.has_feature("mobile")) and ev is InputEventMouseMotion and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			select_hud_edit_key(key)
			ctrl.position += ev.relative
	)

func select_hud_edit_key(key: String) -> void:
	selected_hud_key = key
	if lbl_hud_sel != null:
		var sc: float = float(hud_scales.get(key, 1.0))
		var al: float = float(hud_alphas.get(key, 1.0))
		lbl_hud_sel.text = "Кнопка: %s | Размер: %d%% | Прозрачность: %d%%" % [key.to_upper(), int(sc * 100), int(al * 100)]

func adjust_hud_scale(delta_s: float) -> void:
	if not movable_hud.has(selected_hud_key):
		return
	var ctrl: Control = movable_hud[selected_hud_key]
	var sc: float = clampf(float(hud_scales.get(selected_hud_key, 1.0)) + delta_s, 0.55, 1.85)
	hud_scales[selected_hud_key] = sc
	ctrl.pivot_offset = ctrl.size * 0.5
	ctrl.scale = Vector2(sc, sc)
	select_hud_edit_key(selected_hud_key)

func adjust_hud_alpha(delta_a: float) -> void:
	if not movable_hud.has(selected_hud_key):
		return
	var ctrl: Control = movable_hud[selected_hud_key]
	var al: float = clampf(float(hud_alphas.get(selected_hud_key, 1.0)) + delta_a, 0.2, 1.0)
	hud_alphas[selected_hud_key] = al
	ctrl.modulate.a = al
	select_hud_edit_key(selected_hud_key)

func save_hud_layout() -> void:
	var cfg := ConfigFile.new()
	for k in movable_hud.keys():
		var c: Control = movable_hud[k]
		cfg.set_value("pos", str(k), c.position)
		cfg.set_value("scale", str(k), float(hud_scales.get(k, 1.0)))
		cfg.set_value("alpha", str(k), float(hud_alphas.get(k, 1.0)))
	cfg.save(HUD_CFG_PATH)

func load_hud_layout() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(HUD_CFG_PATH) != OK:
		return
	for k in movable_hud.keys():
		var c: Control = movable_hud[k]
		if cfg.has_section_key("pos", str(k)):
			var pos = cfg.get_value("pos", str(k))
			if pos is Vector2:
				c.position = pos
		if cfg.has_section_key("scale", str(k)):
			var sc: float = float(cfg.get_value("scale", str(k)))
			hud_scales[k] = sc
			c.pivot_offset = c.size * 0.5
			c.scale = Vector2(sc, sc)
		if cfg.has_section_key("alpha", str(k)):
			var al: float = float(cfg.get_value("alpha", str(k)))
			hud_alphas[k] = al
			c.modulate.a = al

func reset_hud_layout() -> void:
	var cfg := ConfigFile.new()
	cfg.save(HUD_CFG_PATH)
	get_tree().reload_current_scene()

func save_settings() -> void:
	var cfg := ConfigFile.new()
	cfg.set_value("game", "sensitivity", look_sensitivity)
	cfg.set_value("game", "sfx_vol", sfx_vol)
	cfg.set_value("game", "music_vol", menu_music_vol)
	cfg.set_value("game", "fov", fov_val)
	cfg.set_value("game", "invert_y", invert_y)
	cfg.set_value("game", "show_fps", show_fps)
	cfg.set_value("game", "show_tracers", show_bullet_tracers)
	cfg.set_value("game", "show_impacts", show_bullet_impacts)
	cfg.set_value("game", "crouch_hold", crouch_hold)
	cfg.set_value("game", "graphics_quality", graphics_quality)
	cfg.set_value("game", "brightness", brightness_val)
	cfg.set_value("shop", "coins", coins)
	cfg.set_value("shop", "unlocked", unlocked_skins)
	cfg.set_value("game", "ch_color", crosshair_color_idx)
	cfg.set_value("game", "ch_size", crosshair_size)
	cfg.set_value("game", "ch_gap", crosshair_gap)
	cfg.set_value("game", "ch_dot", crosshair_dot)
	cfg.set_value("inv", "knife", equipped_knife)
	cfg.set_value("inv", "glove", equipped_glove)
	cfg.set_value("inv", "skins", equipped_skins)
	cfg.set_value("profile", "username", player_username)
	cfg.set_value("profile", "avatar", player_avatar)
	cfg.set_value("profile", "used_promos", used_promos)
	cfg.set_value("profile", "total_kills", total_kills_stat)
	cfg.set_value("profile", "total_wins", total_wins_stat)
	cfg.set_value("profile", "total_cases", total_cases_opened)
	cfg.set_value("profile", "infinite_coins", infinite_coins)
	cfg.set_value("profile", "dev_mode", dev_mode)
	cfg.save(SETTINGS_CFG_PATH)

func load_settings() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(SETTINGS_CFG_PATH) != OK:
		return
	look_sensitivity = clampf(float(cfg.get_value("game", "sensitivity", 1.0)), 0.2, 3.0)
	sfx_vol = clampf(float(cfg.get_value("game", "sfx_vol", 0.85)), 0.0, 1.0)
	menu_music_vol = clampf(float(cfg.get_value("game", "music_vol", 0.35)), 0.0, 1.0)
	fov_val = clampf(float(cfg.get_value("game", "fov", 75.0)), 65.0, 105.0)
	invert_y = bool(cfg.get_value("game", "invert_y", false))
	show_fps = bool(cfg.get_value("game", "show_fps", true))
	show_bullet_tracers = bool(cfg.get_value("game", "show_tracers", true))
	show_bullet_impacts = bool(cfg.get_value("game", "show_impacts", true))
	crouch_hold = bool(cfg.get_value("game", "crouch_hold", false))
	graphics_quality = str(cfg.get_value("game", "graphics_quality", "medium"))
	if not (graphics_quality in ["low", "medium", "high"]):
		graphics_quality = "medium"
	brightness_val = clampf(float(cfg.get_value("game", "brightness", 1.0)), 0.65, 1.45)
	coins = maxi(0, int(cfg.get_value("shop", "coins", 0)))
	var saved_unl = cfg.get_value("shop", "unlocked", {})
	if saved_unl is Dictionary:
		unlocked_skins = saved_unl.duplicate(true)
	crosshair_color_idx = int(cfg.get_value("game", "ch_color", 0))
	crosshair_size = float(cfg.get_value("game", "ch_size", 9.0))
	crosshair_gap = float(cfg.get_value("game", "ch_gap", 4.0))
	crosshair_dot = bool(cfg.get_value("game", "ch_dot", true))
	equipped_glove = str(cfg.get_value("inv", "glove", "default"))
	if not GLOVE_SKINS.has(equipped_glove):
		equipped_glove = "default"
	equipped_knife = str(cfg.get_value("inv", "knife", "butterfly"))
	if not WEAPONS.has(equipped_knife):
		equipped_knife = "butterfly"
	var saved_skins = cfg.get_value("inv", "skins", {})
	if saved_skins is Dictionary:
		for k in saved_skins.keys():
			var sk_name := str(saved_skins[k])
			if SKINS.has(sk_name):
				equipped_skins[str(k)] = sk_name
	player_username = str(cfg.get_value("profile", "username", "Player")).strip_edges()
	if player_username.is_empty():
		player_username = "Player"
	if player_username.length() > 16:
		player_username = player_username.substr(0, 16)
	player_avatar = clampi(int(cfg.get_value("profile", "avatar", 0)), 0, AVATAR_COLORS.size() - 1)
	var up = cfg.get_value("profile", "used_promos", {})
	if up is Dictionary:
		used_promos = up.duplicate(true)
	total_kills_stat = maxi(0, int(cfg.get_value("profile", "total_kills", 0)))
	total_wins_stat = maxi(0, int(cfg.get_value("profile", "total_wins", 0)))
	total_cases_opened = maxi(0, int(cfg.get_value("profile", "total_cases", 0)))
	infinite_coins = bool(cfg.get_value("profile", "infinite_coins", false))
	dev_mode = bool(cfg.get_value("profile", "dev_mode", false))

func rebuild_crosshair() -> void:
	if crosshair_root == null:
		return
	for c in crosshair_root.get_children():
		c.queue_free()
	var col: Color = CROSSHAIR_COLORS[crosshair_color_idx % CROSSHAIR_COLORS.size()][1]
	var th: float = 2.0
	var sz: float = crosshair_size
	var gp: float = crosshair_gap

	var rects := [
		Rect2(-th * 0.5, -gp - sz, th, sz), # Top
		Rect2(-th * 0.5, gp, th, sz),       # Bottom
		Rect2(-gp - sz, -th * 0.5, sz, th), # Left
		Rect2(gp, -th * 0.5, sz, th)        # Right
	]
	for r in rects:
		var tick := ColorRect.new()
		tick.color = col
		tick.position = r.position
		tick.size = r.size
		tick.mouse_filter = Control.MOUSE_FILTER_IGNORE
		crosshair_root.add_child(tick)

	if crosshair_dot:
		var dot := ColorRect.new()
		dot.color = col
		dot.position = Vector2(-1.5, -1.5)
		dot.size = Vector2(3, 3)
		dot.mouse_filter = Control.MOUSE_FILTER_IGNORE
		crosshair_root.add_child(dot)

func build_ui() -> void:
	ui_layer = CanvasLayer.new()
	add_child(ui_layer)

	hud_root = Control.new()
	hud_root.set_anchors_preset(Control.PRESET_FULL_RECT)
	hud_root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hud_root.visible = false
	ui_layer.add_child(hud_root)

	lbl_fps = Label.new()
	lbl_fps.offset_left = 18; lbl_fps.offset_top = 14
	lbl_fps.add_theme_font_size_override("font_size", 14)
	lbl_fps.modulate = Color(0.55, 0.98, 0.55, 0.92)
	hud_root.add_child(lbl_fps)

	radar_ctrl = RadarControl.new()
	radar_ctrl.main_ref = self
	radar_ctrl.offset_left = 14; radar_ctrl.offset_top = 34
	radar_ctrl.offset_right = 152; radar_ctrl.offset_bottom = 172
	radar_ctrl.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hud_root.add_child(radar_ctrl)

	crosshair_root = Control.new()
	crosshair_root.set_anchors_preset(Control.PRESET_CENTER)
	crosshair_root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hud_root.add_child(crosshair_root)

	flash_rect = ColorRect.new()
	flash_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	flash_rect.color = Color(1, 1, 1, 0)
	flash_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hud_root.add_child(flash_rect)

	damage_rect = ColorRect.new()
	damage_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	damage_rect.color = Color(0.85, 0.08, 0.08, 0)
	damage_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hud_root.add_child(damage_rect)

	death_fade_rect = ColorRect.new()
	death_fade_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	death_fade_rect.color = Color(0.0, 0.0, 0.0, 0.0)
	death_fade_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hud_root.add_child(death_fade_rect)

	# CS2-style Top Scoreboard with T & CT Team Icons + Player/Bot Alive/Dead Avatars
	var top_score_wrap := HBoxContainer.new()
	top_score_wrap.set_anchors_preset(Control.PRESET_TOP_WIDE)
	top_score_wrap.alignment = BoxContainer.ALIGNMENT_CENTER
	top_score_wrap.offset_top = 10
	top_score_wrap.offset_bottom = 58
	top_score_wrap.add_theme_constant_override("separation", 6)
	top_score_wrap.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hud_root.add_child(top_score_wrap)

	t_avatar_row = HBoxContainer.new()
	t_avatar_row.add_theme_constant_override("separation", 3)
	t_avatar_row.alignment = BoxContainer.ALIGNMENT_END
	top_score_wrap.add_child(t_avatar_row)

	var t_badge_p := PanelContainer.new()
	var t_sb := StyleBoxFlat.new()
	t_sb.bg_color = Color(0.14, 0.11, 0.08, 0.88)
	t_sb.border_color = Color(0.96, 0.58, 0.14, 0.95)
	t_sb.set_border_width_all(2)
	t_sb.set_corner_radius_all(6)
	t_badge_p.add_theme_stylebox_override("panel", t_sb)
	t_badge_p.custom_minimum_size = Vector2(68, 42)
	top_score_wrap.add_child(t_badge_p)
	var t_hb := HBoxContainer.new()
	t_hb.alignment = BoxContainer.ALIGNMENT_CENTER
	t_hb.add_theme_constant_override("separation", 5)
	t_badge_p.add_child(t_hb)
	var t_ico := Label.new()
	t_ico.text = "☠ T"
	t_ico.add_theme_font_size_override("font_size", 14)
	t_ico.modulate = Color(0.98, 0.65, 0.18)
	t_hb.add_child(t_ico)
	lbl_score_t = Label.new()
	lbl_score_t.text = "0"
	lbl_score_t.add_theme_font_size_override("font_size", 22)
	lbl_score_t.modulate = Color(1.0, 0.78, 0.30)
	t_hb.add_child(lbl_score_t)

	var timer_p := PanelContainer.new()
	var tm_sb := StyleBoxFlat.new()
	tm_sb.bg_color = Color(0.08, 0.10, 0.14, 0.90)
	tm_sb.border_color = Color(0.45, 0.52, 0.62, 0.75)
	tm_sb.set_border_width_all(1)
	tm_sb.set_corner_radius_all(6)
	timer_p.add_theme_stylebox_override("panel", tm_sb)
	timer_p.custom_minimum_size = Vector2(76, 42)
	top_score_wrap.add_child(timer_p)
	lbl_timer = Label.new()
	lbl_timer.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_timer.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	lbl_timer.add_theme_font_size_override("font_size", 19)
	timer_p.add_child(lbl_timer)

	var ct_badge_p := PanelContainer.new()
	var ct_sb := StyleBoxFlat.new()
	ct_sb.bg_color = Color(0.08, 0.12, 0.18, 0.88)
	ct_sb.border_color = Color(0.22, 0.60, 0.98, 0.95)
	ct_sb.set_border_width_all(2)
	ct_sb.set_corner_radius_all(6)
	ct_badge_p.add_theme_stylebox_override("panel", ct_sb)
	ct_badge_p.custom_minimum_size = Vector2(72, 42)
	top_score_wrap.add_child(ct_badge_p)
	var ct_hb := HBoxContainer.new()
	ct_hb.alignment = BoxContainer.ALIGNMENT_CENTER
	ct_hb.add_theme_constant_override("separation", 5)
	ct_badge_p.add_child(ct_hb)
	lbl_score_ct = Label.new()
	lbl_score_ct.text = "0"
	lbl_score_ct.add_theme_font_size_override("font_size", 22)
	lbl_score_ct.modulate = Color(0.42, 0.78, 1.0)
	ct_hb.add_child(lbl_score_ct)
	var ct_ico := Label.new()
	ct_ico.text = "CT 🛡"
	ct_ico.add_theme_font_size_override("font_size", 14)
	ct_ico.modulate = Color(0.32, 0.70, 1.0)
	ct_hb.add_child(ct_ico)

	ct_avatar_row = HBoxContainer.new()
	ct_avatar_row.add_theme_constant_override("separation", 3)
	ct_avatar_row.alignment = BoxContainer.ALIGNMENT_BEGIN
	top_score_wrap.add_child(ct_avatar_row)

	lbl_score = Label.new()
	lbl_score.visible = false
	hud_root.add_child(lbl_score)

	lbl_buy_timer = Label.new()
	lbl_buy_timer.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	lbl_buy_timer.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	lbl_buy_timer.offset_left = -280; lbl_buy_timer.offset_top = 74; lbl_buy_timer.offset_right = -28
	lbl_buy_timer.add_theme_font_size_override("font_size", 15)
	lbl_buy_timer.modulate = Color(0.95, 0.85, 0.35)
	hud_root.add_child(lbl_buy_timer)

	lbl_banner = Label.new()
	lbl_banner.set_anchors_preset(Control.PRESET_TOP_WIDE)
	lbl_banner.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_banner.offset_top = 96
	lbl_banner.add_theme_font_size_override("font_size", 20)
	lbl_banner.modulate = Color(1, 0.85, 0.3)
	hud_root.add_child(lbl_banner)

	prog_bar = ProgressBar.new()
	prog_bar.set_anchors_preset(Control.PRESET_CENTER)
	prog_bar.offset_left = -100; prog_bar.offset_right = 100
	prog_bar.offset_top = 45; prog_bar.offset_bottom = 68
	prog_bar.max_value = 100
	prog_bar.visible = false
	hud_root.add_child(prog_bar)

	lbl_vitals = Label.new()
	lbl_vitals.visible = false
	hud_root.add_child(lbl_vitals)

	# CS2-style Bottom HUD Panel (Team-colored HP bar, Armor, Money, Kills, Weapon Icon & Ammo)
	bottom_hud_panel = PanelContainer.new()
	bottom_hud_panel.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	bottom_hud_panel.offset_left = 290
	bottom_hud_panel.offset_right = -290
	bottom_hud_panel.offset_top = -74
	bottom_hud_panel.offset_bottom = -14
	bottom_hud_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var b_sb := StyleBoxFlat.new()
	b_sb.bg_color = Color(0.07, 0.09, 0.13, 0.86)
	b_sb.border_color = Color(0.24, 0.62, 0.98, 0.85)
	b_sb.set_border_width_all(2)
	b_sb.set_corner_radius_all(8)
	b_sb.content_margin_left = 12
	b_sb.content_margin_right = 12
	b_sb.content_margin_top = 6
	b_sb.content_margin_bottom = 6
	bottom_hud_panel.add_theme_stylebox_override("panel", b_sb)
	hud_root.add_child(bottom_hud_panel)

	var b_hbox := HBoxContainer.new()
	b_hbox.add_theme_constant_override("separation", 14)
	b_hbox.alignment = BoxContainer.ALIGNMENT_CENTER
	bottom_hud_panel.add_child(b_hbox)

	bottom_team_badge = Label.new()
	bottom_team_badge.text = "🛡 CT"
	bottom_team_badge.add_theme_font_size_override("font_size", 16)
	b_hbox.add_child(bottom_team_badge)

	var hp_vbox := VBoxContainer.new()
	hp_vbox.custom_minimum_size = Vector2(130, 0)
	hp_vbox.add_theme_constant_override("separation", 3)
	b_hbox.add_child(hp_vbox)

	var hp_top := HBoxContainer.new()
	hp_top.add_theme_constant_override("separation", 8)
	hp_vbox.add_child(hp_top)
	bottom_hp_lbl = Label.new()
	bottom_hp_lbl.text = "♥ 100"
	bottom_hp_lbl.add_theme_font_size_override("font_size", 17)
	hp_top.add_child(bottom_hp_lbl)
	bottom_armor_lbl = Label.new()
	bottom_armor_lbl.text = "⛨ 0"
	bottom_armor_lbl.add_theme_font_size_override("font_size", 14)
	bottom_armor_lbl.modulate = Color(0.65, 0.82, 1.0)
	hp_top.add_child(bottom_armor_lbl)

	bottom_hp_bar = ProgressBar.new()
	bottom_hp_bar.max_value = 100.0
	bottom_hp_bar.value = 100.0
	bottom_hp_bar.show_percentage = false
	bottom_hp_bar.custom_minimum_size = Vector2(126, 9)
	hp_vbox.add_child(bottom_hp_bar)

	bottom_money_lbl = Label.new()
	bottom_money_lbl.text = "$800"
	bottom_money_lbl.add_theme_font_size_override("font_size", 16)
	bottom_money_lbl.modulate = Color(0.42, 0.92, 0.48)
	b_hbox.add_child(bottom_money_lbl)

	bottom_kills_lbl = Label.new()
	bottom_kills_lbl.text = "💀 0"
	bottom_kills_lbl.add_theme_font_size_override("font_size", 16)
	bottom_kills_lbl.modulate = Color(1.0, 0.82, 0.28)
	b_hbox.add_child(bottom_kills_lbl)

	var wpn_vbox := VBoxContainer.new()
	wpn_vbox.add_theme_constant_override("separation", 1)
	b_hbox.add_child(wpn_vbox)
	var wpn_row := HBoxContainer.new()
	wpn_row.add_theme_constant_override("separation", 6)
	wpn_vbox.add_child(wpn_row)
	bottom_wpn_icon = Label.new()
	bottom_wpn_icon.text = "▄︻̷̿┻̿═━一"
	bottom_wpn_icon.add_theme_font_size_override("font_size", 13)
	wpn_row.add_child(bottom_wpn_icon)
	bottom_wpn_name = Label.new()
	bottom_wpn_name.text = "AK-47"
	bottom_wpn_name.add_theme_font_size_override("font_size", 13)
	wpn_row.add_child(bottom_wpn_name)
	bottom_ammo_lbl = Label.new()
	bottom_ammo_lbl.text = "30 / 90"
	bottom_ammo_lbl.add_theme_font_size_override("font_size", 18)
	wpn_vbox.add_child(bottom_ammo_lbl)

	var top_hbox := HBoxContainer.new()
	top_hbox.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	top_hbox.offset_left = -255; top_hbox.offset_top = 20; top_hbox.offset_right = -28
	top_hbox.add_theme_constant_override("separation", 10)
	hud_root.add_child(top_hbox)

	btn_buy = Button.new()
	btn_buy.text = "Магазин"
	btn_buy.custom_minimum_size = Vector2(124, 48)
	style_hud_btn(btn_buy, Color(0.12, 0.16, 0.22, 0.88), Color(0.95, 0.75, 0.2, 0.8), 16)
	btn_buy.pressed.connect(open_buy_menu)
	top_hbox.add_child(btn_buy)

	var btn_menu := Button.new()
	btn_menu.text = "Меню"
	btn_menu.custom_minimum_size = Vector2(88, 48)
	style_hud_btn(btn_menu, Color(0.12, 0.16, 0.22, 0.88), Color(0.6, 0.65, 0.75, 0.7), 16)
	btn_menu.pressed.connect(show_menu)
	top_hbox.add_child(btn_menu)

	btn_fire = Button.new()
	btn_fire.text = ""
	var fire_ico := HudIconDraw.new()
	fire_ico.icon_kind = "fire"
	fire_ico.set_anchors_preset(Control.PRESET_FULL_RECT)
	fire_ico.mouse_filter = Control.MOUSE_FILTER_IGNORE
	btn_fire.add_child(fire_ico)
	btn_fire.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	btn_fire.offset_left = -144; btn_fire.offset_top = -168
	btn_fire.offset_right = -32; btn_fire.offset_bottom = -56
	style_hud_btn(btn_fire, Color(0.78, 0.18, 0.18, 0.74), Color(1.0, 0.38, 0.35, 0.92), 17)
	btn_fire.gui_input.connect(func(ev: InputEvent):
		if edit_hud_mode:
			return
		if ev is InputEventScreenTouch:
			fire_held = ev.pressed
		elif ev is InputEventScreenDrag and fire_held and player_body != null and player_head != null:
			var sens: float = 0.005 * look_sensitivity
			player_body.rotate_y(-ev.relative.x * sens)
			player_head.rotate_x(-ev.relative.y * sens)
			player_head.rotation.x = clampf(player_head.rotation.x, -1.35, 1.35)
	)
	btn_fire.button_down.connect(func():
		if not edit_hud_mode: fire_held = true
	)
	btn_fire.button_up.connect(func(): fire_held = false)
	hud_root.add_child(btn_fire)
	register_movable("fire", btn_fire)

	# Standoff 2 Left-Side Secondary Fire Button (above joystick)
	btn_fire_left = Button.new()
	btn_fire_left.text = ""
	var fire_l_ico := HudIconDraw.new()
	fire_l_ico.icon_kind = "fire"
	fire_l_ico.set_anchors_preset(Control.PRESET_FULL_RECT)
	fire_l_ico.mouse_filter = Control.MOUSE_FILTER_IGNORE
	btn_fire_left.add_child(fire_l_ico)
	btn_fire_left.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	btn_fire_left.offset_left = 36; btn_fire_left.offset_top = -345
	btn_fire_left.offset_right = 124; btn_fire_left.offset_bottom = -257
	style_hud_btn(btn_fire_left, Color(0.75, 0.18, 0.18, 0.72), Color(1.0, 0.42, 0.35, 0.90), 15)
	btn_fire_left.button_down.connect(func():
		if not edit_hud_mode: fire_held = true
	)
	btn_fire_left.button_up.connect(func(): fire_held = false)
	hud_root.add_child(btn_fire_left)
	register_movable("fire_left", btn_fire_left)

	btn_jump = Button.new()
	btn_jump.text = ""
	var jump_ico := HudIconDraw.new()
	jump_ico.icon_kind = "jump"
	jump_ico.set_anchors_preset(Control.PRESET_FULL_RECT)
	jump_ico.mouse_filter = Control.MOUSE_FILTER_IGNORE
	btn_jump.add_child(jump_ico)
	btn_jump.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	btn_jump.offset_left = -134; btn_jump.offset_top = -236
	btn_jump.offset_right = -42; btn_jump.offset_bottom = -182
	style_hud_btn(btn_jump, Color(0.16, 0.22, 0.3, 0.82), Color(0.75, 0.82, 0.9, 0.85), 14)
	btn_jump.pressed.connect(func():
		if not edit_hud_mode: jump_queued = true
	)
	hud_root.add_child(btn_jump)
	register_movable("jump", btn_jump)

	btn_crouch = Button.new()
	btn_crouch.text = ""
	var crouch_ico := HudIconDraw.new()
	crouch_ico.icon_kind = "crouch"
	crouch_ico.set_anchors_preset(Control.PRESET_FULL_RECT)
	crouch_ico.mouse_filter = Control.MOUSE_FILTER_IGNORE
	btn_crouch.add_child(crouch_ico)
	btn_crouch.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	btn_crouch.offset_left = -226; btn_crouch.offset_top = -114
	btn_crouch.offset_right = -154; btn_crouch.offset_bottom = -58
	style_hud_btn(btn_crouch, Color(0.16, 0.22, 0.3, 0.82), Color(0.75, 0.82, 0.9, 0.85), 13)
	btn_crouch.button_down.connect(func():
		if edit_hud_mode: return
		if crouch_hold:
			is_crouching = true
		else:
			is_crouching = not is_crouching
		btn_crouch.modulate = Color(1.0, 0.85, 0.3, float(hud_alphas.get("crouch", 1.0))) if is_crouching else Color(1, 1, 1, float(hud_alphas.get("crouch", 1.0)))
	)
	btn_crouch.button_up.connect(func():
		if edit_hud_mode or not crouch_hold: return
		is_crouching = false
		btn_crouch.modulate = Color(1, 1, 1, float(hud_alphas.get("crouch", 1.0)))
	)
	hud_root.add_child(btn_crouch)
	register_movable("crouch", btn_crouch)

	btn_reload = Button.new()
	btn_reload.text = "ПЕРЕЗАР."
	btn_reload.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	btn_reload.offset_left = -226; btn_reload.offset_top = -182
	btn_reload.offset_right = -154; btn_reload.offset_bottom = -126
	style_hud_btn(btn_reload, Color(0.16, 0.22, 0.3, 0.82), Color(0.75, 0.82, 0.9, 0.85), 13)
	btn_reload.pressed.connect(func():
		if edit_hud_mode: return
		var p: Dictionary = get_player()
		if not p.is_empty() and p["alive"]: start_reload(p)
	)
	hud_root.add_child(btn_reload)
	register_movable("reload", btn_reload)

	btn_drop = Button.new()
	btn_drop.text = "ВЫБРОСИТЬ"
	btn_drop.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	btn_drop.offset_left = -226; btn_drop.offset_top = -244
	btn_drop.offset_right = -154; btn_drop.offset_bottom = -190
	style_hud_btn(btn_drop, Color(0.28, 0.16, 0.14, 0.85), Color(0.95, 0.55, 0.42, 0.88), 12)
	btn_drop.pressed.connect(func():
		if edit_hud_mode: return
		var p: Dictionary = get_player()
		if not p.is_empty() and p["alive"]: drop_current_weapon(p)
	)
	hud_root.add_child(btn_drop)
	register_movable("drop", btn_drop)

	btn_pickup = Button.new()
	btn_pickup.text = "ПОДОБРАТЬ"
	btn_pickup.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	btn_pickup.offset_left = -105; btn_pickup.offset_top = -224
	btn_pickup.offset_right = 105; btn_pickup.offset_bottom = -178
	style_hud_btn(btn_pickup, Color(0.14, 0.36, 0.20, 0.92), Color(0.45, 0.95, 0.55, 0.95), 14)
	btn_pickup.visible = false
	btn_pickup.pressed.connect(func():
		if edit_hud_mode: return
		var p: Dictionary = get_player()
		if not p.is_empty() and p["alive"]:
			var best_i: int = find_nearest_dropped(p, 2.3)
			if best_i >= 0:
				try_pickup_weapon(p, best_i, true)
	)
	hud_root.add_child(btn_pickup)
	register_movable("pickup", btn_pickup)

	btn_scope = Button.new()
	btn_scope.text = "ПРИЦЕЛ"
	btn_scope.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	btn_scope.offset_left = -306; btn_scope.offset_top = -182
	btn_scope.offset_right = -234; btn_scope.offset_bottom = -126
	style_hud_btn(btn_scope, Color(0.14, 0.34, 0.48, 0.88), Color(0.4, 0.85, 1.0, 0.9), 13)
	btn_scope.visible = false
	btn_scope.pressed.connect(func():
		if not edit_hud_mode: toggle_scope()
	)
	hud_root.add_child(btn_scope)
	register_movable("scope", btn_scope)

	# Sniper Scope Overlay
	scope_overlay = Control.new()
	scope_overlay.set_anchors_preset(Control.PRESET_FULL_RECT)
	scope_overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE
	scope_overlay.visible = false
	hud_root.add_child(scope_overlay)
	ui_layer.move_child(scope_overlay, 0)

	var sh_line := ColorRect.new()
	sh_line.color = Color(0, 0, 0, 0.92)
	sh_line.set_anchors_preset(Control.PRESET_HCENTER_WIDE)
	sh_line.offset_top = -1; sh_line.offset_bottom = 1
	sh_line.mouse_filter = Control.MOUSE_FILTER_IGNORE
	scope_overlay.add_child(sh_line)

	var sv_line := ColorRect.new()
	sv_line.color = Color(0, 0, 0, 0.92)
	sv_line.set_anchors_preset(Control.PRESET_VCENTER_WIDE)
	sv_line.offset_left = -1; sv_line.offset_right = 1
	sv_line.mouse_filter = Control.MOUSE_FILTER_IGNORE
	scope_overlay.add_child(sv_line)

	for side_cfg in [
		[Control.PRESET_LEFT_WIDE, 0, 320, 0, 0],
		[Control.PRESET_RIGHT_WIDE, -320, 0, 0, 0],
		[Control.PRESET_TOP_WIDE, 0, 0, 0, 95],
		[Control.PRESET_BOTTOM_WIDE, 0, 0, -95, 0]
	]:
		var bar := ColorRect.new()
		bar.color = Color(0.02, 0.02, 0.03, 0.96)
		bar.set_anchors_preset(side_cfg[0])
		bar.offset_left = side_cfg[1]; bar.offset_right = side_cfg[2]
		bar.offset_top = side_cfg[3]; bar.offset_bottom = side_cfg[4]
		bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
		scope_overlay.add_child(bar)

	# Individual Movable Grenade Buttons (HE, FLASH, SMOKE, MOLLY)
	var g_idx: int = 0
	for gid in ["he", "flash", "smoke", "molly"]:
		var gb := Button.new()
		gb.text = str(GRENADES[gid]["short"])
		gb.alignment = HORIZONTAL_ALIGNMENT_RIGHT
		var g_ico := HudIconDraw.new()
		g_ico.icon_kind = "gren_" + gid
		g_ico.icon_col = GRENADES[gid]["color"]
		g_ico.set_anchors_preset(Control.PRESET_FULL_RECT)
		g_ico.mouse_filter = Control.MOUSE_FILTER_IGNORE
		gb.add_child(g_ico)
		gb.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
		var gx_start: float = -165.0 + float(g_idx) * 84.0
		gb.offset_left = gx_start; gb.offset_top = -172
		gb.offset_right = gx_start + 78.0; gb.offset_bottom = -132
		var gcol: Color = GRENADES[gid]["color"]
		style_hud_btn(gb, Color(0.12, 0.16, 0.22, 0.85), gcol, 12)
		var g_copy: String = gid
		gb.pressed.connect(func():
			if edit_hud_mode: return
			var p: Dictionary = get_player()
			if not p.is_empty() and p["alive"]:
				equip_grenade(p, g_copy)
		)
		hud_root.add_child(gb)
		nade_buttons[gid] = gb
		register_movable("gren_" + gid, gb)
		g_idx += 1

	btn_plant = Button.new()
	btn_plant.text = "PLANT C4"
	btn_plant.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	btn_plant.offset_left = -152; btn_plant.offset_top = -320
	btn_plant.offset_right = -38; btn_plant.offset_bottom = -264
	style_hud_btn(btn_plant, Color(0.75, 0.48, 0.08, 0.92), Color(1.0, 0.8, 0.2, 1.0), 16)
	btn_plant.visible = false
	btn_plant.button_down.connect(func():
		if not edit_hud_mode: plant_held = true
	)
	btn_plant.button_up.connect(func(): plant_held = false)
	hud_root.add_child(btn_plant)
	register_movable("plant", btn_plant)

	btn_defuse = Button.new()
	btn_defuse.text = "DEFUSE"
	btn_defuse.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	btn_defuse.offset_left = -152; btn_defuse.offset_top = -320
	btn_defuse.offset_right = -38; btn_defuse.offset_bottom = -264
	style_hud_btn(btn_defuse, Color(0.12, 0.5, 0.78, 0.92), Color(0.4, 0.85, 1.0, 1.0), 16)
	btn_defuse.visible = false
	btn_defuse.button_down.connect(func():
		if not edit_hud_mode: defuse_held = true
	)
	btn_defuse.button_up.connect(func(): defuse_held = false)
	hud_root.add_child(btn_defuse)

	# Right-Edge Standoff-Style Weapon Cards (1-tap to take in hand, tap active to inspect)
	var slots := [["1", "primary"], ["2", "pistol"], ["3", "knife"]]
	var s_idx: int = 0
	for s in slots:
		var b := Button.new()
		b.text = str(s[0])
		b.alignment = HORIZONTAL_ALIGNMENT_LEFT
		var w_ico := HudIconDraw.new()
		w_ico.name = "WpnIcon"
		w_ico.icon_kind = "weapon"
		w_ico.set_anchors_preset(Control.PRESET_FULL_RECT)
		w_ico.mouse_filter = Control.MOUSE_FILTER_IGNORE
		b.add_child(w_ico)
		b.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
		var sx_start: float = -194.0 + float(s_idx) * 132.0
		b.offset_left = sx_start; b.offset_top = -126
		b.offset_right = sx_start + 124.0; b.offset_bottom = -80
		style_hud_btn(b, Color(0.10, 0.13, 0.18, 0.86), Color(0.55, 0.62, 0.72, 0.8), 12)
		var slot_name: String = str(s[1])
		slot_buttons[slot_name] = b
		b.pressed.connect(func():
			if edit_hud_mode: return
			var p: Dictionary = get_player()
			if not p.is_empty() and p["alive"] and p["weapons"].get(slot_name, null) != null:
				if p["slot"] == slot_name:
					begin_inspect("")
				else:
					p["slot"] = slot_name
					p["reload_timer"] = 0.0
					bolt_timer = 0.0
					rescoping_level = 0
					scope_level = 0
					apply_scope_state()
					update_gun_visual(p)
		)
		hud_root.add_child(b)
		register_movable("slot_" + slot_name, b)
		s_idx += 1

	# HUD Edit Panel (Drag + Size + Opacity)
	hud_edit_panel = PanelContainer.new()
	hud_edit_panel.add_theme_stylebox_override("panel", make_panel_style())
	hud_edit_panel.set_anchors_preset(Control.PRESET_TOP_WIDE)
	hud_edit_panel.offset_left = 40; hud_edit_panel.offset_right = -40
	hud_edit_panel.offset_top = 18; hud_edit_panel.offset_bottom = 148
	hud_edit_panel.visible = false
	ui_layer.add_child(hud_edit_panel)

	var evbox := VBoxContainer.new()
	evbox.add_theme_constant_override("separation", 8)
	hud_edit_panel.add_child(evbox)

	lbl_hud_sel = Label.new()
	lbl_hud_sel.text = "Нажми на кнопку и перетащи. Выбрано: FIRE"
	lbl_hud_sel.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_hud_sel.add_theme_font_size_override("font_size", 15)
	evbox.add_child(lbl_hud_sel)

	var e_row := HBoxContainer.new()
	e_row.alignment = BoxContainer.ALIGNMENT_CENTER
	e_row.add_theme_constant_override("separation", 8)
	evbox.add_child(e_row)

	var edit_btns := [
		["Размер -", func(): adjust_hud_scale(-0.12)],
		["Размер +", func(): adjust_hud_scale(0.12)],
		["Прозр. -", func(): adjust_hud_alpha(-0.15)],
		["Прозр. +", func(): adjust_hud_alpha(0.15)]
	]
	for eb in edit_btns:
		var b := Button.new()
		b.text = str(eb[0])
		b.custom_minimum_size = Vector2(96, 38)
		style_hud_btn(b, Color(0.16, 0.20, 0.28, 0.95), Color(0.45, 0.65, 0.88, 0.8), 13)
		b.pressed.connect(eb[1])
		e_row.add_child(b)

	var btn_save_hud := Button.new()
	btn_save_hud.text = "Сохранить"
	btn_save_hud.custom_minimum_size = Vector2(110, 38)
	style_hud_btn(btn_save_hud, Color(0.15, 0.55, 0.25, 0.95), Color(0.4, 0.95, 0.5, 1.0), 14)
	btn_save_hud.pressed.connect(func():
		edit_hud_mode = false
		hud_edit_panel.visible = false
		btn_plant.visible = false
		btn_defuse.position = btn_plant.position
		save_hud_layout()
		show_menu()
	)
	e_row.add_child(btn_save_hud)

	var btn_reset_hud := Button.new()
	btn_reset_hud.text = "Сброс"
	btn_reset_hud.custom_minimum_size = Vector2(88, 38)
	style_hud_btn(btn_reset_hud, Color(0.65, 0.2, 0.2, 0.95), Color(1.0, 0.4, 0.4, 1.0), 14)
	btn_reset_hud.pressed.connect(reset_hud_layout)
	e_row.add_child(btn_reset_hud)

	joy_bg = ColorRect.new()
	joy_bg.size = Vector2(110, 110)
	joy_bg.color = Color(1, 1, 1, 0.18)
	joy_bg.visible = false
	joy_bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hud_root.add_child(joy_bg)

	joy_knob = ColorRect.new()
	joy_knob.size = Vector2(44, 44)
	joy_knob.color = Color(1, 1, 1, 0.5)
	joy_knob.position = Vector2(33, 33)
	joy_knob.mouse_filter = Control.MOUSE_FILTER_IGNORE
	joy_bg.add_child(joy_knob)

	# Spectator Switch Bar (Teammates + Enemies)
	spectate_bar = PanelContainer.new()
	spectate_bar.add_theme_stylebox_override("panel", make_panel_style())
	spectate_bar.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	spectate_bar.offset_left = -220; spectate_bar.offset_right = 220
	spectate_bar.offset_top = -94; spectate_bar.offset_bottom = -38
	spectate_bar.visible = false
	ui_layer.add_child(spectate_bar)
	var sp_hb := HBoxContainer.new()
	sp_hb.add_theme_constant_override("separation", 8)
	spectate_bar.add_child(sp_hb)
	var btn_sp_prev := Button.new()
	btn_sp_prev.text = "< ПРЕД"
	btn_sp_prev.custom_minimum_size = Vector2(96, 40)
	style_hud_btn(btn_sp_prev, Color(0.16, 0.22, 0.32, 0.95), Color(0.45, 0.72, 1.0, 0.9), 13)
	btn_sp_prev.pressed.connect(func(): cycle_spectate(-1))
	sp_hb.add_child(btn_sp_prev)
	spectate_lbl = Label.new()
	spectate_lbl.text = "НАБЛЮДЕНИЕ"
	spectate_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	spectate_lbl.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	spectate_lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	spectate_lbl.add_theme_font_size_override("font_size", 14)
	sp_hb.add_child(spectate_lbl)
	var btn_sp_next := Button.new()
	btn_sp_next.text = "СЛЕД >"
	btn_sp_next.custom_minimum_size = Vector2(96, 40)
	style_hud_btn(btn_sp_next, Color(0.16, 0.22, 0.32, 0.95), Color(0.45, 0.72, 1.0, 0.9), 13)
	btn_sp_next.pressed.connect(func(): cycle_spectate(1))
	sp_hb.add_child(btn_sp_next)

	# CS2 Fullscreen Main Menu (Top Bar + Open Home Agent Showcase + Play Map Cards)
	menu_panel = PanelContainer.new()
	var msb := StyleBoxEmpty.new()
	menu_panel.add_theme_stylebox_override("panel", msb)
	menu_panel.set_anchors_preset(Control.PRESET_FULL_RECT)
	ui_layer.add_child(menu_panel)

	var mv := VBoxContainer.new()
	mv.set_anchors_preset(Control.PRESET_FULL_RECT)
	mv.add_theme_constant_override("separation", 0)
	menu_panel.add_child(mv)

	# Top CS2 Navigation Bar
	var top_bar := PanelContainer.new()
	var tb_sb := StyleBoxFlat.new()
	tb_sb.bg_color = Color(0.05, 0.07, 0.10, 0.88)
	tb_sb.border_color = Color(0.28, 0.34, 0.44, 0.55)
	tb_sb.border_width_bottom = 1
	tb_sb.set_content_margin_all(6)
	top_bar.add_theme_stylebox_override("panel", tb_sb)
	top_bar.custom_minimum_size = Vector2(0, 50)
	mv.add_child(top_bar)

	var top_nav := HBoxContainer.new()
	top_nav.add_theme_constant_override("separation", 8)
	top_bar.add_child(top_nav)

	for ico_info in [["⌂", "home"], ["⚙", "cfg"]]:
		var ib := Button.new()
		ib.text = str(ico_info[0])
		ib.custom_minimum_size = Vector2(44, 36)
		style_hud_btn(ib, Color(0.10, 0.13, 0.18, 0.85), Color(0.38, 0.45, 0.56, 0.55), 18)
		var ikey: String = str(ico_info[1])
		ib.pressed.connect(func(): switch_menu_tab(ikey))
		top_nav.add_child(ib)

	var nav_spacer_l := Control.new()
	nav_spacer_l.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	top_nav.add_child(nav_spacer_l)

	for tab_info in [["home", "ГЛАВНАЯ"], ["play", "ИГРАТЬ"], ["inv", "ИНВЕНТАРЬ"], ["shop", "МАГАЗИН"], ["profile", "ПРОФИЛЬ"], ["ch", "ПРИЦЕЛ"], ["cfg", "НАСТРОЙКИ"]]:
		var tb := Button.new()
		tb.text = str(tab_info[1])
		tb.custom_minimum_size = Vector2(106, 36)
		var tkey: String = str(tab_info[0])
		menu_tab_btns[tkey] = tb
		tb.pressed.connect(func(): switch_menu_tab(tkey))
		top_nav.add_child(tb)

	var nav_spacer_r := Control.new()
	nav_spacer_r.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	top_nav.add_child(nav_spacer_r)

	var logo := Label.new()
	logo.text = "CS2"
	logo.add_theme_font_size_override("font_size", 18)
	logo.modulate = Color(1.0, 0.68, 0.18)
	top_nav.add_child(logo)

	var content_area := Control.new()
	content_area.size_flags_vertical = Control.SIZE_EXPAND_FILL
	content_area.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	mv.add_child(content_area)

	# TAB 0: HOME (Open CS2 Agent Showcase!)
	var home_view := Control.new()
	home_view.set_anchors_preset(Control.PRESET_FULL_RECT)
	home_view.mouse_filter = Control.MOUSE_FILTER_IGNORE
	content_area.add_child(home_view)
	menu_tab_views["home"] = home_view

	var home_bl := HBoxContainer.new()
	home_bl.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	home_bl.offset_left = 20; home_bl.offset_top = -68; home_bl.offset_right = 420; home_bl.offset_bottom = -16
	home_bl.add_theme_constant_override("separation", 8)
	home_view.add_child(home_bl)

	var h_ct := Button.new()
	h_ct.text = "CT"
	h_ct.custom_minimum_size = Vector2(56, 44)
	style_hud_btn(h_ct, Color(0.12, 0.42, 0.72, 0.90), Color(0.35, 0.8, 1.0, 0.95), 15)
	h_ct.pressed.connect(func():
		player_team = "CT"
		refresh_menu_styles()
		rebuild_menu_agent()
	)
	home_bl.add_child(h_ct)

	var h_t := Button.new()
	h_t.text = "T"
	h_t.custom_minimum_size = Vector2(56, 44)
	style_hud_btn(h_t, Color(0.65, 0.40, 0.08, 0.90), Color(1.0, 0.72, 0.2, 0.95), 15)
	h_t.pressed.connect(func():
		player_team = "T"
		refresh_menu_styles()
		rebuild_menu_agent()
	)
	home_bl.add_child(h_t)

	home_map_lbl = Label.new()
	home_map_lbl.text = "КАРТА: " + str(MAPS[current_map]["title"]).to_upper()
	home_map_lbl.add_theme_font_size_override("font_size", 14)
	home_map_lbl.modulate = Color(0.92, 0.94, 0.98)
	home_bl.add_child(home_map_lbl)

	var home_br := HBoxContainer.new()
	home_br.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	home_br.offset_left = -360; home_br.offset_top = -72; home_br.offset_right = -20; home_br.offset_bottom = -16
	home_br.alignment = BoxContainer.ALIGNMENT_END
	home_br.add_theme_constant_override("separation", 10)
	home_view.add_child(home_br)

	var home_play_btn := Button.new()
	home_play_btn.text = "ИГРАТЬ"
	home_play_btn.custom_minimum_size = Vector2(180, 52)
	style_hud_btn(home_play_btn, Color(0.16, 0.58, 0.24, 0.96), Color(0.45, 0.96, 0.55, 1.0), 20)
	home_play_btn.pressed.connect(func(): switch_menu_tab("play"))
	home_br.add_child(home_play_btn)

	# TAB 1: PLAY (CS2 Vertical Map Cards + Mode Bar + GO)
	var play_panel := PanelContainer.new()
	var glass_sb := StyleBoxFlat.new()
	glass_sb.bg_color = Color(0.05, 0.07, 0.10, 0.84)
	glass_sb.set_content_margin_all(12)
	play_panel.add_theme_stylebox_override("panel", glass_sb)
	play_panel.set_anchors_preset(Control.PRESET_FULL_RECT)
	play_panel.visible = false
	content_area.add_child(play_panel)
	menu_tab_views["play"] = play_panel

	var play_view := VBoxContainer.new()
	play_view.add_theme_constant_override("separation", 10)
	play_panel.add_child(play_view)

	var mode_row := HBoxContainer.new()
	mode_row.add_theme_constant_override("separation", 8)
	play_view.add_child(mode_row)
	for md in [
		["1v1", "1 на 1", 1],
		["2v2", "Напарники 2v2", 2],
		["5v5", "Соревновательный 5v5", 5],
		["10v10", "Обычный 10v10", 10],
		["train", "Тренировка / Бхоп", 1]
	]:
		var sb := Button.new()
		sb.text = str(md[1])
		sb.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		sb.custom_minimum_size = Vector2(0, 38)
		var m_key: String = str(md[0])
		var s_val: int = int(md[2])
		size_btns[m_key] = sb
		sb.pressed.connect(func():
			game_mode = m_key
			team_size = s_val
			refresh_menu_styles()
		)
		mode_row.add_child(sb)

	var play_body := HBoxContainer.new()
	play_body.size_flags_vertical = Control.SIZE_EXPAND_FILL
	play_body.add_theme_constant_override("separation", 12)
	play_view.add_child(play_body)

	var play_side := VBoxContainer.new()
	play_side.custom_minimum_size = Vector2(210, 0)
	play_side.add_theme_constant_override("separation", 8)
	play_body.add_child(play_side)

	var lbl_side := Label.new()
	lbl_side.text = "СТОРОНА И СЛОЖНОСТЬ"
	lbl_side.add_theme_font_size_override("font_size", 11)
	lbl_side.modulate = Color(0.68, 0.74, 0.84)
	play_side.add_child(lbl_side)

	btn_pick_t = Button.new()
	btn_pick_t.text = "ТЕРРОРИСТЫ (T)"
	btn_pick_t.custom_minimum_size = Vector2(0, 40)
	btn_pick_t.pressed.connect(func():
		player_team = "T"
		refresh_menu_styles()
		rebuild_menu_agent()
	)
	play_side.add_child(btn_pick_t)

	btn_pick_ct = Button.new()
	btn_pick_ct.text = "СПЕЦНАЗ (CT)"
	btn_pick_ct.custom_minimum_size = Vector2(0, 40)
	btn_pick_ct.pressed.connect(func():
		player_team = "CT"
		refresh_menu_styles()
		rebuild_menu_agent()
	)
	play_side.add_child(btn_pick_ct)

	for df in [["Боты: Лёгкие", "easy"], ["Боты: Средние", "normal"], ["Боты: Сложные", "hard"]]:
		var db := Button.new()
		db.text = str(df[0])
		db.custom_minimum_size = Vector2(0, 36)
		var d_key: String = str(df[1])
		diff_btns[d_key] = db
		db.pressed.connect(func():
			difficulty = d_key
			refresh_menu_styles()
		)
		play_side.add_child(db)

	btn_resume = Button.new()
	btn_resume.text = "ПРОДОЛЖИТЬ МАТЧ"
	btn_resume.custom_minimum_size = Vector2(0, 40)
	style_hud_btn(btn_resume, Color(0.85, 0.45, 0.1, 0.92), Color(1.0, 0.75, 0.3, 1.0), 13)
	btn_resume.visible = false
	btn_resume.pressed.connect(func():
		menu_panel.visible = false
		if hud_root != null:
			hud_root.visible = true
		phase = "LIVE"
		if player_cam != null:
			player_cam.current = true
		if not OS.has_feature("mobile"):
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	)
	play_side.add_child(btn_resume)

	var map_scroll := ScrollContainer.new()
	map_scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	map_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	map_scroll.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	play_body.add_child(map_scroll)
	var map_row := HBoxContainer.new()
	map_row.add_theme_constant_override("separation", 10)
	map_scroll.add_child(map_row)
	for mid in ["dust2", "mirage", "inferno", "nuke", "overpass", "ancient", "anubis", "vertigo", "train", "cache", "cobblestone", "office", "italy", "aim_map"]:
		var card := Button.new()
		card.custom_minimum_size = Vector2(142, 240)
		card.clip_contents = true
		var art := MapCardArt.new()
		art.map_id = mid
		art.main_ref = self
		art.set_anchors_preset(Control.PRESET_FULL_RECT)
		art.mouse_filter = Control.MOUSE_FILTER_IGNORE
		card.add_child(art)
		var pfx: String = "cs_" if (mid in ["office", "italy"]) else ("aim_" if mid == "aim_map" else "de_")
		var mlbl := Label.new()
		mlbl.text = (pfx + ("botz" if mid == "aim_map" else mid)).to_upper()
		mlbl.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
		mlbl.offset_top = -34; mlbl.offset_bottom = -8
		mlbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		mlbl.add_theme_font_size_override("font_size", 13)
		mlbl.mouse_filter = Control.MOUSE_FILTER_IGNORE
		card.add_child(mlbl)
		var mkey: String = mid
		map_btns[mkey] = card
		card.pressed.connect(func():
			current_map = mkey
			rebuild_map(current_map)
			refresh_menu_styles()
		)
		map_row.add_child(card)

	var play_footer := HBoxContainer.new()
	play_footer.alignment = BoxContainer.ALIGNMENT_END
	play_view.add_child(play_footer)
	var btn_start := Button.new()
	btn_start.text = "GO  ·  НАЧАТЬ ПОИСК"
	btn_start.custom_minimum_size = Vector2(260, 50)
	style_hud_btn(btn_start, Color(0.16, 0.58, 0.24, 0.96), Color(0.45, 0.96, 0.55, 1.0), 18)
	btn_start.pressed.connect(begin_matchmaking_search)
	play_footer.add_child(btn_start)

	var sub_panel := PanelContainer.new()
	sub_panel.add_theme_stylebox_override("panel", glass_sb)
	sub_panel.set_anchors_preset(Control.PRESET_FULL_RECT)
	sub_panel.visible = false
	content_area.add_child(sub_panel)
	var sub_mv := VBoxContainer.new()
	sub_panel.add_child(sub_mv)

	# TAB 2: INVENTORY (CS2 Loadout & Skins)
	var inv_view := HBoxContainer.new()
	inv_view.add_theme_constant_override("separation", 12)
	inv_view.custom_minimum_size = Vector2(0, 420)
	inv_view.visible = false
	sub_mv.add_child(inv_view)
	menu_tab_views["inv"] = inv_view

	var inv_scroll := ScrollContainer.new()
	inv_scroll.custom_minimum_size = Vector2(215, 410)
	inv_view.add_child(inv_scroll)

	inv_weapon_list = VBoxContainer.new()
	inv_weapon_list.add_theme_constant_override("separation", 6)
	inv_scroll.add_child(inv_weapon_list)

	var inv_right := VBoxContainer.new()
	inv_right.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	inv_right.add_theme_constant_override("separation", 8)
	inv_view.add_child(inv_right)

	inv_preview_lbl = Label.new()
	inv_preview_lbl.add_theme_font_size_override("font_size", 18)
	inv_preview_lbl.modulate = Color(1.0, 0.78, 0.3)
	inv_right.add_child(inv_preview_lbl)

	var skin_scroll := ScrollContainer.new()
	skin_scroll.custom_minimum_size = Vector2(0, 360)
	skin_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	inv_right.add_child(skin_scroll)

	inv_skin_grid = GridContainer.new()
	inv_skin_grid.columns = 2
	inv_skin_grid.add_theme_constant_override("h_separation", 8)
	inv_skin_grid.add_theme_constant_override("v_separation", 8)
	skin_scroll.add_child(inv_skin_grid)

	# TAB 2.5: SHOP (20 Cases x 10 Skins, 20 Coins/Case, +5 Coins/Win)
	var shop_view := VBoxContainer.new()
	shop_view.add_theme_constant_override("separation", 8)
	shop_view.custom_minimum_size = Vector2(0, 420)
	shop_view.visible = false
	sub_mv.add_child(shop_view)

	menu_tab_views["shop"] = shop_view

	# TAB: PROFILE + PROMO CODES
	var profile_view := VBoxContainer.new()
	profile_view.add_theme_constant_override("separation", 10)
	profile_view.custom_minimum_size = Vector2(0, 420)
	profile_view.visible = false
	sub_mv.add_child(profile_view)
	menu_tab_views["profile"] = profile_view

	var prof_title := Label.new()
	prof_title.text = "ПРОФИЛЬ ИГРОКА"
	prof_title.add_theme_font_size_override("font_size", 20)
	prof_title.modulate = Color(1.0, 0.78, 0.28)
	profile_view.add_child(prof_title)

	var name_row := HBoxContainer.new()
	name_row.add_theme_constant_override("separation", 8)
	profile_view.add_child(name_row)
	var name_lbl := Label.new()
	name_lbl.text = "Никнейм:"
	name_lbl.add_theme_font_size_override("font_size", 14)
	name_row.add_child(name_lbl)
	profile_name_edit = LineEdit.new()
	profile_name_edit.placeholder_text = "Ваш ник"
	profile_name_edit.text = player_username
	profile_name_edit.max_length = 16
	profile_name_edit.custom_minimum_size = Vector2(220, 36)
	profile_name_edit.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	profile_name_edit.text_submitted.connect(func(t: String):
		player_username = t.strip_edges()
		if player_username.is_empty():
			player_username = "Player"
		save_settings()
		refresh_profile_ui()
	)
	name_row.add_child(profile_name_edit)
	var save_name_btn := Button.new()
	save_name_btn.text = "Сохранить"
	save_name_btn.custom_minimum_size = Vector2(110, 36)
	style_hud_btn(save_name_btn, Color(0.16, 0.45, 0.28, 0.95), Color(0.4, 0.9, 0.5, 0.7), 13)
	save_name_btn.pressed.connect(func():
		player_username = profile_name_edit.text.strip_edges()
		if player_username.is_empty():
			player_username = "Player"
		if player_username.length() > 16:
			player_username = player_username.substr(0, 16)
		profile_name_edit.text = player_username
		save_settings()
		refresh_profile_ui()
		play_tone(660.0, 0.08, 0.12, 0.0, true)
	)
	name_row.add_child(save_name_btn)

	var av_lbl := Label.new()
	av_lbl.text = "Аватар:"
	av_lbl.add_theme_font_size_override("font_size", 14)
	profile_view.add_child(av_lbl)

	profile_avatar_grid = GridContainer.new()
	profile_avatar_grid.columns = 6
	profile_avatar_grid.add_theme_constant_override("h_separation", 8)
	profile_avatar_grid.add_theme_constant_override("v_separation", 8)
	profile_view.add_child(profile_avatar_grid)

	profile_coins_lbl = Label.new()
	profile_coins_lbl.add_theme_font_size_override("font_size", 15)
	profile_coins_lbl.modulate = Color(1.0, 0.85, 0.3)
	profile_view.add_child(profile_coins_lbl)

	profile_stats_lbl = Label.new()
	profile_stats_lbl.add_theme_font_size_override("font_size", 13)
	profile_stats_lbl.modulate = Color(0.8, 0.85, 0.92)
	profile_view.add_child(profile_stats_lbl)

	var promo_sep := Label.new()
	promo_sep.text = "——— ПРОМОКОДЫ ———"
	promo_sep.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	promo_sep.add_theme_font_size_override("font_size", 16)
	promo_sep.modulate = Color(0.7, 0.75, 0.9)
	profile_view.add_child(promo_sep)

	var promo_row := HBoxContainer.new()
	promo_row.add_theme_constant_override("separation", 8)
	profile_view.add_child(promo_row)
	promo_input = LineEdit.new()
	promo_input.placeholder_text = "Введите промокод..."
	promo_input.custom_minimum_size = Vector2(240, 38)
	promo_input.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	promo_row.add_child(promo_input)
	var promo_btn := Button.new()
	promo_btn.text = "Активировать"
	promo_btn.custom_minimum_size = Vector2(140, 38)
	style_hud_btn(promo_btn, Color(0.22, 0.32, 0.55, 0.95), Color(0.55, 0.7, 1.0, 0.8), 13)
	promo_btn.pressed.connect(redeem_promo_code)
	promo_row.add_child(promo_btn)

	promo_status_lbl = Label.new()
	promo_status_lbl.text = "Доступные: welcome, skinpack, fpsboost, developer"
	promo_status_lbl.add_theme_font_size_override("font_size", 12)
	promo_status_lbl.modulate = Color(0.65, 0.7, 0.8)
	profile_view.add_child(promo_status_lbl)

	var hint := Label.new()
	hint.text = "Заработок: +%d монета/убийство, +%d за победу в матче. Кейс: %d монет." % [KILL_COINS, MATCH_WIN_COINS, CASE_PRICE]
	hint.add_theme_font_size_override("font_size", 12)
	hint.modulate = Color(0.55, 0.6, 0.7)
	profile_view.add_child(hint)


	shop_coins_lbl = Label.new()
	shop_coins_lbl.add_theme_font_size_override("font_size", 16)
	shop_coins_lbl.modulate = Color(1.0, 0.82, 0.25)
	shop_view.add_child(shop_coins_lbl)

	var shop_split := HBoxContainer.new()
	shop_split.add_theme_constant_override("separation", 8)
	shop_split.size_flags_vertical = Control.SIZE_EXPAND_FILL
	shop_view.add_child(shop_split)

	var case_scroll := ScrollContainer.new()
	case_scroll.custom_minimum_size = Vector2(210, 310)
	shop_split.add_child(case_scroll)

	shop_case_list = VBoxContainer.new()
	shop_case_list.add_theme_constant_override("separation", 5)
	case_scroll.add_child(shop_case_list)

	var drop_scroll := ScrollContainer.new()
	drop_scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	drop_scroll.custom_minimum_size = Vector2(0, 310)
	shop_split.add_child(drop_scroll)

	shop_drop_list = VBoxContainer.new()
	shop_drop_list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	shop_drop_list.add_theme_constant_override("separation", 4)
	drop_scroll.add_child(shop_drop_list)

	shop_result_lbl = Label.new()
	shop_result_lbl.text = "Выбери кейс (10 скинов от пистолетов до ножей)"
	shop_result_lbl.add_theme_font_size_override("font_size", 13)
	shop_result_lbl.modulate = Color(0.85, 0.90, 0.98)
	shop_view.add_child(shop_result_lbl)

	shop_open_btn = Button.new()
	shop_open_btn.text = "ОТКРЫТЬ КЕЙС (20 МОНЕТ)"
	shop_open_btn.custom_minimum_size = Vector2(0, 44)
	shop_open_btn.pressed.connect(open_selected_case)
	shop_view.add_child(shop_open_btn)

	# TAB 3: CROSSHAIR (Dedicated CS2 Crosshair Tab with Live Preview & Sliders)
	var ch_view := VBoxContainer.new()
	ch_view.add_theme_constant_override("separation", 10)
	ch_view.visible = false
	sub_mv.add_child(ch_view)
	menu_tab_views["ch"] = ch_view

	var ch_prev_panel := PanelContainer.new()
	ch_prev_panel.custom_minimum_size = Vector2(0, 120)
	ch_prev_panel.add_theme_stylebox_override("panel", make_panel_style())
	ch_view.add_child(ch_prev_panel)
	ch_preview_box = Control.new()
	ch_preview_box.set_anchors_preset(Control.PRESET_FULL_RECT)
	ch_prev_panel.add_child(ch_preview_box)

	cfg_ch_lbl = Label.new()
	cfg_ch_lbl.add_theme_font_size_override("font_size", 15)
	ch_view.add_child(cfg_ch_lbl)

	var ch_row1 := HBoxContainer.new()
	ch_row1.add_theme_constant_override("separation", 8)
	ch_view.add_child(ch_row1)
	for ci in range(CROSSHAIR_COLORS.size()):
		var cb := Button.new()
		cb.text = str(CROSSHAIR_COLORS[ci][0])
		cb.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		cb.custom_minimum_size = Vector2(0, 38)
		var c_idx: int = ci
		style_hud_btn(cb, Color(0.14, 0.18, 0.24, 0.9), CROSSHAIR_COLORS[ci][1], 13)
		cb.pressed.connect(func():
			crosshair_color_idx = c_idx
			rebuild_crosshair()
			save_settings()
			refresh_settings_ui()
		)
		ch_row1.add_child(cb)

	var ch_sz_sl := HSlider.new()
	ch_sz_sl.min_value = 4.0; ch_sz_sl.max_value = 18.0; ch_sz_sl.step = 1.0
	ch_sz_sl.value = crosshair_size
	ch_sz_sl.custom_minimum_size = Vector2(0, 28)
	ch_sz_sl.value_changed.connect(func(v: float):
		crosshair_size = v
		rebuild_crosshair()
		save_settings()
		refresh_settings_ui()
	)
	ch_view.add_child(ch_sz_sl)

	var ch_gap_sl := HSlider.new()
	ch_gap_sl.min_value = 1.0; ch_gap_sl.max_value = 12.0; ch_gap_sl.step = 0.5
	ch_gap_sl.value = crosshair_gap
	ch_gap_sl.custom_minimum_size = Vector2(0, 28)
	ch_gap_sl.value_changed.connect(func(v: float):
		crosshair_gap = v
		rebuild_crosshair()
		save_settings()
		refresh_settings_ui()
	)
	ch_view.add_child(ch_gap_sl)

	var btn_ch_dot := Button.new()
	btn_ch_dot.text = "ЦЕНТРАЛЬНАЯ ТОЧКА (ВКЛ / ВЫКЛ)"
	btn_ch_dot.custom_minimum_size = Vector2(0, 40)
	style_hud_btn(btn_ch_dot, Color(0.14, 0.18, 0.24, 0.9), Color(0.55, 0.65, 0.78, 0.8), 14)
	btn_ch_dot.pressed.connect(func():
		crosshair_dot = not crosshair_dot
		rebuild_crosshair()
		save_settings()
		refresh_settings_ui()
	)
	ch_view.add_child(btn_ch_dot)

	# TAB 4: SETTINGS (Scrollable: Sensitivity, SFX, Music, FOV, Invert Y, FPS, Standoff HUD)
	var cfg_scroll := ScrollContainer.new()
	cfg_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	cfg_scroll.visible = false
	sub_mv.add_child(cfg_scroll)
	menu_tab_views["cfg"] = cfg_scroll

	var cfg_view := VBoxContainer.new()
	cfg_view.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	cfg_view.add_theme_constant_override("separation", 8)
	cfg_scroll.add_child(cfg_view)

	cfg_sens_lbl = Label.new()
	cfg_sens_lbl.add_theme_font_size_override("font_size", 14)
	cfg_view.add_child(cfg_sens_lbl)

	cfg_sens_slider = HSlider.new()
	cfg_sens_slider.min_value = 0.2
	cfg_sens_slider.max_value = 3.0
	cfg_sens_slider.step = 0.05
	cfg_sens_slider.value = look_sensitivity
	cfg_sens_slider.custom_minimum_size = Vector2(0, 28)
	cfg_sens_slider.value_changed.connect(func(v: float):
		look_sensitivity = v
		save_settings()
		refresh_settings_ui()
	)
	cfg_view.add_child(cfg_sens_slider)

	cfg_sfx_lbl = Label.new()
	cfg_sfx_lbl.add_theme_font_size_override("font_size", 14)
	cfg_view.add_child(cfg_sfx_lbl)

	cfg_sfx_slider = HSlider.new()
	cfg_sfx_slider.min_value = 0.0
	cfg_sfx_slider.max_value = 1.0
	cfg_sfx_slider.step = 0.05
	cfg_sfx_slider.value = sfx_vol
	cfg_sfx_slider.custom_minimum_size = Vector2(0, 28)
	cfg_sfx_slider.value_changed.connect(func(v: float):
		sfx_vol = v
		save_settings()
		refresh_settings_ui()
	)
	cfg_view.add_child(cfg_sfx_slider)

	cfg_music_lbl = Label.new()
	cfg_music_lbl.add_theme_font_size_override("font_size", 14)
	cfg_view.add_child(cfg_music_lbl)

	cfg_music_slider = HSlider.new()
	cfg_music_slider.min_value = 0.0
	cfg_music_slider.max_value = 1.0
	cfg_music_slider.step = 0.05
	cfg_music_slider.value = menu_music_vol
	cfg_music_slider.custom_minimum_size = Vector2(0, 28)
	cfg_music_slider.value_changed.connect(func(v: float):
		menu_music_vol = v
		save_settings()
		refresh_settings_ui()
	)
	cfg_view.add_child(cfg_music_slider)

	cfg_fov_lbl = Label.new()
	cfg_fov_lbl.add_theme_font_size_override("font_size", 14)
	cfg_view.add_child(cfg_fov_lbl)

	cfg_fov_slider = HSlider.new()
	cfg_fov_slider.min_value = 65.0
	cfg_fov_slider.max_value = 105.0
	cfg_fov_slider.step = 1.0
	cfg_fov_slider.value = fov_val
	cfg_fov_slider.custom_minimum_size = Vector2(0, 28)
	cfg_fov_slider.value_changed.connect(func(v: float):
		fov_val = v
		apply_scope_state()
		save_settings()
		refresh_settings_ui()
	)
	cfg_view.add_child(cfg_fov_slider)

	var toggle_row := HBoxContainer.new()
	toggle_row.add_theme_constant_override("separation", 8)
	cfg_view.add_child(toggle_row)

	cfg_invert_btn = Button.new()
	cfg_invert_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	cfg_invert_btn.custom_minimum_size = Vector2(0, 38)
	cfg_invert_btn.pressed.connect(func():
		invert_y = not invert_y
		save_settings()
		refresh_settings_ui()
	)
	toggle_row.add_child(cfg_invert_btn)

	cfg_fps_btn = Button.new()
	cfg_fps_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	cfg_fps_btn.custom_minimum_size = Vector2(0, 38)
	cfg_fps_btn.pressed.connect(func():
		show_fps = not show_fps
		save_settings()
		refresh_settings_ui()
	)
	toggle_row.add_child(cfg_fps_btn)

	var bullet_row := HBoxContainer.new()
	bullet_row.add_theme_constant_override("separation", 8)
	cfg_view.add_child(bullet_row)

	cfg_tracers_btn = Button.new()
	cfg_tracers_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	cfg_tracers_btn.custom_minimum_size = Vector2(0, 38)
	cfg_tracers_btn.pressed.connect(func():
		show_bullet_tracers = not show_bullet_tracers
		save_settings()
		refresh_settings_ui()
	)
	bullet_row.add_child(cfg_tracers_btn)

	cfg_impacts_btn = Button.new()
	cfg_impacts_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	cfg_impacts_btn.custom_minimum_size = Vector2(0, 38)
	cfg_impacts_btn.pressed.connect(func():
		show_bullet_impacts = not show_bullet_impacts
		save_settings()
		refresh_settings_ui()
	)
	bullet_row.add_child(cfg_impacts_btn)

	var gfx_lbl := Label.new()
	gfx_lbl.text = "Качество графики (FPS):"
	gfx_lbl.add_theme_font_size_override("font_size", 14)
	cfg_view.add_child(gfx_lbl)

	var gfx_row := HBoxContainer.new()
	gfx_row.add_theme_constant_override("separation", 8)
	cfg_view.add_child(gfx_row)
	for gf in [["Низкая", "low"], ["Средняя", "medium"], ["Высокая", "high"]]:
		var gb2 := Button.new()
		gb2.text = str(gf[0])
		gb2.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		gb2.custom_minimum_size = Vector2(0, 42)
		var gk: String = str(gf[1])
		cfg_gfx_btns[gk] = gb2
		gb2.pressed.connect(func():
			graphics_quality = gk
			apply_graphics_settings()
			save_settings()
			refresh_settings_ui()
		)
		gfx_row.add_child(gb2)

	cfg_bright_lbl = Label.new()
	cfg_bright_lbl.add_theme_font_size_override("font_size", 14)
	cfg_view.add_child(cfg_bright_lbl)

	cfg_bright_slider = HSlider.new()
	cfg_bright_slider.min_value = 0.65
	cfg_bright_slider.max_value = 1.45
	cfg_bright_slider.step = 0.05
	cfg_bright_slider.value = brightness_val
	cfg_bright_slider.custom_minimum_size = Vector2(0, 30)
	cfg_bright_slider.value_changed.connect(func(v: float):
		brightness_val = v
		apply_graphics_settings()
		save_settings()
		refresh_settings_ui()
	)
	cfg_view.add_child(cfg_bright_slider)

	cfg_crouch_btn = Button.new()
	cfg_crouch_btn.custom_minimum_size = Vector2(0, 42)
	cfg_crouch_btn.pressed.connect(func():
		crouch_hold = not crouch_hold
		is_crouching = false
		save_settings()
		refresh_settings_ui()
	)
	cfg_view.add_child(cfg_crouch_btn)

	var btn_hud_edit := Button.new()
	btn_hud_edit.text = "НАСТРОИТЬ УПРАВЛЕНИЕ (STANDOFF HUD)"
	btn_hud_edit.custom_minimum_size = Vector2(0, 44)
	style_hud_btn(btn_hud_edit, Color(0.82, 0.42, 0.1, 0.95), Color(1.0, 0.75, 0.28, 1.0), 14)
	btn_hud_edit.pressed.connect(func():
		menu_panel.visible = false
		if hud_root != null:
			hud_root.visible = true
		edit_hud_mode = true
		hud_edit_panel.visible = true
		btn_plant.visible = true
		select_hud_edit_key("fire")
	)
	cfg_view.add_child(btn_hud_edit)

	switch_menu_tab("home")
	refresh_menu_styles()
	refresh_inventory_ui()
	refresh_shop_ui()
	refresh_settings_ui()

	# Standoff 2-style Radial Buy Wheel Panel
	buy_panel = PanelContainer.new()
	buy_panel.add_theme_stylebox_override("panel", make_panel_style())
	buy_panel.set_anchors_preset(Control.PRESET_CENTER)
	buy_panel.offset_left = -355; buy_panel.offset_right = 355
	buy_panel.offset_top = -255; buy_panel.offset_bottom = 255
	buy_panel.visible = false
	ui_layer.add_child(buy_panel)

	var bv := VBoxContainer.new()
	bv.add_theme_constant_override("separation", 8)
	buy_panel.add_child(bv)

	buy_money_lbl = Label.new()
	buy_money_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	buy_money_lbl.add_theme_font_size_override("font_size", 22)
	bv.add_child(buy_money_lbl)

	var cat_row := HBoxContainer.new()
	cat_row.alignment = BoxContainer.ALIGNMENT_CENTER
	cat_row.add_theme_constant_override("separation", 6)
	bv.add_child(cat_row)
	for cat_info in [["pistols", "ПИСТОЛЕТЫ"], ["smg", "ПП/ДРОБ"], ["rifles", "ВИНТОВКИ"], ["snipers", "СНАЙП."], ["nades", "ГРАНАТЫ"], ["gear", "БРОНЯ"]]:
		var cb := Button.new()
		cb.text = str(cat_info[1])
		cb.custom_minimum_size = Vector2(106, 38)
		style_hud_btn(cb, Color(0.14, 0.18, 0.25, 0.92), Color(1.0, 0.68, 0.18, 0.85), 14)
		var c_key: String = str(cat_info[0])
		cb.pressed.connect(func():
			buy_cat = c_key
			open_buy_menu()
		)
		cat_row.add_child(cb)

	buy_wheel_ctrl = Control.new()
	buy_wheel_ctrl.custom_minimum_size = Vector2(670, 360)
	bv.add_child(buy_wheel_ctrl)

	var btn_close_buy := Button.new()
	btn_close_buy.text = "ЗАКРЫТЬ МАГАЗИН"
	btn_close_buy.custom_minimum_size = Vector2(0, 42)
	style_hud_btn(btn_close_buy, Color(0.55, 0.18, 0.18, 0.92), Color(1.0, 0.45, 0.45, 0.9), 15)
	btn_close_buy.pressed.connect(close_buy_menu)
	bv.add_child(btn_close_buy)

	# Team Selection Overlay at the start of the match/round (CS2 / Standoff 2 style)
	team_select_panel = PanelContainer.new()
	team_select_panel.add_theme_stylebox_override("panel", msb)
	team_select_panel.set_anchors_preset(Control.PRESET_CENTER)
	team_select_panel.offset_left = -310; team_select_panel.offset_right = 310
	team_select_panel.offset_top = -170; team_select_panel.offset_bottom = 170
	team_select_panel.visible = false
	ui_layer.add_child(team_select_panel)

	var tsv := VBoxContainer.new()
	tsv.add_theme_constant_override("separation", 14)
	team_select_panel.add_child(tsv)

	# CS2 Matchmaking Search Overlay (3-5 seconds)
	search_panel = PanelContainer.new()
	var s_sb := StyleBoxFlat.new()
	s_sb.bg_color = Color(0.06, 0.09, 0.13, 0.95)
	s_sb.border_color = Color(0.28, 0.78, 0.38, 0.95)
	s_sb.set_border_width_all(2)
	s_sb.set_corner_radius_all(8)
	s_sb.set_content_margin_all(18)
	search_panel.add_theme_stylebox_override("panel", s_sb)
	search_panel.set_anchors_preset(Control.PRESET_CENTER)
	search_panel.offset_left = -220; search_panel.offset_right = 220
	search_panel.offset_top = -85; search_panel.offset_bottom = 85
	search_panel.visible = false
	ui_layer.add_child(search_panel)
	var sv := VBoxContainer.new()
	sv.add_theme_constant_override("separation", 10)
	search_panel.add_child(sv)
	search_lbl = Label.new()
	search_lbl.text = "ПОИСК ИГРЫ..."
	search_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	search_lbl.add_theme_font_size_override("font_size", 18)
	search_lbl.modulate = Color(0.45, 0.96, 0.55)
	sv.add_child(search_lbl)
	var s_cancel := Button.new()
	s_cancel.text = "ОТМЕНИТЬ ПОИСК"
	s_cancel.custom_minimum_size = Vector2(0, 38)
	style_hud_btn(s_cancel, Color(0.55, 0.16, 0.16, 0.92), Color(0.95, 0.45, 0.45, 0.9), 14)
	s_cancel.pressed.connect(func():
		is_searching_match = false
		search_panel.visible = false
		menu_panel.visible = true
	)
	sv.add_child(s_cancel)

	# CS2 Map-Specific Loading Screen
	loading_panel = PanelContainer.new()
	var l_sb := StyleBoxFlat.new()
	l_sb.bg_color = Color(0.04, 0.05, 0.08, 0.98)
	loading_panel.add_theme_stylebox_override("panel", l_sb)
	loading_panel.set_anchors_preset(Control.PRESET_FULL_RECT)
	loading_panel.visible = false
	ui_layer.add_child(loading_panel)

	var lv := VBoxContainer.new()
	lv.set_anchors_preset(Control.PRESET_FULL_RECT)
	lv.add_theme_constant_override("separation", 12)
	loading_panel.add_child(lv)

	loading_tip_lbl = Label.new()
	loading_tip_lbl.text = "ℹ Совет: Используйте радар в углу экрана, чтобы видеть направление к плентам A и B."
	loading_tip_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	loading_tip_lbl.add_theme_font_size_override("font_size", 13)
	loading_tip_lbl.modulate = Color(0.85, 0.88, 0.94)
	lv.add_child(loading_tip_lbl)

	var l_card := HBoxContainer.new()
	l_card.size_flags_vertical = Control.SIZE_EXPAND_FILL
	l_card.add_theme_constant_override("separation", 18)
	lv.add_child(l_card)

	loading_map_ctrl = LoadingMapOverview.new()
	loading_map_ctrl.main_ref = self
	loading_map_ctrl.custom_minimum_size = Vector2(360, 280)
	loading_map_ctrl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	l_card.add_child(loading_map_ctrl)

	var l_info := VBoxContainer.new()
	l_info.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	l_info.add_theme_constant_override("separation", 10)
	l_card.add_child(l_info)

	loading_title_lbl = Label.new()
	loading_title_lbl.text = str(MAPS[current_map]["title"])
	loading_title_lbl.add_theme_font_size_override("font_size", 28)
	l_info.add_child(loading_title_lbl)

	loading_sub_lbl = Label.new()
	loading_sub_lbl.text = "Соревновательный · Сценарий с закладкой бомбы"
	loading_sub_lbl.add_theme_font_size_override("font_size", 14)
	loading_sub_lbl.modulate = Color(0.75, 0.80, 0.88)
	l_info.add_child(loading_sub_lbl)

	var l_rules := Label.new()
	l_rules.text = "• Каждый раунд покупайте оружие на заработанные деньги\n• Атакуйте или защищайте точки закладки A и B\n• Матч с ботами до %d побед" % WIN_ROUNDS
	l_rules.add_theme_font_size_override("font_size", 13)
	l_rules.modulate = Color(0.68, 0.72, 0.80)
	l_info.add_child(l_rules)

	loading_pct_lbl = Label.new()
	loading_pct_lbl.text = "Загрузка карты... 0%"
	loading_pct_lbl.add_theme_font_size_override("font_size", 14)
	loading_pct_lbl.modulate = Color(0.45, 0.92, 0.55)
	l_info.add_child(loading_pct_lbl)

	loading_bar = ProgressBar.new()
	loading_bar.custom_minimum_size = Vector2(0, 18)
	loading_bar.max_value = 100.0
	l_info.add_child(loading_bar)

	var ts_title := Label.new()
	ts_title.text = "ВЫБЕРИТЕ СТОРОНУ"
	ts_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	ts_title.add_theme_font_size_override("font_size", 24)
	ts_title.modulate = Color(1.0, 0.72, 0.22)
	tsv.add_child(ts_title)

	var ts_row := HBoxContainer.new()
	ts_row.add_theme_constant_override("separation", 16)
	ts_row.size_flags_vertical = Control.SIZE_EXPAND_FILL
	tsv.add_child(ts_row)

	var ts_t := Button.new()
	ts_t.text = "ТЕРРОРИСТЫ (T)\nАтака · Установка C4"
	ts_t.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	ts_t.custom_minimum_size = Vector2(0, 170)
	style_hud_btn(ts_t, Color(0.55, 0.34, 0.08, 0.94), Color(1.0, 0.72, 0.2, 1.0), 19)
	ts_t.pressed.connect(func(): confirm_team_and_start("T"))
	ts_row.add_child(ts_t)

	var ts_ct := Button.new()
	ts_ct.text = "СПЕЦНАЗ (CT)\nЗащита · Обезвреживание"
	ts_ct.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	ts_ct.custom_minimum_size = Vector2(0, 170)
	style_hud_btn(ts_ct, Color(0.10, 0.35, 0.62, 0.94), Color(0.35, 0.80, 1.0, 1.0), 19)
	ts_ct.pressed.connect(func(): confirm_team_and_start("CT"))
	ts_row.add_child(ts_ct)

func switch_menu_tab(tab_key: String) -> void:
	active_menu_tab = tab_key
	for k in menu_tab_views.keys():
		menu_tab_views[k].visible = (str(k) == tab_key)
	if tab_key == "profile":
		refresh_profile_ui()
	if tab_key == "shop":
		refresh_shop_ui()
	if dev_panel != null:
		dev_panel.visible = dev_mode and (tab_key == "profile")
	if menu_tab_views.has("inv"):
		var sub_p := menu_tab_views["inv"].get_parent().get_parent() as Control
		if sub_p != null:
			sub_p.visible = (tab_key in ["inv", "shop", "profile", "ch", "cfg"])
	for k in menu_tab_btns.keys():
		var sel: bool = (str(k) == tab_key)
		style_hud_btn(menu_tab_btns[k], Color(0.22, 0.28, 0.38, 0.95) if sel else Color(0.10, 0.13, 0.18, 0.85), Color(1.0, 0.68, 0.18, 1.0) if sel else Color(0.35, 0.4, 0.48, 0.5), 12)

func refresh_inventory_ui() -> void:
	if inv_weapon_list == null or inv_skin_grid == null:
		return
	for c in inv_weapon_list.get_children():
		c.queue_free()
	for c in inv_skin_grid.get_children():
		c.queue_free()

	var all_w := ["gloves", "huntsman", "butterfly", "karambit", "bayonet", "talon", "skeleton", "ursus", "knife", "ak47", "m4a4", "m4a1s", "sg553", "aug", "galil", "famas", "awp", "ssg08", "scar20", "g3sg1", "negev", "p90", "mp7", "mp5sd", "mac10", "mp9", "nova", "sawedoff", "mag7", "xm1014", "deagle", "usps", "p2000", "glock", "p250", "fiveseven", "tec9", "cz75", "dualies"]
	for wid in all_w:
		var b := Button.new()
		var is_eq_knife: bool = (wid == equipped_knife)
		var tag: String = " [ЭКИП]" if (is_eq_knife or wid == "gloves") else ""
		b.text = ("Перчатки" if wid == "gloves" else str(WEAPONS[wid]["name"])) + tag
		b.custom_minimum_size = Vector2(195, 36)
		var sel: bool = (wid == inv_selected_weapon)
		style_hud_btn(b, Color(0.24, 0.30, 0.42, 0.95) if sel else Color(0.11, 0.14, 0.20, 0.88), Color(1.0, 0.68, 0.18, 1.0) if sel else Color(0.35, 0.42, 0.52, 0.55), 13)
		var w_copy: String = wid
		b.pressed.connect(func():
			inv_selected_weapon = w_copy
			if w_copy != "gloves" and WEAPONS[w_copy]["slot"] == "knife":
				equipped_knife = w_copy
				var p: Dictionary = get_player()
				if not p.is_empty():
					p["weapons"]["knife"]["id"] = equipped_knife
					if p["slot"] == "knife":
						update_gun_visual(p)
				save_settings()
			refresh_inventory_ui()
			rebuild_menu_agent()
		)
		inv_weapon_list.add_child(b)

	if inv_selected_weapon == "gloves":
		var cur_g: Dictionary = GLOVE_SKINS.get(equipped_glove, GLOVE_SKINS["default"])
		inv_preview_lbl.text = "Перчатки  |  Скин: %s" % str(cur_g["name"])
		for gk_id in GLOVE_SKINS.keys():
			var gk: Dictionary = GLOVE_SKINS[gk_id]
			var sb := Button.new()
			sb.text = str(gk["name"])
			sb.custom_minimum_size = Vector2(235, 44)
			var eq: bool = (str(gk_id) == equipped_glove)
			style_hud_btn(sb, Color(0.22, 0.26, 0.34, 0.96) if eq else Color(0.11, 0.13, 0.18, 0.90), Color(1.0, 0.85, 0.25, 1.0) if eq else gk["rarity"], 14)
			var g_copy: String = str(gk_id)
			sb.pressed.connect(func():
				equipped_glove = g_copy
				save_settings()
				var p: Dictionary = get_player()
				if not p.is_empty():
					update_gun_visual(p)
				play_tone(720.0, 0.05, 0.14, 0.0, true)
				refresh_inventory_ui()
				rebuild_menu_agent()
			)
			inv_skin_grid.add_child(sb)
	else:
		var cur_skin: String = str(equipped_skins.get(inv_selected_weapon, "default"))
		inv_preview_lbl.text = "%s  |  Скин: %s" % [WEAPONS[inv_selected_weapon]["name"], SKINS[cur_skin]["name"]]

		var w_skins: Array = WEAPON_SKINS.get(inv_selected_weapon, ["default"])
		for sk_id in w_skins:
			var sk: Dictionary = SKINS[sk_id]
			var sb := Button.new()
			var drop_cnt: int = int(unlocked_skins.get(inv_selected_weapon + ":" + str(sk_id), 0))
			sb.text = str(sk["name"]) + (" [x%d]" % drop_cnt if drop_cnt > 0 else "")
			sb.custom_minimum_size = Vector2(235, 44)
			var eq: bool = (str(sk_id) == cur_skin)
			var rcol: Color = sk["rarity"]
			style_hud_btn(sb, Color(0.22, 0.26, 0.34, 0.96) if eq else Color(0.11, 0.13, 0.18, 0.90), Color(1.0, 0.85, 0.25, 1.0) if eq else rcol, 14)
			var s_copy: String = str(sk_id)
			sb.pressed.connect(func():
				equipped_skins[inv_selected_weapon] = s_copy
				save_settings()
				var p: Dictionary = get_player()
				if not p.is_empty():
					update_gun_visual(p)
				play_tone(720.0, 0.05, 0.14, 0.0, true)
				refresh_inventory_ui()
				rebuild_menu_agent()
			)
			inv_skin_grid.add_child(sb)


func refresh_shop_ui() -> void:
	if shop_coins_lbl == null or shop_case_list == null or shop_drop_list == null:
		return
	if infinite_coins:
		shop_coins_lbl.text = "МОНЕТЫ: ∞   |   Кейс: бесплатно (DEV)   |   Победа: +%d" % MATCH_WIN_COINS
	else:
		shop_coins_lbl.text = "МОНЕТЫ: %d   |   Кейс: %d монет   |   Убийство: +%d  |  Победа: +%d" % [coins, CASE_PRICE, KILL_COINS, MATCH_WIN_COINS]
	for c in shop_case_list.get_children():
		c.queue_free()
	for c in shop_drop_list.get_children():
		c.queue_free()

	for i in CASES.size():
		var cs: Dictionary = CASES[i]
		var cb := Button.new()
		cb.text = "%d. %s" % [i + 1, str(cs["name"])]
		cb.custom_minimum_size = Vector2(195, 34)
		var sel: bool = (i == shop_selected_case)
		style_hud_btn(cb, Color(0.24, 0.30, 0.42, 0.95) if sel else Color(0.11, 0.14, 0.20, 0.88), cs["color"] if sel else Color(0.35, 0.42, 0.52, 0.55), 12)
		var idx_copy: int = i
		cb.pressed.connect(func():
			shop_selected_case = idx_copy
			refresh_shop_ui()
		)
		shop_case_list.add_child(cb)

	var cur_cs: Dictionary = CASES[clampi(shop_selected_case, 0, CASES.size() - 1)]
	var drops: Array = cur_cs["drops"]
	for j in drops.size():
		var pair: Array = drops[j]
		var wid: String = str(pair[0])
		var sk_id: String = str(pair[1])
		var wname: String = str(WEAPONS[wid]["name"])
		var sk: Dictionary = SKINS[sk_id]
		var dl := Button.new()
		var cnt: int = int(unlocked_skins.get(wid + ":" + sk_id, 0))
		dl.text = "%d. %s | %s%s" % [j + 1, wname, str(sk["name"]), " [x%d]" % cnt if cnt > 0 else ""]
		dl.custom_minimum_size = Vector2(0, 30)
		dl.disabled = true
		style_hud_btn(dl, Color(0.12, 0.14, 0.19, 0.90), sk["rarity"], 11)
		shop_drop_list.add_child(dl)

	if shop_open_btn != null:
		var can_open: bool = infinite_coins or coins >= CASE_PRICE
		shop_open_btn.disabled = (not can_open) or roulette_active
		if infinite_coins:
			shop_open_btn.text = "ОТКРЫТЬ «%s» (∞)" % str(cur_cs["name"])
		else:
			shop_open_btn.text = "ОТКРЫТЬ «%s» (%d МОНЕТ)" % [str(cur_cs["name"]), CASE_PRICE]
		style_hud_btn(shop_open_btn, Color(0.16, 0.54, 0.24, 0.96) if can_open else Color(0.22, 0.16, 0.16, 0.85), Color(1.0, 0.78, 0.22, 1.0) if can_open else Color(0.5, 0.35, 0.35, 0.6), 14)

func open_selected_case() -> void:
	if roulette_active:
		return
	var price: int = 0 if infinite_coins else CASE_PRICE
	if not infinite_coins and coins < CASE_PRICE:
		play_tone(220.0, 0.08, 0.16, 0.0, true)
		if shop_result_lbl != null:
			shop_result_lbl.text = "Недостаточно монет!"
			shop_result_lbl.modulate = Color(1.0, 0.35, 0.30)
		return
	if not infinite_coins:
		coins -= CASE_PRICE
	roulette_case_idx = clampi(shop_selected_case, 0, CASES.size() - 1)
	var cur_cs: Dictionary = CASES[roulette_case_idx]
	var drops: Array = cur_cs["drops"]
	var weights := [220, 190, 160, 120, 100, 80, 55, 38, 25, 12]
	var roll: int = randi() % 1000
	var acc: int = 0
	var pick_idx: int = 0
	for i in drops.size():
		acc += int(weights[mini(i, weights.size() - 1)])
		if roll < acc:
			pick_idx = i
			break
	roulette_target_idx = pick_idx
	var pair: Array = drops[pick_idx]
	roulette_result_wid = str(pair[0])
	roulette_result_skin = str(pair[1])
	start_roulette_animation(cur_cs, drops, pick_idx)
	save_settings()
	refresh_shop_ui()

func start_roulette_animation(case_data: Dictionary, drops: Array, target_idx: int) -> void:
	if roulette_panel == null:
		build_roulette_ui()
	roulette_active = true
	roulette_timer = 0.0
	roulette_duration = 4.0 + randf() * 0.6
	roulette_speed = 32.0 + randf() * 8.0
	roulette_offset = 0.0
	roulette_items.clear()
	for c in roulette_strip.get_children():
		c.queue_free()
	# Build long strip: repeat drops many times, land on target near end
	var repeats: int = 8
	var item_w: float = 118.0
	for r in repeats:
		for i in drops.size():
			var pair: Array = drops[i]
			var wid: String = str(pair[0])
			var sk_id: String = str(pair[1])
			var cell := PanelContainer.new()
			cell.custom_minimum_size = Vector2(item_w, 150)
			var sb := StyleBoxFlat.new()
			var rar: Color = SKINS.get(sk_id, {}).get("rarity", Color(0.5, 0.5, 0.5))
			sb.bg_color = Color(0.08, 0.09, 0.12, 0.96)
			sb.border_color = rar
			sb.set_border_width_all(3)
			sb.set_corner_radius_all(6)
			sb.set_content_margin_all(6)
			cell.add_theme_stylebox_override("panel", sb)
			var vb := VBoxContainer.new()
			vb.alignment = BoxContainer.ALIGNMENT_CENTER
			cell.add_child(vb)
			var name_l := Label.new()
			name_l.text = str(WEAPONS.get(wid, {}).get("name", wid))
			name_l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			name_l.add_theme_font_size_override("font_size", 12)
			name_l.modulate = Color(0.92, 0.94, 0.98)
			vb.add_child(name_l)
			var sk_l := Label.new()
			sk_l.text = str(SKINS.get(sk_id, {}).get("name", sk_id))
			sk_l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			sk_l.add_theme_font_size_override("font_size", 13)
			sk_l.modulate = rar
			vb.add_child(sk_l)
			var bar := ColorRect.new()
			bar.custom_minimum_size = Vector2(0, 8)
			bar.color = rar
			vb.add_child(bar)
			roulette_strip.add_child(cell)
			roulette_items.append({"wid": wid, "sk": sk_id, "idx": i})
	# Position so target lands under center marker after spin
	var land_cycle: int = repeats - 2
	var land_pos: float = float(land_cycle * drops.size() + target_idx) * item_w
	var center_pad: float = 320.0  # approx half panel
	roulette_offset = 0.0
	roulette_strip.position.x = 40.0
	# Store target land as property via meta
	roulette_panel.set_meta("land_x", -(land_pos - center_pad + item_w * 0.5))
	roulette_panel.set_meta("item_w", item_w)
	roulette_title_lbl.text = "Открытие: %s" % str(case_data.get("name", "Case"))
	roulette_hint_lbl.text = "Крутим рулетку..."
	roulette_hint_lbl.modulate = Color(1.0, 0.85, 0.35)
	roulette_panel.visible = true
	play_tone(440.0, 0.06, 0.12, 0.0, true)

func build_roulette_ui() -> void:
	roulette_panel = PanelContainer.new()
	roulette_panel.visible = false
	roulette_panel.z_index = 80
	roulette_panel.set_anchors_preset(Control.PRESET_FULL_RECT)
	var dim := StyleBoxFlat.new()
	dim.bg_color = Color(0.02, 0.03, 0.05, 0.82)
	roulette_panel.add_theme_stylebox_override("panel", dim)
	ui_layer.add_child(roulette_panel)

	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	roulette_panel.add_child(center)

	var box := PanelContainer.new()
	box.custom_minimum_size = Vector2(720, 280)
	var bsb := StyleBoxFlat.new()
	bsb.bg_color = Color(0.07, 0.09, 0.13, 0.98)
	bsb.border_color = Color(1.0, 0.72, 0.18, 0.95)
	bsb.set_border_width_all(2)
	bsb.set_corner_radius_all(10)
	bsb.set_content_margin_all(14)
	box.add_theme_stylebox_override("panel", bsb)
	center.add_child(box)

	var vb := VBoxContainer.new()
	vb.add_theme_constant_override("separation", 10)
	box.add_child(vb)

	roulette_title_lbl = Label.new()
	roulette_title_lbl.text = "Открытие кейса"
	roulette_title_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	roulette_title_lbl.add_theme_font_size_override("font_size", 20)
	roulette_title_lbl.modulate = Color(1.0, 0.78, 0.28)
	vb.add_child(roulette_title_lbl)

	var clip := Control.new()
	clip.custom_minimum_size = Vector2(680, 160)
	clip.clip_contents = true
	vb.add_child(clip)

	# Center marker
	var marker := ColorRect.new()
	marker.color = Color(1.0, 0.85, 0.2, 1.0)
	marker.size = Vector2(4, 160)
	marker.position = Vector2(338, 0)
	marker.z_index = 5
	clip.add_child(marker)

	roulette_strip = HBoxContainer.new()
	roulette_strip.add_theme_constant_override("separation", 0)
	roulette_strip.position = Vector2(40, 5)
	clip.add_child(roulette_strip)

	roulette_hint_lbl = Label.new()
	roulette_hint_lbl.text = ""
	roulette_hint_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	roulette_hint_lbl.add_theme_font_size_override("font_size", 16)
	vb.add_child(roulette_hint_lbl)

func update_roulette(delta: float) -> void:
	if not roulette_active or roulette_panel == null or not roulette_panel.visible:
		return
	roulette_timer += delta
	var t: float = clampf(roulette_timer / roulette_duration, 0.0, 1.0)
	# Ease-out cubic
	var ease_t: float = 1.0 - pow(1.0 - t, 3.0)
	var land_x: float = float(roulette_panel.get_meta("land_x", -2000.0))
	var start_x: float = 40.0
	roulette_strip.position.x = lerpf(start_x, land_x, ease_t)
	# Tick sound
	if int(roulette_timer * 18.0) != int((roulette_timer - delta) * 18.0) and t < 0.92:
		play_tone(320.0 + t * 200.0, 0.02, 0.06, 0.0, true)
	if t >= 1.0:
		finish_roulette()

func finish_roulette() -> void:
	roulette_active = false
	var wid: String = roulette_result_wid
	var sk_id: String = roulette_result_skin
	var key: String = wid + ":" + sk_id
	unlocked_skins[key] = int(unlocked_skins.get(key, 0)) + 1
	equipped_skins[wid] = sk_id
	if WEAPONS.get(wid, {}).get("slot", "") == "knife":
		equipped_knife = wid
	total_cases_opened += 1
	save_settings()
	var p: Dictionary = get_player()
	if not p.is_empty():
		if WEAPONS.get(wid, {}).get("slot", "") == "knife":
			p["weapons"]["knife"]["id"] = equipped_knife
		update_gun_visual(p)
	var rar: Color = SKINS.get(sk_id, {}).get("rarity", Color(1, 1, 1))
	if shop_result_lbl != null:
		shop_result_lbl.text = "ВЫПАЛО: %s | %s!" % [WEAPONS.get(wid, {}).get("name", wid), SKINS.get(sk_id, {}).get("name", sk_id)]
		shop_result_lbl.modulate = rar
	roulette_hint_lbl.text = "Получено: %s — %s" % [WEAPONS.get(wid, {}).get("name", wid), SKINS.get(sk_id, {}).get("name", sk_id)]
	roulette_hint_lbl.modulate = rar
	play_tone(920.0, 0.18, 0.28, 1400.0, true)
	refresh_shop_ui()
	refresh_inventory_ui()
	rebuild_menu_agent()
	# Auto-close after short delay via timer state
	roulette_timer = -1.5  # negative = wait to hide

func hide_roulette_if_ready(delta: float) -> void:
	if roulette_panel == null or not roulette_panel.visible:
		return
	if roulette_active:
		return
	if roulette_timer < 0.0:
		roulette_timer += delta
		if roulette_timer >= 0.0:
			roulette_panel.visible = false


func refresh_profile_ui() -> void:
	if profile_name_edit != null and profile_name_edit.text != player_username:
		profile_name_edit.text = player_username
	if profile_coins_lbl != null:
		if infinite_coins:
			profile_coins_lbl.text = "Монеты: ∞  (режим разработчика)"
		else:
			profile_coins_lbl.text = "Монеты: %d" % coins
	if profile_stats_lbl != null:
		profile_stats_lbl.text = "Убийств: %d  |  Побед: %d  |  Кейсов открыто: %d  |  Ник: %s" % [total_kills_stat, total_wins_stat, total_cases_opened, player_username]
	if profile_avatar_grid == null:
		return
	for c in profile_avatar_grid.get_children():
		c.queue_free()
	for i in AVATAR_COLORS.size():
		var ab := Button.new()
		ab.custom_minimum_size = Vector2(52, 52)
		var letter: String = player_username.substr(0, 1).to_upper() if not player_username.is_empty() else "P"
		ab.text = letter
		var sel: bool = (i == player_avatar)
		var col: Color = AVATAR_COLORS[i]
		style_hud_btn(ab, col if sel else col.darkened(0.45), Color(1, 1, 1, 0.95) if sel else Color(0.5, 0.5, 0.55, 0.5), 18)
		var idx_copy: int = i
		ab.pressed.connect(func():
			player_avatar = idx_copy
			save_settings()
			refresh_profile_ui()
			play_tone(520.0, 0.05, 0.08, 0.0, true)
		)
		profile_avatar_grid.add_child(ab)
	if dev_mode and (dev_panel == null or not is_instance_valid(dev_panel)):
		build_dev_panel()
	if dev_panel != null:
		dev_panel.visible = dev_mode and (active_menu_tab == "profile")

func redeem_promo_code() -> void:
	if promo_input == null:
		return
	var code: String = promo_input.text.strip_edges().to_lower()
	if code.is_empty():
		promo_status_lbl.text = "Введите промокод"
		promo_status_lbl.modulate = Color(1.0, 0.5, 0.4)
		return
	if not PROMO_CODES.has(code):
		promo_status_lbl.text = "Неверный промокод"
		promo_status_lbl.modulate = Color(1.0, 0.4, 0.35)
		play_tone(200.0, 0.1, 0.15, 0.0, true)
		return
	var info: Dictionary = PROMO_CODES[code]
	var ptype: String = str(info.get("type", ""))
	if ptype != "dev" and used_promos.get(code, false):
		promo_status_lbl.text = "Этот промокод уже использован"
		promo_status_lbl.modulate = Color(1.0, 0.7, 0.3)
		return
	if ptype == "coins":
		var amt: int = int(info.get("amount", 0))
		coins += amt
		used_promos[code] = true
		promo_status_lbl.text = "Активировано: +%d монет!" % amt
		promo_status_lbl.modulate = Color(0.4, 1.0, 0.5)
		play_tone(880.0, 0.12, 0.2, 1200.0, true)
	elif ptype == "gfx_low":
		graphics_quality = "low"
		apply_graphics_settings()
		used_promos[code] = true
		promo_status_lbl.text = "Графика: Низкая (больше FPS)"
		promo_status_lbl.modulate = Color(0.5, 0.85, 1.0)
		play_tone(700.0, 0.1, 0.15, 0.0, true)
		refresh_settings_ui()
	elif ptype == "dev":
		infinite_coins = true
		dev_mode = true
		coins = maxi(coins, 999999)
		promo_status_lbl.text = "Режим разработчика: ∞ монет + панель"
		promo_status_lbl.modulate = Color(1.0, 0.55, 0.95)
		play_tone(1100.0, 0.15, 0.25, 1600.0, true)
		build_dev_panel()
	else:
		promo_status_lbl.text = "Неизвестный тип промокода"
		promo_status_lbl.modulate = Color(1.0, 0.4, 0.35)
		return
	promo_input.text = ""
	save_settings()
	refresh_profile_ui()
	refresh_shop_ui()

func _dev_add_coins() -> void:
	coins += 1000
	save_settings()
	refresh_shop_ui()
	refresh_profile_ui()

func _dev_free_case() -> void:
	var old_inf: bool = infinite_coins
	infinite_coins = true
	open_selected_case()
	infinite_coins = old_inf or infinite_coins

func _dev_unlock_all_skins() -> void:
	for wid in WEAPON_SKINS.keys():
		for sk in WEAPON_SKINS[wid]:
			var k2: String = str(wid) + ":" + str(sk)
			unlocked_skins[k2] = maxi(1, int(unlocked_skins.get(k2, 0)))
	save_settings()
	refresh_inventory_ui()
	refresh_shop_ui()

func _dev_disable_infinite() -> void:
	infinite_coins = false
	save_settings()
	refresh_profile_ui()
	refresh_shop_ui()

func _dev_hide_panel() -> void:
	if dev_panel != null:
		dev_panel.visible = false

func build_dev_panel() -> void:
	if dev_panel != null and is_instance_valid(dev_panel):
		dev_panel.visible = true
		return
	dev_panel = PanelContainer.new()
	dev_panel.z_index = 40
	var dsb := StyleBoxFlat.new()
	dsb.bg_color = Color(0.12, 0.06, 0.16, 0.95)
	dsb.border_color = Color(0.9, 0.35, 0.85, 0.9)
	dsb.set_border_width_all(2)
	dsb.set_corner_radius_all(8)
	dsb.set_content_margin_all(10)
	dev_panel.add_theme_stylebox_override("panel", dsb)
	dev_panel.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	dev_panel.offset_left = -280
	dev_panel.offset_top = 60
	dev_panel.offset_right = -12
	dev_panel.offset_bottom = 280
	ui_layer.add_child(dev_panel)
	var dv := VBoxContainer.new()
	dv.add_theme_constant_override("separation", 6)
	dev_panel.add_child(dv)
	var dl := Label.new()
	dl.text = "DEV PANEL"
	dl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	dl.add_theme_font_size_override("font_size", 14)
	dl.modulate = Color(1.0, 0.5, 0.95)
	dv.add_child(dl)
	var labels: Array = ["+1000 монет", "Бесплатный кейс", "Разблокировать все скины", "Выкл. ∞ монет", "Скрыть панель"]
	var callables: Array = [_dev_add_coins, _dev_free_case, _dev_unlock_all_skins, _dev_disable_infinite, _dev_hide_panel]
	for i in labels.size():
		var b := Button.new()
		b.text = str(labels[i])
		b.custom_minimum_size = Vector2(0, 32)
		style_hud_btn(b, Color(0.2, 0.1, 0.25, 0.95), Color(0.85, 0.4, 0.9, 0.7), 11)
		b.pressed.connect(callables[i])
		dv.add_child(b)
	dev_panel.visible = dev_mode

func refresh_settings_ui() -> void:
	if cfg_sens_lbl != null:
		cfg_sens_lbl.text = "Чувствительность обзора: %.2fx" % look_sensitivity
	if cfg_sens_slider != null and absf(cfg_sens_slider.value - look_sensitivity) > 0.01:
		cfg_sens_slider.value = look_sensitivity
	if cfg_sfx_lbl != null:
		cfg_sfx_lbl.text = "Громкость звуков (SFX): %d%%" % int(round(sfx_vol * 100.0))
	if cfg_sfx_slider != null and absf(cfg_sfx_slider.value - sfx_vol) > 0.01:
		cfg_sfx_slider.value = sfx_vol
	if cfg_music_lbl != null:
		cfg_music_lbl.text = "Громкость музыки в меню: %d%%" % int(round(menu_music_vol * 100.0))
	if cfg_music_slider != null and absf(cfg_music_slider.value - menu_music_vol) > 0.01:
		cfg_music_slider.value = menu_music_vol
	if cfg_fov_lbl != null:
		cfg_fov_lbl.text = "Поле зрения (FOV): %d°" % int(round(fov_val))
	if cfg_fov_slider != null and absf(cfg_fov_slider.value - fov_val) > 0.5:
		cfg_fov_slider.value = fov_val
	if cfg_invert_btn != null:
		cfg_invert_btn.text = "Инверсия Y: %s" % ("ВКЛ" if invert_y else "ВЫКЛ")
		style_hud_btn(cfg_invert_btn, Color(0.18, 0.45, 0.72, 0.95) if invert_y else Color(0.12, 0.15, 0.20, 0.9), Color(0.4, 0.8, 1.0, 0.95) if invert_y else Color(0.4, 0.45, 0.5, 0.5), 13)
	if cfg_fps_btn != null:
		cfg_fps_btn.text = "Счётчик FPS: %s" % ("ВКЛ" if show_fps else "ВЫКЛ")
		style_hud_btn(cfg_fps_btn, Color(0.16, 0.52, 0.26, 0.95) if show_fps else Color(0.12, 0.15, 0.20, 0.9), Color(0.4, 0.95, 0.5, 0.95) if show_fps else Color(0.4, 0.45, 0.5, 0.5), 13)
	if cfg_tracers_btn != null:
		cfg_tracers_btn.text = "Трассировка: %s" % ("ВКЛ" if show_bullet_tracers else "ВЫКЛ")
		style_hud_btn(cfg_tracers_btn, Color(0.16, 0.52, 0.26, 0.95) if show_bullet_tracers else Color(0.12, 0.15, 0.20, 0.9), Color(0.4, 0.95, 0.5, 0.95) if show_bullet_tracers else Color(0.4, 0.45, 0.5, 0.5), 12)
	if cfg_impacts_btn != null:
		cfg_impacts_btn.text = "Точки пуль: %s" % ("ВКЛ" if show_bullet_impacts else "ВЫКЛ")
		style_hud_btn(cfg_impacts_btn, Color(0.16, 0.52, 0.26, 0.95) if show_bullet_impacts else Color(0.12, 0.15, 0.20, 0.9), Color(0.4, 0.95, 0.5, 0.95) if show_bullet_impacts else Color(0.4, 0.45, 0.5, 0.5), 12)
	for gk in cfg_gfx_btns.keys():
		var sel_g: bool = (str(gk) == graphics_quality)
		style_hud_btn(cfg_gfx_btns[gk], Color(0.18, 0.48, 0.72, 0.95) if sel_g else Color(0.12, 0.15, 0.20, 0.9), Color(0.42, 0.82, 1.0, 0.95) if sel_g else Color(0.4, 0.45, 0.5, 0.5), 14)
	if cfg_bright_lbl != null:
		cfg_bright_lbl.text = "Яркость экрана: %d%%" % int(round(brightness_val * 100.0))
	if cfg_bright_slider != null and absf(cfg_bright_slider.value - brightness_val) > 0.01:
		cfg_bright_slider.value = brightness_val
	if cfg_crouch_btn != null:
		cfg_crouch_btn.text = "Приседание: %s" % ("УДЕРЖАНИЕ" if crouch_hold else "ОДИН КЛИК")
		style_hud_btn(cfg_crouch_btn, Color(0.18, 0.42, 0.68, 0.95) if crouch_hold else Color(0.14, 0.20, 0.30, 0.92), Color(0.45, 0.80, 1.0, 0.95) if crouch_hold else Color(0.55, 0.65, 0.78, 0.65), 13)
	if cfg_ch_lbl != null:
		var cname: String = str(CROSSHAIR_COLORS[crosshair_color_idx % CROSSHAIR_COLORS.size()][0])
		cfg_ch_lbl.text = "Прицел: %s  |  Размер: %d  |  Зазор: %d  |  Точка: %s" % [cname, int(crosshair_size), int(crosshair_gap), "Да" if crosshair_dot else "Нет"]
	if ch_preview_box != null:
		for c in ch_preview_box.get_children():
			c.queue_free()
		var col: Color = CROSSHAIR_COLORS[crosshair_color_idx % CROSSHAIR_COLORS.size()][1]
		var sz := crosshair_size
		var gp := crosshair_gap
		var bars := [
			Rect2(-2 - sz - gp, -1.5, sz, 3),
			Rect2(2 + gp, -1.5, sz, 3),
			Rect2(-1.5, -2 - sz - gp, 3, sz),
			Rect2(-1.5, 2 + gp, 3, sz)
		]
		for br in bars:
			var r := ColorRect.new()
			r.color = col
			r.set_anchors_preset(Control.PRESET_CENTER)
			r.offset_left = br.position.x; r.offset_top = br.position.y
			r.offset_right = br.position.x + br.size.x; r.offset_bottom = br.position.y + br.size.y
			ch_preview_box.add_child(r)
		if crosshair_dot:
			var d := ColorRect.new()
			d.color = col
			d.set_anchors_preset(Control.PRESET_CENTER)
			d.offset_left = -2; d.offset_top = -2; d.offset_right = 2; d.offset_bottom = 2
			ch_preview_box.add_child(d)

func rebuild_menu_agent() -> void:
	if menu_agent_root == null:
		menu_agent_root = Node3D.new()
		menu_agent_root.name = "MenuAgentShowcase"
		add_child(menu_agent_root)
	for c in menu_agent_root.get_children():
		c.queue_free()
	var char_n := Node3D.new()
	char_n.name = "MenuCharModel"
	build_character_model(char_n, player_team)
	menu_agent_root.add_child(char_n)
	var wid := inv_selected_weapon if (inv_selected_weapon != "" and inv_selected_weapon != "gloves") else equipped_knife
	var sk: Dictionary = SKINS.get(str(equipped_skins.get(wid, "default")), SKINS["default"])
	var is_knife := (WEAPONS.has(wid) and str(WEAPONS[wid]["slot"]) == "knife")
	var is_pistol := (wid in ["glock", "usps", "p2000", "p250", "deagle", "fiveseven", "tec9", "cz75", "dualies"])
	var arm_l := char_n.get_node_or_null("ArmL") as Node3D
	var arm_r := char_n.get_node_or_null("ArmR") as Node3D
	if arm_r != null:
		arm_r.rotation_degrees = Vector3(16, 12, -6) if not is_knife else Vector3(22, 10, -8)
	if arm_l != null:
		arm_l.rotation_degrees = Vector3(24, -34, 10) if (not is_knife and not is_pistol) else Vector3(-10, 8, 8)
	var r_hand := Node3D.new()
	# Attach directly to the right glove socket so it NEVER levitates!
	r_hand.position = Vector3(-0.06, -0.23, -0.30)
	r_hand.rotation_degrees = Vector3(-10, 14, 0) if not is_knife else Vector3(48, 8, -8)
	if arm_r != null:
		arm_r.add_child(r_hand)
	else:
		menu_agent_root.add_child(r_hand)
	if is_knife:
		add_gun_cyl(r_hand, 0.016, 0.12, Vector3(0, 0, 0.02), Color(0.14, 0.15, 0.18), 0.3)
		add_gun_part(r_hand, Vector3(0.012, 0.044, 0.22), Vector3(0, 0.016, -0.11), sk["main"], 0.90)
		add_gun_part(r_hand, Vector3(0.018, 0.058, 0.014), Vector3(0, 0.008, -0.02), sk["accent"], 0.78)
	elif wid in ["awp", "ssg08", "scar20", "g3sg1"]:
		add_gun_part(r_hand, Vector3(0.052, 0.072, 0.54), Vector3(0, 0.03, -0.10), sk["main"], float(sk["metal"]))
		add_gun_cyl(r_hand, 0.014, 0.44, Vector3(0, 0.045, -0.54), Color(0.22, 0.24, 0.28), 0.85)
		add_gun_cyl(r_hand, 0.024, 0.22, Vector3(0, 0.095, -0.12), sk["accent"], 0.65)
	elif is_pistol:
		add_gun_part(r_hand, Vector3(0.038, 0.042, 0.20), Vector3(0, 0.04, -0.07), sk["main"], float(sk["metal"]))
		add_gun_part(r_hand, Vector3(0.032, 0.08, 0.045), Vector3(0, -0.01, 0.0), sk["accent"], 0.3, Vector3(-14, 0, 0))
	else:
		add_gun_part(r_hand, Vector3(0.050, 0.064, 0.34), Vector3(0, 0.03, -0.10), sk["main"], float(sk["metal"]))
		add_gun_cyl(r_hand, 0.012, 0.30, Vector3(0, 0.042, -0.38), Color(0.24, 0.26, 0.30), 0.8)
		add_gun_part(r_hand, Vector3(0.034, 0.12, 0.048), Vector3(0, -0.055, -0.14), sk["accent"], float(sk["metal"]), Vector3(-14, 0, 0))

func refresh_menu_styles() -> void:
	for k in map_btns.keys():
		var sel := (str(k) == current_map)
		style_hud_btn(map_btns[k], Color(0.28, 0.34, 0.45, 0.95) if sel else Color(0.12, 0.15, 0.2, 0.85), Color(1.0, 0.72, 0.2, 1.0) if sel else Color(0.4, 0.45, 0.5, 0.5), 14)
	for mk in size_btns.keys():
		var sel := (str(mk) == game_mode)
		style_hud_btn(size_btns[mk], Color(0.28, 0.34, 0.45, 0.95) if sel else Color(0.12, 0.15, 0.2, 0.85), Color(1.0, 0.72, 0.2, 1.0) if sel else Color(0.4, 0.45, 0.5, 0.5), 12)
	style_hud_btn(btn_pick_t, Color(0.65, 0.4, 0.08, 0.9) if player_team == "T" else Color(0.14, 0.18, 0.24, 0.9), Color(1.0, 0.72, 0.2, 1.0) if player_team == "T" else Color(0.4, 0.45, 0.5, 0.6), 15)
	style_hud_btn(btn_pick_ct, Color(0.12, 0.42, 0.7, 0.9) if player_team == "CT" else Color(0.14, 0.18, 0.24, 0.9), Color(0.35, 0.8, 1.0, 1.0) if player_team == "CT" else Color(0.4, 0.45, 0.5, 0.6), 15)
	if home_map_lbl != null and MAPS.has(current_map):
		home_map_lbl.text = "КАРТА: " + str(MAPS[current_map]["title"]).to_upper()
	for k in diff_btns.keys():
		var sel := (str(k) == difficulty)
		style_hud_btn(diff_btns[k], Color(0.25, 0.3, 0.42, 0.95) if sel else Color(0.12, 0.15, 0.2, 0.85), Color(1.0, 0.65, 0.2, 0.95) if sel else Color(0.4, 0.45, 0.5, 0.5), 14)

func show_menu() -> void:
	refresh_shop_ui()
	refresh_profile_ui()
	apply_graphics_settings()
	phase = "MENU"
	menu_panel.visible = true
	buy_panel.visible = false
	if hud_root != null:
		hud_root.visible = false
	btn_resume.visible = match_started
	fire_held = false
	damage_alpha = 0.0
	if damage_rect != null: damage_rect.color.a = 0.0
	death_timer = 0.0
	death_fade_alpha = 0.0
	spectate_id = ""
	if spectate_bar != null: spectate_bar.visible = false
	if death_fade_rect != null: death_fade_rect.color.a = 0.0
	rebuild_menu_agent()
	if menu_cam != null:
		menu_cam.current = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func begin_matchmaking_search() -> void:
	menu_panel.visible = false
	if hud_root != null:
		hud_root.visible = false
	is_searching_match = true
	is_loading_map = false
	search_total = randf_range(3.0, 5.0)
	search_timer = 0.0
	if search_panel != null:
		search_panel.visible = true

func begin_map_loading() -> void:
	is_searching_match = false
	if search_panel != null:
		search_panel.visible = false
	is_loading_map = true
	load_timer = 0.0
	load_total = 1.6
	var m: Dictionary = MAPS[current_map]
	var l_sb := StyleBoxFlat.new()
	l_sb.bg_color = Color(m["wall_col"]).darkened(0.78)
	l_sb.set_content_margin_all(24)
	if loading_panel != null:
		loading_panel.add_theme_stylebox_override("panel", l_sb)
		loading_panel.visible = true
	if loading_map_ctrl != null:
		loading_map_ctrl.map_id = current_map
		loading_map_ctrl.queue_redraw()
	if loading_title_lbl != null:
		loading_title_lbl.text = str(m["title"])
	if loading_sub_lbl != null:
		loading_sub_lbl.text = ("Тренировка / Бхоп" if game_mode == "train" else "Соревновательный (%s)" % game_mode) + " · Сценарий с закладкой бомбы"

func open_team_select() -> void:
	menu_panel.visible = false
	if hud_root != null:
		hud_root.visible = false
	if team_select_panel != null:
		team_select_panel.visible = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func confirm_team_and_start(team_choice: String) -> void:
	player_team = team_choice
	refresh_menu_styles()
	if team_select_panel != null:
		team_select_panel.visible = false
	start_match()

func start_match() -> void:
	rebuild_map(current_map)
	match_started = true
	menu_panel.visible = false
	if team_select_panel != null:
		team_select_panel.visible = false
	score_t = 0
	score_ct = 0
	round_num = 1
	actors.clear()

	if game_mode == "train" and current_map != "aim_map":
		actors.append(make_actor("PLAYER_0", player_team, true, 0))
	elif current_map == "aim_map":
		var bot_cnt: int = maxi(8, team_size) if game_mode == "train" else team_size
		var enemy_team: String = "CT" if player_team == "T" else "T"
		actors.append(make_actor("PLAYER_0", player_team, true, 0))
		if game_mode != "train":
			for i in range(1, team_size):
				actors.append(make_actor("%s_%d" % [player_team, i], player_team, false, i))
		for i in bot_cnt:
			actors.append(make_actor("%s_%d" % [enemy_team, i], enemy_team, false, i))
	else:
		for i in team_size:
			var is_p: bool = (player_team == "T" and i == 0)
			actors.append(make_actor("T_%d" % i, "T", is_p, i))
		for i in team_size:
			var is_p: bool = (player_team == "CT" and i == 0)
			actors.append(make_actor("CT_%d" % i, "CT", is_p, i))

	start_round()

func make_actor(id: String, team: String, is_player: bool, idx: int) -> Dictionary:
	var pistol: String = "glock" if team == "T" else "usps"
	var k_id: String = equipped_knife if is_player else "knife"
	var lanes := ["A_LONG", "A_SHORT", "MID", "B_TUN", "MID"]
	return {
		"id": id,
		"team": team,
		"is_player": is_player,
		"lane": lanes[idx % lanes.size()],
		"hp": 100,
		"armor": 0,
		"alive": true,
		"money": 800,
		"slot": "pistol",
		"weapons": {
			"knife": {"id": k_id, "mag": 0, "res": 0},
			"pistol": {"id": pistol, "mag": WEAPONS[pistol]["mag"], "res": WEAPONS[pistol]["res"]},
			"primary": null
		},
		"grenades": {"he": 0, "flash": 0, "smoke": 0, "molly": 0},
		"fire_cd": 0.0,
		"reload_timer": 0.0,
		"blind_timer": 0.0,
		"target_site": "A" if (idx % 2 == 0) else "B",
		"strafe_dir": 1.0,
		"strafe_timer": 0.0,
		"last_pos": Vector3.ZERO,
		"stuck_timer": 0.0,
		"wp_path": [],
		"wp_step": 0,
		"wp_goal_key": "",
		"wp_offset": Vector2(randf_range(-40.0, 40.0), randf_range(-40.0, 40.0)),
		"anim_t": randf_range(0.0, 6.28),
		"draw_t": 0.65,
		"fire_anim_t": 0.0,
		"node": null
	}

func start_round() -> void:
	if hud_root != null:
		hud_root.visible = true
	for c in world_root.get_children():
		c.queue_free()
	grenades_active.clear()
	smokes_active.clear()
	he_explosions.clear()
	fires_active.clear()
	bullet_tracers.clear()
	bullet_impacts.clear()

	phase = "BUY"
	freeze_timer = 12.0
	buy_timer = BUY_DURATION
	round_timer = 105.0
	action_progress = 0.0
	bomb_state = "CARRIED"
	bomb_timer = 40.0
	bomb_beep_acc = 0.0
	bomb_mesh.visible = false
	fire_held = false
	is_crouching = false
	if btn_crouch != null:
		btn_crouch.modulate = Color(1, 1, 1, float(hud_alphas.get("crouch", 1.0)))

	var sp_zones: Dictionary = MAPS[current_map]["spawns"]
	var t_rect: Rect2 = sp_zones["T"]
	var ct_rect: Rect2 = sp_zones["CT"]

	var ti: int = 0
	var cti: int = 0

	var c4_holder: Dictionary = {}
	if game_mode != "train" and current_map != "aim_map":
		for a in actors:
			if a["team"] == "T" and (c4_holder.is_empty() or a["is_player"]):
				c4_holder = a
	else:
		bomb_state = "NONE" 

	for a in actors:
		a["alive"] = true
		a["hp"] = 100
		a["fire_cd"] = 0.0
		a["reload_timer"] = 0.0
		a["blind_timer"] = 0.0
		a["money"] = 16000 if game_mode == "train" else maxi(800, int(a["money"]))
		a["wp_path"] = []
		a["wp_step"] = 0
		a["wp_goal_key"] = ""
		if not a["is_player"]:
			var roles := ["rush", "lurk", "anchor", "roam"]
			var r_lanes := ["A_LONG", "A_SHORT", "MID", "B_TUN"]
			a["role"] = roles[randi() % roles.size()]
			a["lane"] = r_lanes[randi() % r_lanes.size()]
			a["target_site"] = "A" if randf() < 0.5 else "B"
			a["roam_idx"] = -1
			a["hold_timer"] = 0.0
			a["burst_left"] = 0
			a["burst_pause"] = 0.0

		if a["is_player"]:
			a["weapons"]["knife"]["id"] = equipped_knife

		for s in ["pistol", "primary"]:
			if a["weapons"][s] != null:
				var wd: Dictionary = WEAPONS[a["weapons"][s]["id"]]
				a["weapons"][s]["mag"] = wd["mag"]
				a["weapons"][s]["res"] = wd["res"]
		a["slot"] = "primary" if a["weapons"]["primary"] != null else "pistol"

		if not a["is_player"] and round_num > 1:
			bot_auto_buy(a)

		var idx_in_team: int = ti if a["team"] == "T" else cti
		var cols := 5
		var row: int = idx_in_team / cols
		var col_i: int = idx_in_team % cols
		var base_r: Rect2 = t_rect if a["team"] == "T" else ct_rect
		var sp2 := Vector2(
			base_r.position.x + 80.0 + float(col_i) * ((base_r.size.x - 160.0) / 4.0),
			base_r.position.y + 55.0 + float(row) * 75.0
		)
		if current_map == "aim_map" and game_mode == "train":
			if a["is_player"]:
				sp2 = Vector2(1200.0, 1560.0)
				a["money"] = 16000
			else:
				var col_b: int = idx_in_team % 4
				var row_b: int = idx_in_team / 4
				sp2 = Vector2(720.0 + float(col_b) * 320.0, 680.0 + float(row_b) * 220.0)
		if a["team"] == "T":
			ti += 1
		else:
			cti += 1

		var body := CharacterBody3D.new()
		body.collision_layer = 2
		body.collision_mask = 1
		body.floor_max_angle = deg_to_rad(52.0)
		body.floor_snap_length = 0.35
		var sp_y: float = 0.9
		if get_world_3d() != null:
			var space_st := get_world_3d().direct_space_state
			if space_st != null:
				var rq := PhysicsRayQueryParameters3D.create(to_3d(sp2, 8.0), to_3d(sp2, -2.0), 1)
				var rres := space_st.intersect_ray(rq)
				if not rres.is_empty():
					sp_y = float(rres["position"].y) + 0.92
		body.position = to_3d(sp2, sp_y)
		var col := CollisionShape3D.new()
		var cap := CapsuleShape3D.new()
		cap.radius = 0.42
		cap.height = 1.75
		col.shape = cap
		body.add_child(col)

		if a["is_player"]:
			player_body = body
			player_head = Node3D.new()
			player_head.position = Vector3(0, 0.65, 0)
			body.add_child(player_head)

			player_cam = Camera3D.new()
			player_cam.current = true
			player_head.add_child(player_cam)

			gun_pivot = Node3D.new()
			gun_pivot.position = Vector3(0.17, -0.14, -0.40)
			player_cam.add_child(gun_pivot)
			scope_level = 0
			apply_scope_state()
			update_gun_visual(a)

			if not OS.has_feature("mobile"):
				Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		else:
			build_character_model(body, str(a["team"]))

		world_root.add_child(body)
		a["node"] = body
		if not a["is_player"]:
			update_bot_weapon_mesh(a)
		a["last_pos"] = body.position

	bomb_carrier = c4_holder
	if spectate_bar != null:
		spectate_bar.visible = false
	if menu_agent_root != null:
		menu_agent_root.visible = false
	var mtitle: String = str(MAPS[current_map]["title"])
	if game_mode == "train":
		lbl_banner.text = "%s · ТРЕНИРОВКА (%s)" % [mtitle, "AIM BOTZ" if current_map == "aim_map" else "BHOP"]
	elif current_map == "aim_map":
		lbl_banner.text = "%s · РАУНД %d (%dv%d)" % [mtitle, round_num, team_size, team_size]
	elif player_team == "T":
		lbl_banner.text = "%s · РАУНД %d (%dv%d) · У тебя C4!" % [mtitle, round_num, team_size, team_size]
	else:
		lbl_banner.text = "%s · РАУНД %d (%dv%d) · Защищай A и B!" % [mtitle, round_num, team_size, team_size]

func bot_auto_buy(a: Dictionary) -> void:
	if int(a["money"]) >= 3000 and a["weapons"]["primary"] == null:
		var wid: String = "ak47" if a["team"] == "T" else "m4a1s"
		a["money"] = int(a["money"]) - int(WEAPONS[wid]["price"])
		a["weapons"]["primary"] = {"id": wid, "mag": WEAPONS[wid]["mag"], "res": WEAPONS[wid]["res"]}
		a["slot"] = "primary"
	elif int(a["money"]) >= 1400 and a["weapons"]["primary"] == null:
		a["money"] = int(a["money"]) - int(WEAPONS["mp9"]["price"])
		a["weapons"]["primary"] = {"id": "mp9", "mag": WEAPONS["mp9"]["mag"], "res": WEAPONS["mp9"]["res"]}
		a["slot"] = "primary"
	if int(a["grenades"]["he"]) == 0 and int(a["money"]) >= 300:
		a["money"] = int(a["money"]) - 300
		a["grenades"]["he"] = 1

func get_player() -> Dictionary:
	for a in actors:
		if a["is_player"]:
			return a
	return {}

func get_active_weapon(a: Dictionary) -> Dictionary:
	if a["slot"] == "grenade" and active_grenade_id != "":
		return {"id": "gren_" + active_grenade_id, "mag": 0, "res": 0}
	if a["slot"] == "primary" and a["weapons"]["primary"] != null:
		return a["weapons"]["primary"]
	if a["slot"] == "pistol":
		return a["weapons"]["pistol"]
	return a["weapons"]["knife"]

func toggle_scope() -> void:
	var p: Dictionary = get_player()
	if p.is_empty() or not p["alive"]:
		return
	var wid: String = str(get_active_weapon(p)["id"])
	if wid in ["awp", "ssg08", "scar20", "g3sg1"]:
		scope_level = (scope_level + 1) % 3
	elif wid in ["aug", "sg553"]:
		scope_level = (scope_level + 1) % 2
	else:
		scope_level = 0
	apply_scope_state()
	play_tone(920.0, 0.03, 0.12, 0.0, true)

func apply_graphics_settings() -> void:
	var vp := get_viewport()
	if vp != null:
		# Balance sharpness vs FPS (avoid soap/muddy look)
		if graphics_quality == "low":
			vp.scaling_3d_scale = 0.62
		elif graphics_quality == "medium":
			vp.scaling_3d_scale = 0.82
		else:
			vp.scaling_3d_scale = 1.0
		vp.msaa_3d = Viewport.MSAA_DISABLED
		# FXAA helps edge clarity without heavy cost on GLES
		vp.screen_space_aa = Viewport.SCREEN_SPACE_AA_FXAA if graphics_quality != "low" else Viewport.SCREEN_SPACE_AA_DISABLED
		vp.use_taa = false
		vp.use_debanding = (graphics_quality != "low")
	Engine.max_fps = 50 if graphics_quality == "low" else 60
	if graphics_quality == "low":
		show_bullet_tracers = false
		show_bullet_impacts = false
	if world_env != null and world_env.environment != null:
		var env := world_env.environment
		env.fog_enabled = false
		env.ssao_enabled = false
		env.ssil_enabled = false
		env.sdfgi_enabled = false
		env.glow_enabled = false
		env.adjustment_enabled = true
		env.adjustment_brightness = brightness_val
		env.adjustment_contrast = 1.06 if graphics_quality != "low" else 1.02
		env.ambient_light_energy = clampf(0.62 + (brightness_val - 1.0) * 0.40, 0.40, 1.15)
		env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
		env.tonemap_exposure = 1.05

func apply_scope_state() -> void:
	if player_cam == null:
		return
	var p: Dictionary = get_player()
	var wid: String = str(get_active_weapon(p)["id"]) if not p.is_empty() else ""
	if scope_level == 0 or not (wid in ["awp", "ssg08", "aug", "sg553", "scar20", "g3sg1"]):
		scope_level = 0
		player_cam.fov = fov_val
		if scope_overlay != null: scope_overlay.visible = false
		if gun_pivot != null: gun_pivot.visible = true
		if crosshair_root != null: crosshair_root.visible = true
	elif wid in ["aug", "sg553"]:
		player_cam.fov = 45.0
		if scope_overlay != null: scope_overlay.visible = false
		if gun_pivot != null: gun_pivot.visible = true
		if crosshair_root != null: crosshair_root.visible = true
	else:
		player_cam.fov = 26.0 if scope_level == 1 else 13.0
		if scope_overlay != null: scope_overlay.visible = true
		if gun_pivot != null: gun_pivot.visible = false
		if crosshair_root != null: crosshair_root.visible = false

func _reset_knife_roots() -> void:
	# Put every knife root (and its folding handles) back to the rest pose.
	if gun_pivot == null:
		return
	for rname in ["ButterflyRoot", "KarambitRoot", "TalonRoot", "UrsusRoot", "SkeletonRoot", "M9Root", "StdKnifeRoot", "HuntsmanRoot"]:
		var kn: Node3D = gun_pivot.get_node_or_null(rname)
		if kn != null and kn.has_meta("rest_pos"):
			kn.visible = true
			kn.position = kn.get_meta("rest_pos", kn.position)
			kn.rotation_degrees = kn.get_meta("rest_rot", kn.rotation_degrees)
			kn.scale = Vector3.ONE

func update_gun_visual(a: Dictionary) -> void:
	var wid: String = get_active_weapon(a)["id"]
	if a.get("is_player", false):
		# stale animation state from the previous weapon must never leak into the new one
		inspect_timer = 0.0
		bolt_timer = 0.0
		knife_slash_timer = 0.0
		gren_charging = false
	build_weapon_model(wid)
	if gun_pivot != null:
		gun_pivot.visible = true
		gun_pivot.scale = Vector3.ONE
		gun_pivot.position = Vector3(0.26, -0.36, -0.48)
		gun_pivot.rotation_degrees = Vector3.ZERO
		_reset_knife_roots()
	if a.get("is_player", false):
		draw_wid = wid
		if wid in ["awp", "ssg08", "scar20", "g3sg1", "negev"]:
			draw_duration = 0.42
		elif wid in ["ak47", "galil", "m4a1s", "m4a4", "famas", "aug", "sg553", "nova", "sawedoff", "mag7", "xm1014", "mp9", "mac10", "mp7", "mp5sd", "p90"]:
			draw_duration = 0.34
		elif wid in ["deagle", "usps", "p2000", "glock", "p250", "fiveseven", "tec9", "cz75", "dualies"]:
			draw_duration = 0.28
		else:
			draw_duration = 0.26
		draw_timer = draw_duration
		if WEAPONS.get(wid, {}).get("slot", "") == "knife":
			play_cached_sfx("knife_draw", 0.95)
		else:
			play_cached_sfx("weapon_draw", 0.85)

func is_player_in_spawn(p: Dictionary) -> bool:
	if p.is_empty() or not p["alive"]:
		return false
	var body: CharacterBody3D = p["node"]
	var p2: Vector2 = to_2d(body.global_position)
	var sz: Rect2 = MAPS[current_map]["spawns"][p["team"]]
	return sz.has_point(p2)

func can_player_buy(p: Dictionary) -> bool:
	if game_mode == "train":
		return true
	return buy_timer > 0.0 and is_player_in_spawn(p)

func _input(event: InputEvent) -> void:
	if phase == "MENU" or buy_panel.visible or edit_hud_mode:
		return
	var p: Dictionary = get_player()
	if p.is_empty() or not p["alive"]:
		return

	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		var sens: float = 0.0025 * look_sensitivity
		var y_sign: float = -1.0 if invert_y else 1.0
		player_body.rotate_y(-event.relative.x * sens)
		player_head.rotate_x(-event.relative.y * sens * y_sign)
		player_head.rotation.x = clampf(player_head.rotation.x, -1.35, 1.35)

	if event is InputEventScreenTouch:
		var vrect := get_viewport().get_visible_rect().size
		var half_w: float = vrect.x * 0.45
		if event.pressed:
			if event.position.x < half_w and joy_touch_id == -1:
				joy_touch_id = event.index
				joy_start = event.position
				joy_vec = Vector2.ZERO
				joy_bg.position = event.position - Vector2(55, 55)
				joy_bg.visible = true
			elif event.position.x >= half_w and look_touch_id == -1:
				look_touch_id = event.index
		else:
			if event.index == joy_touch_id:
				joy_touch_id = -1
				joy_vec = Vector2.ZERO
				joy_bg.visible = false
			elif event.index == look_touch_id:
				look_touch_id = -1

	if event is InputEventScreenDrag:
		if event.index == joy_touch_id:
			var d: Vector2 = event.position - joy_start
			if d.length() > 45.0:
				d = d.normalized() * 45.0
			joy_vec = d / 45.0
			joy_knob.position = Vector2(33, 33) + d
		elif event.index == look_touch_id:
			var sens: float = 0.005 * look_sensitivity
			var y_sign: float = -1.0 if invert_y else 1.0
			player_body.rotate_y(-event.relative.x * sens)
			player_head.rotate_x(-event.relative.y * sens * y_sign)
			player_head.rotation.x = clampf(player_head.rotation.x, -1.35, 1.35)

	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_RIGHT and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		toggle_scope()

	if event is InputEventKey:
		if not event.pressed:
			if crouch_hold and (event.keycode == KEY_C or event.keycode == KEY_CTRL):
				is_crouching = false
			return
		if event.echo:
			return
		if event.keycode == KEY_R:
			start_reload(p)
		elif event.keycode == KEY_F:
			begin_inspect("")
		elif event.keycode == KEY_G:
			drop_current_weapon(p)
		elif event.keycode == KEY_4:
			equip_grenade(p, "he")
		elif event.keycode == KEY_E:
			var best_i: int = find_nearest_dropped(p, 2.3)
			if best_i >= 0:
				try_pickup_weapon(p, best_i, true)
		elif event.keycode == KEY_B:
			open_buy_menu()
		elif event.keycode == KEY_SPACE:
			jump_queued = true
		elif event.keycode == KEY_C or event.keycode == KEY_CTRL:
			is_crouching = true if crouch_hold else (not is_crouching)
		elif event.keycode == KEY_1 and p["weapons"]["primary"] != null:
			p["slot"] = "primary"
			update_gun_visual(p)
		elif event.keycode == KEY_2 and p["weapons"]["pistol"] != null:
			p["slot"] = "pistol"
			update_gun_visual(p)
		elif event.keycode == KEY_3:
			p["slot"] = "knife"
			update_gun_visual(p)
		elif event.keycode == KEY_ESCAPE:
			show_menu()

func _physics_process(delta: float) -> void:
	if phase == "MENU":
		update_menu_music(delta)
		update_roulette(delta)
		hide_roulette_if_ready(delta)
		if is_searching_match:
			search_timer += delta
			var mtitle: String = str(MAPS[current_map]["title"])
			if search_lbl != null:
				if search_timer >= search_total - 0.5:
					search_lbl.text = "МАТЧ НАЙДЕН! · %s" % mtitle
				else:
					search_lbl.text = "ПОИСК ИГРЫ (%s)... 0:%02d" % [mtitle, int(search_timer)]
			if search_timer >= search_total:
				begin_map_loading()
			return
		if is_loading_map:
			load_timer += delta
			var pct: float = clampf((load_timer / load_total) * 100.0, 0.0, 100.0)
			if loading_bar != null: loading_bar.value = pct
			if loading_pct_lbl != null: loading_pct_lbl.text = "Загрузка карты %s... %d%%" % [str(MAPS[current_map]["title"]), int(pct)]
			if load_timer >= load_total:
				is_loading_map = false
				if loading_panel != null: loading_panel.visible = false
				start_match()
			return
		if menu_cam != null:
			menu_cam_angle += delta * 0.05
			menu_cam.position = Vector3(sin(menu_cam_angle) * 17.5, 4.2, cos(menu_cam_angle) * 17.5)
			menu_cam.look_at(Vector3(0, 1.8, 0), Vector3.UP)
			if menu_agent_root != null:
				menu_agent_root.visible = (active_menu_tab == "home" or active_menu_tab == "inv")
				var cam_fwd: Vector3 = -menu_cam.global_transform.basis.z
				var cam_right: Vector3 = menu_cam.global_transform.basis.x
				var cam_up: Vector3 = menu_cam.global_transform.basis.y
				var side_off: float = 0.0 if active_menu_tab == "home" else 0.58
				menu_agent_root.global_position = menu_cam.global_position + cam_fwd * 2.15 + cam_right * side_off - cam_up * 0.14
				menu_agent_root.look_at(menu_agent_root.global_position - cam_fwd, cam_up)
				menu_agent_root.rotate_object_local(Vector3.UP, -0.18 + sin(Time.get_ticks_msec() * 0.0012) * 0.08)
		return
	if phase == "MATCH_END" or edit_hud_mode:
		return

	if bot_sfx_cd > 0.0:
		bot_sfx_cd = maxf(0.0, bot_sfx_cd - delta)
	process_dropped_weapons(delta)
	if flash_alpha > 0.0:
		flash_alpha = maxf(0.0, flash_alpha - delta * 0.5)
		flash_rect.color.a = flash_alpha
	if damage_alpha > 0.0:
		damage_alpha = maxf(0.0, damage_alpha - delta * 1.4)
		damage_rect.color.a = damage_alpha

	if muzzle_timer > 0.0:
		muzzle_timer -= delta
		if muzzle_timer <= 0.0 and muzzle_flash_mesh != null:
			muzzle_flash_mesh.visible = false

	# Smooth recoil recovery when player stops firing
	if recoil_reset_timer > 0.0:
		recoil_reset_timer = maxf(0.0, recoil_reset_timer - delta)
	else:
		recoil_shot_idx = 0
		if player_head != null and absf(recoil_pitch) > 0.0005:
			var rec_p: float = recoil_pitch * minf(1.0, 8.5 * delta)
			player_head.rotation.x = clampf(player_head.rotation.x - rec_p, -1.35, 1.35)
			recoil_pitch -= rec_p
		if player_body != null and absf(recoil_yaw) > 0.0005:
			var rec_y: float = recoil_yaw * minf(1.0, 8.5 * delta)
			player_body.rotate_y(-rec_y)
			recoil_yaw -= rec_y

	# AWP / SSG08 post-shot bolt cycle & auto re-scope
	if bolt_timer > 0.0:
		bolt_timer = maxf(0.0, bolt_timer - delta)
		if bolt_timer <= 0.0 and rescoping_level > 0:
			var p_bs: Dictionary = get_player()
			var bs_wid: String = str(get_active_weapon(p_bs)["id"]) if not p_bs.is_empty() else ""
			if phase == "LIVE" and not p_bs.is_empty() and p_bs["alive"] and bs_wid in ["awp", "ssg08"]:
				scope_level = rescoping_level
				apply_scope_state()
			rescoping_level = 0

	if gun_pivot != null:
		gun_recoil = lerpf(gun_recoil, 0.0, 12.0 * delta)
		gun_recoil_rot = lerpf(gun_recoil_rot, 0.0, 12.0 * delta)
		gun_pivot.position.z = -0.40 + gun_recoil
		var bolt_node: Node3D = gun_pivot.get_node_or_null("BoltHandle")
		var arm_l_node: Node3D = gun_pivot.get_node_or_null("ArmLeft")
		var arm_r_node: Node3D = gun_pivot.get_node_or_null("ArmRight")
		var p_act: Dictionary = get_player()
		var act_wid: String = str(get_active_weapon(p_act)["id"]) if not p_act.is_empty() else "" 
		if plant_anim_mode:
			gun_pivot.position.x = lerpf(gun_pivot.position.x, 0.04, 10.0 * delta)
			gun_pivot.position.y = lerpf(gun_pivot.position.y, -0.15 + sin(Time.get_ticks_msec() * 0.025) * 0.018, 12.0 * delta)
			gun_pivot.rotation_degrees = Vector3(12.0, -8.0, sin(Time.get_ticks_msec() * 0.03) * 6.0)


		elif not p_act.is_empty() and float(p_act.get("reload_timer", 0.0)) > 0.0:
			var rel_left: float = float(p_act["reload_timer"])
			var rel_max: float = maxf(0.35, reload_start_dur if reload_start_dur > 0.01 else 2.5)
			var rp: float = 1.0 - clampf(rel_left / rel_max, 0.0, 1.0)
			# Smoothstep for organic motion
			var ease: float = rp * rp * (3.0 - 2.0 * rp)
			if rp >= 0.70 and not reload_bolt_played:
				reload_bolt_played = true
				play_cached_sfx("bolt_rack", 1.0)
			var dip: float = 0.0
			var twist: float = 0.0
			var pull: float = 0.0
			var roll: float = 0.0
			if rp < 0.28:
				var s1: float = ease / 0.28 if 0.28 > 0.001 else 0.0
				s1 = clampf(rp / 0.28, 0.0, 1.0)
				s1 = s1 * s1 * (3.0 - 2.0 * s1)
				dip = lerpf(0.0, -0.085, s1)
				twist = lerpf(0.0, 22.0, s1)
				pull = lerpf(0.0, 0.05, s1)
				roll = lerpf(0.0, -10.0, s1)
			elif rp < 0.62:
				var s2: float = clampf((rp - 0.28) / 0.34, 0.0, 1.0)
				s2 = s2 * s2 * (3.0 - 2.0 * s2)
				dip = lerpf(-0.085, -0.035, s2)
				twist = lerpf(22.0, 6.0, s2)
				pull = lerpf(0.05, 0.02, s2)
				roll = lerpf(-10.0, -4.0, s2)
			else:
				var s3: float = clampf((rp - 0.62) / 0.38, 0.0, 1.0)
				s3 = s3 * s3 * (3.0 - 2.0 * s3)
				dip = lerpf(-0.035, 0.0, s3)
				twist = lerpf(6.0, 0.0, s3)
				pull = lerpf(0.02, 0.0, s3)
				roll = lerpf(-4.0, 0.0, s3)
			gun_pivot.position = gun_pivot.position.lerp(vm_idle_pos + Vector3(0.018, dip, pull), 24.0 * delta)
			gun_pivot.rotation_degrees = gun_pivot.rotation_degrees.lerp(vm_idle_rot + Vector3(-14.0 * sin(minf(rp, 0.7) * PI), twist, roll), 20.0 * delta)
			var arm_r_rel: Node3D = gun_pivot.get_node_or_null("ArmRight")
			var arm_l_rel: Node3D = gun_pivot.get_node_or_null("ArmLeft")
			if arm_l_rel != null:
				var rl0: Vector3 = arm_l_rel.get_meta("rest_pos", arm_l_rel.position)
				var rr0: Vector3 = arm_l_rel.get_meta("rest_rot", arm_l_rel.rotation_degrees)
				var mag_phase: float = sin(minf(rp, 0.65) / 0.65 * PI)
				arm_l_rel.position = arm_l_rel.position.lerp(rl0 + Vector3(0.02 * mag_phase, dip * 1.3, 0.08 * mag_phase + pull), 18.0 * delta)
				arm_l_rel.rotation_degrees = arm_l_rel.rotation_degrees.lerp(rr0 + Vector3(-42.0 * mag_phase, 28.0 * mag_phase, -24.0 * mag_phase), 18.0 * delta)
				var hand_l: Node3D = arm_l_rel.get_node_or_null("HandL")
				if hand_l != null:
					hand_l.rotation_degrees = hand_l.rotation_degrees.lerp(Vector3(-20.0 * mag_phase, 15.0 * mag_phase, -25.0 * mag_phase), 16.0 * delta)
				var fa_l: Node3D = arm_l_rel.get_node_or_null("ForearmL")
				if fa_l != null:
					fa_l.rotation_degrees = fa_l.rotation_degrees.lerp(Vector3(25.0 * mag_phase, -12.0 * mag_phase, 18.0 * mag_phase), 20.0 * delta)
				for fi in 4:
					var fnl: Node3D = arm_l_rel.get_node_or_null("HandL/LFinger%d" % fi)
					if fnl != null:
						var base: Vector3 = fnl.get_meta("rest_rot", fnl.rotation_degrees)
						fnl.rotation_degrees = fnl.rotation_degrees.lerp(base + Vector3(0, 0, -35.0 * mag_phase), 20.0 * delta)
			if arm_r_rel != null:
				var rr_p: Vector3 = arm_r_rel.get_meta("rest_pos", arm_r_rel.position)
				var rr_r: Vector3 = arm_r_rel.get_meta("rest_rot", arm_r_rel.rotation_degrees)
				arm_r_rel.position = arm_r_rel.position.lerp(rr_p + Vector3(0.0, dip * 0.35, 0.012), 16.0 * delta)
				arm_r_rel.rotation_degrees = arm_r_rel.rotation_degrees.lerp(rr_r + Vector3(6.0 * sin(rp * PI), -5.0, 8.0 * sin(rp * PI)), 20.0 * delta)
				var hand_r: Node3D = arm_r_rel.get_node_or_null("HandR")
				if hand_r != null:
					hand_r.rotation_degrees = hand_r.rotation_degrees.lerp(Vector3(8.0 * sin(rp * PI), -4.0, 6.0), 12.0 * delta)
				var fa_r: Node3D = arm_r_rel.get_node_or_null("ForearmR")
				if fa_r != null and rp > 0.65:
					var bs: float = (rp - 0.65) / 0.35
					fa_r.rotation_degrees = fa_r.rotation_degrees.lerp(Vector3(-10.0 * sin(bs * PI), 0.0, 15.0 * sin(bs * PI)), 20.0 * delta)
			if bolt_node != null and rp > 0.68:
				var bs2: float = clampf((rp - 0.68) / 0.32, 0.0, 1.0)
				var wave: float = sin(bs2 * PI)
				var rest_z: float = float(bolt_node.get_meta("rest_z", bolt_node.position.z))
				if not bolt_node.has_meta("rest_z"):
					bolt_node.set_meta("rest_z", bolt_node.position.z)
					rest_z = bolt_node.position.z
				bolt_node.position.z = lerpf(bolt_node.position.z, rest_z + 0.06 * wave, 20.0 * delta)
				bolt_node.rotation_degrees.z = lerpf(bolt_node.rotation_degrees.z, 55.0 * wave, 18.0 * delta)

		elif draw_timer > 0.0:
			draw_timer = maxf(0.0, draw_timer - delta)
			var d_prog: float = 1.0 - (draw_timer / maxf(0.01, draw_duration))
			# ease-out cubic for natural raise
			var rise_x: float = clampf(d_prog / 0.62, 0.0, 1.0)
			var rise: float = 1.0 - pow(1.0 - rise_x, 3.0) + sin(rise_x * PI) * 0.035
			gun_pivot.position.x = lerpf(0.26, vm_idle_pos.x, rise)
			gun_pivot.position.y = lerpf(-0.36, vm_idle_pos.y, rise)
			gun_pivot.position.z = lerpf(-0.48, vm_idle_pos.z, rise)
			if arm_r_node != null:
				var hand_d: Node3D = arm_r_node.get_node_or_null("HandR")
				if hand_d != null:
					hand_d.rotation_degrees = hand_d.rotation_degrees.lerp(Vector3(lerpf(25.0, 0.0, rise), lerpf(-10.0, 0.0, rise), 0.0), 20.0 * delta)
				var fa_d: Node3D = arm_r_node.get_node_or_null("ForearmR")
				if fa_d != null:
					fa_d.rotation_degrees = fa_d.rotation_degrees.lerp(Vector3(lerpf(-15.0, 0.0, rise), 0.0, lerpf(20.0, 0.0, rise)), 12.0 * delta)
			var cock_wave: float = sin(clampf((d_prog - 0.22) / 0.68, 0.0, 1.0) * PI)
			gun_pivot.rotation_degrees = vm_idle_rot * minf(rise, 1.0) + Vector3(-22.0 * (1.0 - minf(rise, 1.0)) + 4.0 * cock_wave, 14.0 * (1.0 - minf(rise, 1.0)) - 6.0 * cock_wave, 8.0 * cock_wave)
			if not (act_wid in ["butterfly", "karambit", "talon", "ursus", "skeleton", "bayonet", "knife", "huntsman"]):
				_draw_cock_anim(act_wid, d_prog, bolt_node, arm_l_node, arm_r_node)
			elif act_wid in ["butterfly", "karambit", "talon", "ursus", "skeleton", "bayonet", "knife", "huntsman"]:
				if arm_r_node != null:
					var rr: Vector3 = arm_r_node.get_meta("rest_pos", Vector3.ZERO)
					var rrot: Vector3 = arm_r_node.get_meta("rest_rot", Vector3.ZERO)
					arm_r_node.position = rr + Vector3(0.0, 0.025 * cock_wave, -0.02 * cock_wave)
					arm_r_node.rotation_degrees = rrot + Vector3(16.0 * cock_wave, 22.0 * cock_wave, -28.0 * cock_wave)
					for fi in 4:
						var fn: Node3D = arm_r_node.get_node_or_null("HandR/RFinger%d" % fi)
						if fn != null:
							fn.rotation_degrees.z = 75.0 - 38.0 * cock_wave
				var broot_d: Node3D = _knife_node("ButterflyRoot")
				if broot_d != null:
					# pull the closed-looking balisong up, flick handles open with a snap
					var rb_p: Vector3 = broot_d.get_meta("rest_pos", broot_d.position)
					var rb_r: Vector3 = broot_d.get_meta("rest_rot", broot_d.rotation_degrees)
					var f_o1: float = _smooth01((d_prog - 0.18) / 0.22)
					var f_o2: float = _smooth01((d_prog - 0.30) / 0.22)
					var closed1: float = 1.0 - f_o1
					var closed2: float = 1.0 - f_o2
					broot_d.position = rb_p + Vector3(0.0, 0.012 * cock_wave, 0.0)
					broot_d.rotation_degrees = rb_r + Vector3(-360.0 * _smooth01((d_prog - 0.30) / 0.45), 0.0, 0.0)
					var bh1_d: Node3D = broot_d.get_node_or_null("BHandle1")
					var bh2_d: Node3D = broot_d.get_node_or_null("BHandle2")
					if bh1_d != null: bh1_d.rotation_degrees = Vector3(172.0 * closed1, 0, 0)
					if bh2_d != null: bh2_d.rotation_degrees = Vector3(-172.0 * closed2, 0, 0)
				var kroot_d: Node3D = _knife_node("KarambitRoot")
				if kroot_d != null:
					kroot_d.rotation_degrees = Vector3(20.0 + 360.0 * d_prog, 28.0, -38.0)
				var troot_d: Node3D = _knife_node("TalonRoot")
				if troot_d != null:
					troot_d.rotation_degrees = Vector3(24.0, 36.0 - 360.0 * d_prog, -46.0 + 180.0 * cock_wave)
				var uroot_d: Node3D = _knife_node("UrsusRoot")
				if uroot_d != null:
					uroot_d.position = Vector3(0.006, -0.004 + 0.045 * cock_wave, 0.004)
					uroot_d.rotation_degrees = Vector3(2.0 + 360.0 * d_prog, 12.0, -16.0)
				var sroot_d: Node3D = _knife_node("SkeletonRoot")
				if sroot_d != null:
					sroot_d.rotation_degrees = Vector3(8.0, 20.0 + 360.0 * d_prog, -24.0)
				var mroot_d: Node3D = _knife_node("M9Root")
				if mroot_d != null:
					mroot_d.rotation_degrees = Vector3(-6.0 + 35.0 * cock_wave, 12.0 - 45.0 * cock_wave, -12.0 + 25.0 * cock_wave)
				var std_d: Node3D = _knife_node("StdKnifeRoot")
				if std_d != null:
					std_d.rotation_degrees = Vector3(-4.0 + 28.0 * cock_wave, 10.0 + 32.0 * cock_wave, -10.0)
				var hroot_d: Node3D = _knife_node("HuntsmanRoot")
				if hroot_d != null:
					hroot_d.rotation_degrees = Vector3(2.0 + 360.0 * d_prog, 10.0 + 28.0 * cock_wave, -4.0)
		elif bolt_timer > 0.0:
			var b_prog: float = 1.0 - (bolt_timer / maxf(0.01, bolt_duration))
			var b_wave: float = sin(b_prog * PI)
			gun_pivot.position.x = lerpf(gun_pivot.position.x, 0.15, 12.0 * delta)
			gun_pivot.position.y = lerpf(gun_pivot.position.y, -0.13 + 0.02 * b_wave, 12.0 * delta)
			gun_pivot.rotation_degrees = Vector3(10.0 * b_wave, -16.0 * b_wave, 12.0 * b_wave)
			if bolt_node != null:
				bolt_node.rotation_degrees.z = 65.0 * b_wave
				bolt_node.position.z = 0.02 + 0.065 * b_wave
			if arm_r_node != null:
				var rr: Vector3 = arm_r_node.get_meta("rest_pos", Vector3.ZERO)
				arm_r_node.position = rr.lerp(Vector3(0.040, 0.026, 0.02 + 0.065 * b_wave), b_wave)
				arm_r_node.rotation_degrees = Vector3(20.0 * b_wave, -14.0 * b_wave, -26.0 * b_wave)
		elif inspect_timer > 0.0:
			inspect_timer = maxf(0.0, inspect_timer - delta)
			var insp_dur: float = inspect_total
			var prog: float = clampf((insp_dur - inspect_timer) / insp_dur, 0.0, 1.0)
			var ip: float = sin(prog * PI)
			var p_cur: Dictionary = get_player()
			var cur_wid: String = str(get_active_weapon(p_cur)["id"]) if not p_cur.is_empty() else ""
			var broot: Node3D = _knife_node("ButterflyRoot")
			var kroot: Node3D = _knife_node("KarambitRoot")
			var troot: Node3D = _knife_node("TalonRoot")
			var uroot: Node3D = _knife_node("UrsusRoot")
			var sroot: Node3D = _knife_node("SkeletonRoot")
			var mroot: Node3D = _knife_node("M9Root")
			var arm_r_insp: Node3D = gun_pivot.get_node_or_null("ArmRight")
			var arm_l_insp: Node3D = gun_pivot.get_node_or_null("ArmLeft")
			# Subtle hand motion during any inspect
			if arm_r_insp != null:
				var rr0: Vector3 = arm_r_insp.get_meta("rest_rot", Vector3.ZERO)
				arm_r_insp.rotation_degrees = rr0 + Vector3(sin(prog * TAU) * 8.0, cos(prog * TAU * 0.5) * 10.0, sin(prog * PI) * 6.0)
				for fi in 4:
					var fn: Node3D = arm_r_insp.get_node_or_null("HandR/RFinger%d" % fi)
					if fn != null:
						var base_r: Vector3 = fn.get_meta("rest_rot", fn.rotation_degrees)
						fn.rotation_degrees = base_r + Vector3(0, 0, sin(prog * TAU + float(fi)) * 12.0)
			if cur_wid == "butterfly" and broot != null:
				# Balisong routine: present -> fan -> fold + flip -> open one side while twirling -> snap open -> helicopter toss -> catch
				gun_pivot.position = gun_pivot.position.lerp(Vector3(0.125, -0.105, -0.315), 8.0 * delta)
				gun_pivot.rotation_degrees = gun_pivot.rotation_degrees.lerp(Vector3(7.0 * ip, 12.0 * ip, -9.0 * ip), 8.0 * delta)
				var rest_bp: Vector3 = broot.get_meta("rest_pos", broot.position)
				var rest_br: Vector3 = broot.get_meta("rest_rot", broot.rotation_degrees)
				var kf_h1: Array = [[0.0, 0.0], [0.08, 0.0], [0.22, 78.0], [0.34, 172.0], [0.40, 172.0], [0.52, -10.0], [0.57, 0.0], [1.0, 0.0]]
				var kf_h2: Array = [[0.0, 0.0], [0.08, 0.0], [0.22, 78.0], [0.34, 172.0], [0.58, 172.0], [0.68, -12.0], [0.73, 0.0], [1.0, 0.0]]
				var kf_rx: Array = [[0.0, 0.0], [0.24, 0.0], [0.44, -360.0], [0.66, -360.0], [0.88, -1080.0], [1.0, -1080.0]]
				var kf_ry: Array = [[0.0, 0.0], [0.40, 0.0], [0.58, 360.0], [1.0, 360.0]]
				var kf_rz: Array = [[0.0, 0.0], [0.08, 6.0], [0.22, -10.0], [0.66, -10.0], [0.88, 10.0], [1.0, 0.0]]
				var kf_py: Array = [[0.0, 0.0], [0.24, 0.0], [0.34, 0.030], [0.44, 0.0], [0.66, 0.0], [0.77, 0.055], [0.88, 0.0], [0.93, -0.012], [1.0, 0.0]]
				var kf_pz: Array = [[0.0, 0.0], [0.66, 0.0], [0.77, 0.03], [0.88, 0.0], [1.0, 0.0]]
				broot.position = rest_bp + Vector3(0.0, _kf(prog, kf_py), -_kf(prog, kf_pz))
				var yaw_wob: float = sin(prog * TAU * 2.0) * 4.0
				broot.rotation_degrees = rest_br + Vector3(_kf(prog, kf_rx), _kf(prog, kf_ry) + yaw_wob, _kf(prog, kf_rz))
				var bh1: Node3D = broot.get_node_or_null("BHandle1")
				var bh2: Node3D = broot.get_node_or_null("BHandle2")
				if bh1 != null:
					bh1.rotation_degrees = Vector3(_kf(prog, kf_h1), 0, 0)
				if bh2 != null:
					bh2.rotation_degrees = Vector3(-_kf(prog, kf_h2), 0, 0)
			elif cur_wid == "karambit" and kroot != null:
				# CS2 Karambit finger-ring spin around index finger
				gun_pivot.position.x = lerpf(gun_pivot.position.x, 0.13, 10.0 * delta)
				gun_pivot.rotation_degrees = Vector3(12.0 * ip, 18.0 * ip, -16.0 * ip)
				kroot.rotation_degrees = Vector3(24.0 + 1080.0 * prog, 34.0 + sin(prog * TAU) * 18.0, -46.0 + sin(prog * PI) * 28.0)
			elif cur_wid == "talon" and troot != null:
				# CS2 Talon outward flick + reverse double spin + crisp snap catch
				gun_pivot.position.x = lerpf(gun_pivot.position.x, 0.12, 10.0 * delta)
				gun_pivot.rotation_degrees = Vector3(8.0 * ip, 34.0 * ip, 22.0 * ip)
				troot.rotation_degrees = Vector3(28.0 + sin(prog * TAU) * 40.0, 42.0 - 720.0 * prog, -54.0 + 360.0 * prog)
			elif cur_wid == "ursus" and uroot != null:
				# CS2 Ursus end-over-end toss flip
				gun_pivot.position.x = lerpf(gun_pivot.position.x, 0.14, 10.0 * delta)
				gun_pivot.rotation_degrees = Vector3(10.0 * ip, 14.0 * ip, -12.0 * ip)
				uroot.position = Vector3(0.006, -0.004 + ip * 0.06, 0.004)
				uroot.rotation_degrees = Vector3(6.0 + 720.0 * prog, 14.0 + 45.0 * ip, -18.0)
			elif cur_wid == "skeleton" and sroot != null:
				# CS2 Skeleton horizontal finger-hole twirl
				gun_pivot.position.x = lerpf(gun_pivot.position.x, 0.13, 10.0 * delta)
				gun_pivot.rotation_degrees = Vector3(14.0 * ip, 20.0 * ip, -24.0 * ip)
				sroot.rotation_degrees = Vector3(10.0, 26.0 + 720.0 * prog, -30.0 + sin(prog * TAU) * 25.0)
			elif cur_wid == "bayonet" and mroot != null:
				# CS2 M9 tactical wrist turn showing both sides of sawback blade
				gun_pivot.position.x = lerpf(gun_pivot.position.x, 0.12, 8.0 * delta)
				gun_pivot.rotation_degrees = Vector3(18.0 * ip, 52.0 * ip, -32.0 * ip)
				mroot.rotation_degrees = Vector3(-4.0, 10.0 + sin(prog * TAU) * 55.0, -12.0 - sin(prog * PI) * 35.0)
			elif cur_wid == "huntsman" and _knife_node("HuntsmanRoot") != null:
				var hroot: Node3D = _knife_node("HuntsmanRoot")
				gun_pivot.position.x = lerpf(gun_pivot.position.x, 0.13, 9.0 * delta)
				gun_pivot.rotation_degrees = Vector3(14.0 * ip, 38.0 * ip, -28.0 * ip)
				hroot.rotation_degrees = Vector3(4.0 + 360.0 * prog, 10.0 + sin(prog * TAU) * 45.0, -6.0)
			else:
				gun_pivot.position.x = lerpf(gun_pivot.position.x, 0.12, 8.0 * delta)
				gun_pivot.rotation_degrees = Vector3(22.0 * ip, 58.0 * ip, -44.0 * ip)
			var sw_i: float = sin(prog * TAU)
			if arm_r_node != null:
				var rr_i: Vector3 = arm_r_node.get_meta("rest_pos", arm_r_node.position)
				var rrot_i: Vector3 = arm_r_node.get_meta("rest_rot", arm_r_node.rotation_degrees)
				arm_r_node.position = arm_r_node.position.lerp(rr_i + Vector3(-0.012 * ip, 0.018 * ip, -0.010 * sw_i), 20.0 * delta)
				arm_r_node.rotation_degrees = arm_r_node.rotation_degrees.lerp(rrot_i + Vector3(14.0 * ip, -16.0 * sw_i, 18.0 * ip), 20.0 * delta)
				for fi in 4:
					var fn_ri: Node3D = arm_r_node.get_node_or_null("HandR/RFinger%d" % fi)
					if fn_ri != null:
						var f_rri: Vector3 = fn_ri.get_meta("rest_rot", fn_ri.rotation_degrees)
						fn_ri.rotation_degrees = fn_ri.rotation_degrees.lerp(f_rri + Vector3(0, 0, sin(prog * TAU + float(fi) * 0.6) * 16.0), 18.0 * delta)
			if arm_l_node != null:
				var rl_i: Vector3 = arm_l_node.get_meta("rest_pos", arm_l_node.position)
				var lrot_i: Vector3 = arm_l_node.get_meta("rest_rot", arm_l_node.rotation_degrees)
				arm_l_node.position = arm_l_node.position.lerp(rl_i + Vector3(0.015 * ip, 0.022 * ip, -0.014 * ip), 20.0 * delta)
				arm_l_node.rotation_degrees = arm_l_node.rotation_degrees.lerp(lrot_i + Vector3(-12.0 * ip, 14.0 * sw_i, -16.0 * ip), 20.0 * delta)
				for fi in 4:
					var fn_li: Node3D = arm_l_node.get_node_or_null("HandL/LFinger%d" % fi)
					if fn_li != null:
						var f_lri: Vector3 = fn_li.get_meta("rest_rot", fn_li.rotation_degrees)
						fn_li.rotation_degrees = fn_li.rotation_degrees.lerp(f_lri + Vector3(0, 0, -sin(prog * TAU + float(fi) * 0.5) * 14.0), 18.0 * delta)
		elif knife_slash_timer > 0.0:
			knife_slash_timer = maxf(0.0, knife_slash_timer - delta)
			var sp_p: float = 1.0 - (knife_slash_timer / 0.28)
			var sw: float = sin(sp_p * PI)
			if knife_slash_mode == 0:
				# Впоперёк обзора (horizontal across-screen slash)
				var arc_x: float = sin(sp_p * PI * 1.15) * -0.22 * knife_slash_dir
				var arc_y: float = -0.035 * sw
				gun_pivot.position = vm_idle_pos + Vector3(arc_x, arc_y, -0.11 * sw)
				gun_pivot.rotation_degrees = vm_idle_rot + Vector3(-22.0 * sw, 58.0 * sw * knife_slash_dir, 52.0 * sw * knife_slash_dir)
			else:
				# Сверху вниз (overhead vertical chop)
				var arc_y_v: float = lerpf(0.09, -0.14, sp_p) * sw
				gun_pivot.position = vm_idle_pos + Vector3(-0.07 * sw, arc_y_v, -0.14 * sw)
				gun_pivot.rotation_degrees = vm_idle_rot + Vector3(-64.0 * sw, 18.0 * sw, -24.0 * sw)
			if arm_r_node != null:
				var rr_s: Vector3 = arm_r_node.get_meta("rest_pos", arm_r_node.position)
				var rrot_s: Vector3 = arm_r_node.get_meta("rest_rot", arm_r_node.rotation_degrees)
				arm_r_node.position = rr_s + (Vector3(-0.01 * sw, 0.0, -0.015 * sw) if knife_slash_mode == 0 else Vector3(0.0, 0.015 * sw, -0.02 * sw))
				arm_r_node.rotation_degrees = rrot_s + (Vector3(10.0 * sw, 18.0 * sw * knife_slash_dir, -22.0 * sw) if knife_slash_mode == 0 else Vector3(-28.0 * sw, -10.0 * sw, 14.0 * sw))
				var hand_s: Node3D = arm_r_node.get_node_or_null("HandR")
				if hand_s != null:
					hand_s.rotation_degrees = Vector3(-25.0 * sw, 15.0 * sw * knife_slash_dir, -20.0 * sw)
				var fa_s: Node3D = arm_r_node.get_node_or_null("ForearmR")
				if fa_s != null:
					fa_s.rotation_degrees = Vector3(15.0 * sw, -10.0 * sw, 20.0 * sw * knife_slash_dir)
				for fi in 4:
					var fn_s: Node3D = arm_r_node.get_node_or_null("HandR/RFinger%d" % fi)
					if fn_s != null:
						var f_rr: Vector3 = fn_s.get_meta("rest_rot", fn_s.rotation_degrees)
						fn_s.rotation_degrees = f_rr + (Vector3(0, 0, -28.0 * sw) if knife_slash_mode == 0 else Vector3(20.0 * sw, 0, 22.0 * sw))
						var d_s: Node3D = fn_s.get_node_or_null("Distal")
						if d_s != null:
							var d_rr: Vector3 = d_s.get_meta("rest_rot", d_s.rotation_degrees)
							d_s.rotation_degrees = d_rr + Vector3(0, 0, 32.0 * sw)
				var th_s: Node3D = arm_r_node.get_node_or_null("HandR/RThumb")
				if th_s != null:
					var th_rr: Vector3 = th_s.get_meta("rest_rot", th_s.rotation_degrees)
					th_s.rotation_degrees = th_rr + (Vector3(-14.0 * sw, 12.0 * sw, 0) if knife_slash_mode == 0 else Vector3(18.0 * sw, -10.0 * sw, 0))
			for rname in ["KarambitRoot", "TalonRoot", "ButterflyRoot", "M9Root", "UrsusRoot", "SkeletonRoot", "StdKnifeRoot", "HuntsmanRoot"]:
				var kn_s: Node3D = gun_pivot.get_node_or_null(rname)
				if kn_s != null:
					var k_rr: Vector3 = kn_s.get_meta("rest_rot", kn_s.rotation_degrees)
					if rname in ["KarambitRoot", "TalonRoot"]:
						kn_s.rotation_degrees = k_rr + (Vector3(14.0 * sw, 26.0 * sw * knife_slash_dir, -22.0 * sw) if knife_slash_mode == 0 else Vector3(-34.0 * sw, 12.0 * sw, 18.0 * sw))
					elif rname == "ButterflyRoot":
						kn_s.rotation_degrees = k_rr + (Vector3(8.0 * sw, 20.0 * sw * knife_slash_dir, -16.0 * sw) if knife_slash_mode == 0 else Vector3(-26.0 * sw, 10.0 * sw, 12.0 * sw))
					else:
						kn_s.rotation_degrees = k_rr + (Vector3(6.0 * sw, 16.0 * sw * knife_slash_dir, -18.0 * sw) if knife_slash_mode == 0 else Vector3(-28.0 * sw, 8.0 * sw, 10.0 * sw))
		else:
			var breath_t: float = float(Time.get_ticks_msec()) * 0.0024
			var breath_y: float = sin(breath_t) * 0.0025
			gun_pivot.position.x = lerpf(gun_pivot.position.x, vm_idle_pos.x, 10.0 * delta)
			gun_pivot.position.y = lerpf(gun_pivot.position.y, vm_idle_pos.y + breath_y, 10.0 * delta)
			gun_pivot.position.z = lerpf(gun_pivot.position.z, vm_idle_pos.z + gun_recoil, 12.0 * delta)
			gun_pivot.rotation_degrees = gun_pivot.rotation_degrees.lerp(vm_idle_rot + Vector3(gun_recoil_rot, 0.0, 0.0), 12.0 * delta)
			if bolt_node != null:
				bolt_node.rotation_degrees.z = lerpf(bolt_node.rotation_degrees.z, 0.0, 20.0 * delta)
				var b_rest_z: float = float(bolt_node.get_meta("rest_z", bolt_node.position.z))
				if not bolt_node.has_meta("rest_z"):
					bolt_node.set_meta("rest_z", bolt_node.position.z)
				bolt_node.position.z = lerpf(bolt_node.position.z, b_rest_z + gun_recoil * 0.72, 24.0 * delta)
			dual_recoil_r = lerpf(dual_recoil_r, 0.0, 18.0 * delta)
			dual_recoil_l = lerpf(dual_recoil_l, 0.0, 18.0 * delta)
			var dual_r_n: Node3D = gun_pivot.get_node_or_null("DualR")
			var dual_l_n: Node3D = gun_pivot.get_node_or_null("DualL")
			if dual_r_n != null:
				dual_r_n.position.z = lerpf(dual_r_n.position.z, dual_recoil_r, 24.0 * delta)
				dual_r_n.rotation_degrees.x = lerpf(dual_r_n.rotation_degrees.x, dual_recoil_r * 180.0, 24.0 * delta)
				var bhr: Node3D = dual_r_n.get_node_or_null("BoltHandle")
				if bhr != null: bhr.position.z = lerpf(bhr.position.z, dual_recoil_r * 0.85, 26.0 * delta)
			if dual_l_n != null:
				dual_l_n.position.z = lerpf(dual_l_n.position.z, dual_recoil_l, 24.0 * delta)
				dual_l_n.rotation_degrees.x = lerpf(dual_l_n.rotation_degrees.x, dual_recoil_l * 180.0, 24.0 * delta)
				var bhl: Node3D = dual_l_n.get_node_or_null("BoltHandleL")
				if bhl != null: bhl.position.z = lerpf(bhl.position.z, dual_recoil_l * 0.85, 26.0 * delta)
			if arm_r_node != null:
				var rr: Vector3 = arm_r_node.get_meta("rest_pos", arm_r_node.position)
				var rrot: Vector3 = arm_r_node.get_meta("rest_rot", arm_r_node.rotation_degrees)
				# Subtle whole-arm sway
				var sway: Vector3 = Vector3(sin(breath_t * 0.9) * 0.004, sin(breath_t * 1.1) * 0.003, cos(breath_t * 0.7) * 0.002)
				arm_r_node.position = arm_r_node.position.lerp(rr + sway, 12.0 * delta)
				arm_r_node.rotation_degrees = arm_r_node.rotation_degrees.lerp(rrot + Vector3(sin(breath_t) * 2.5, cos(breath_t * 0.8) * 2.0, sin(breath_t * 1.2) * 1.5), 12.0 * delta)
				# Wrist (HandR) flex / roll — living palm
				var hand_r_n: Node3D = arm_r_node.get_node_or_null("HandR")
				if hand_r_n != null:
					var hw: Vector3 = Vector3(sin(breath_t * 1.4) * 8.0 + gun_recoil * 40.0, cos(breath_t * 1.1) * 6.0, sin(breath_t * 0.9) * 5.0)
					hand_r_n.rotation_degrees = hand_r_n.rotation_degrees.lerp(hw, 10.0 * delta)
				# Forearm twist
				var fa_r: Node3D = arm_r_node.get_node_or_null("ForearmR")
				if fa_r != null:
					var fw: Vector3 = Vector3(sin(breath_t * 0.85) * 5.0, cos(breath_t * 1.05) * 4.0, sin(breath_t * 1.3) * 7.0)
					fa_r.rotation_degrees = fa_r.rotation_degrees.lerp(fw, 9.0 * delta)
				for fi in 4:
					var fn_r: Node3D = arm_r_node.get_node_or_null("HandR/RFinger%d" % fi)
					if fn_r != null:
						var f_rr2: Vector3 = fn_r.get_meta("rest_rot", fn_r.rotation_degrees)
						var f_wave: float = sin(breath_t * 1.3 + float(fi) * 0.55) * 6.5
						var trig_pull: float = (gun_recoil * 360.0) if fi == 0 else (gun_recoil * 140.0 + f_wave)
						fn_r.rotation_degrees = fn_r.rotation_degrees.lerp(f_rr2 + Vector3(trig_pull, 0, f_wave * 0.6), 22.0 * delta)
						var d_r: Node3D = fn_r.get_node_or_null(fn_r.name + "Mid/" + fn_r.name + "Tip")
						if d_r != null:
							var d_pull: float = (gun_recoil * 300.0) if fi == 0 else (f_wave * 1.1)
							d_r.rotation_degrees = d_r.rotation_degrees.lerp(d_r.get_meta("rest_rot", d_r.rotation_degrees) + Vector3(d_pull, 0, f_wave * 0.7), 22.0 * delta)
				var th_r: Node3D = arm_r_node.get_node_or_null("HandR/RThumb")
				if th_r != null:
					var th_w: float = sin(breath_t * 1.3) * 5.0 + gun_recoil * 120.0
					th_r.rotation_degrees = th_r.rotation_degrees.lerp(th_r.get_meta("rest_rot", th_r.rotation_degrees) + Vector3(th_w, 0, 0), 18.0 * delta)
			if arm_l_node != null:
				var rl: Vector3 = arm_l_node.get_meta("rest_pos", arm_l_node.position)
				var lrot: Vector3 = arm_l_node.get_meta("rest_rot", arm_l_node.rotation_degrees)
				var rel_t: float = float(p_act.get("reload_timer", 0.0)) if not p_act.is_empty() else 0.0
				if rel_t > 0.0:
					var rel_max: float = 2.5
					if not p_act.is_empty():
						var ws_r: Dictionary = get_active_weapon(p_act)
						rel_max = maxf(0.4, float(WEAPONS.get(str(ws_r.get("id", "")), {}).get("reload", 2.5)))
					var rp: float = 1.0 - clampf(rel_t / rel_max, 0.0, 1.0)
					# Stage: 0-0.35 mag out, 0.35-0.7 mag in, 0.7-1.0 bolt
					var stage: float = rp
					var y_off: float = -0.05
					var z_off: float = 0.06
					var rot_x: float = -20.0
					if stage < 0.35:
						var s1: float = stage / 0.35
						y_off = lerpf(0.0, -0.08, s1)
						z_off = lerpf(0.0, 0.10, s1)
						rot_x = lerpf(0.0, -28.0, s1)
					elif stage < 0.70:
						var s2: float = (stage - 0.35) / 0.35
						y_off = lerpf(-0.08, -0.04, s2)
						z_off = lerpf(0.10, 0.05, s2)
						rot_x = lerpf(-28.0, -12.0, s2)
					else:
						var s3: float = (stage - 0.70) / 0.30
						y_off = lerpf(-0.04, 0.0, s3)
						z_off = lerpf(0.05, 0.0, s3)
						rot_x = lerpf(-12.0, 0.0, s3)
					arm_l_node.position = arm_l_node.position.lerp(rl + Vector3(0.015, y_off, z_off), 20.0 * delta)
					arm_l_node.rotation_degrees = arm_l_node.rotation_degrees.lerp(lrot + Vector3(rot_x, 12.0 * sin(stage * PI), -8.0), 20.0 * delta)
					# Tilt gun during reload
					gun_pivot.rotation_degrees = gun_pivot.rotation_degrees.lerp(vm_idle_rot + Vector3(-8.0 * sin(stage * PI), 12.0 * sin(stage * PI), 6.0), 10.0 * delta)
					if bolt_node != null and stage > 0.7:
						var bs: float = (stage - 0.7) / 0.3
						bolt_node.position.z = lerpf(bolt_node.position.z, 0.02 + 0.04 * sin(bs * PI), 12.0 * delta)
				else:
					var sway_l: Vector3 = Vector3(sin(breath_t * 0.95 + 1.0) * 0.003, cos(breath_t * 1.05) * 0.003, sin(breath_t * 0.8) * 0.002)
					arm_l_node.position = arm_l_node.position.lerp(rl + sway_l, 12.0 * delta)
					arm_l_node.rotation_degrees = arm_l_node.rotation_degrees.lerp(lrot + Vector3(sin(breath_t * 1.1) * 3.0, cos(breath_t) * 2.5, sin(breath_t * 0.9) * 2.0), 12.0 * delta)
					var hand_l_n: Node3D = arm_l_node.get_node_or_null("HandL")
					if hand_l_n != null:
						hand_l_n.rotation_degrees = hand_l_n.rotation_degrees.lerp(Vector3(sin(breath_t * 1.2) * 7.0, cos(breath_t * 1.0) * 5.0, sin(breath_t * 1.4) * 4.0), 10.0 * delta)
					var fa_l: Node3D = arm_l_node.get_node_or_null("ForearmL")
					if fa_l != null:
						fa_l.rotation_degrees = fa_l.rotation_degrees.lerp(Vector3(sin(breath_t * 0.9) * 4.0, cos(breath_t * 1.15) * 5.0, sin(breath_t * 1.05) * 6.0), 9.0 * delta)
				for fi in 4:
					var fn_l: Node3D = arm_l_node.get_node_or_null("HandL/LFinger%d" % fi)
					if fn_l != null:
						var l_wave: float = sin(breath_t * 1.3 + float(fi) * 0.55) * 6.0 + (22.0 if rel_t > 0.0 else 0.0)
						fn_l.rotation_degrees = fn_l.rotation_degrees.lerp(fn_l.get_meta("rest_rot", fn_l.rotation_degrees) + Vector3(0, 0, -l_wave), 20.0 * delta)
			if gren_charging:
				var ch: float = clampf(gren_charge_time / 0.85, 0.0, 1.0)
				gun_pivot.position.x = lerpf(gun_pivot.position.x, 0.22 + ch * 0.05, 12.0 * delta)
				gun_pivot.position.y = lerpf(gun_pivot.position.y, -0.10 + ch * 0.06, 12.0 * delta)
				gun_pivot.rotation_degrees = gun_pivot.rotation_degrees.lerp(Vector3(-22.0 * ch, -18.0 * ch, 12.0 * ch), 12.0 * delta)
			for rname in ["ButterflyRoot", "KarambitRoot", "TalonRoot", "UrsusRoot", "SkeletonRoot", "M9Root", "StdKnifeRoot", "HuntsmanRoot"]:
				var kn: Node3D = _knife_node(rname)
				if kn != null and kn.has_meta("rest_pos"):
					kn.position = kn.position.lerp(kn.get_meta("rest_pos", kn.position), 18.0 * delta)
					kn.rotation_degrees = kn.rotation_degrees.lerp(kn.get_meta("rest_rot", kn.rotation_degrees), 18.0 * delta)
			var broot: Node3D = _knife_node("ButterflyRoot")
			if broot == null and arm_r_node != null:
				broot = arm_r_node.get_node_or_null("HandR/ButterflyRoot")
			if broot != null:
				var bh1: Node3D = broot.get_node_or_null("BHandle1")
				var bh2: Node3D = broot.get_node_or_null("BHandle2")
				if bh1 != null: bh1.rotation_degrees.x = lerpf(bh1.rotation_degrees.x, 0.0, 12.0 * delta)
				if bh2 != null: bh2.rotation_degrees.x = lerpf(bh2.rotation_degrees.x, 0.0, 12.0 * delta)

	if buy_timer > 0.0 and (phase == "BUY" or phase == "LIVE"):
		buy_timer = maxf(0.0, buy_timer - delta)
		if buy_timer <= 0.0 and buy_panel.visible:
			close_buy_menu()

	if phase == "BUY":
		freeze_timer -= delta
		# Darken screen until freeze ends
		if damage_rect != null:
			damage_rect.color = Color(0.0, 0.0, 0.0, clampf(0.55 * (freeze_timer / 12.0), 0.0, 0.55))
			damage_alpha = damage_rect.color.a
		if freeze_timer > 0.0 and lbl_banner != null:
			lbl_banner.text = "ПОДГОТОВКА · %.0f" % ceil(freeze_timer)
		if freeze_timer <= 0.0:
			phase = "LIVE"
			if damage_rect != null:
				damage_rect.color.a = 0.0
			damage_alpha = 0.0
			lbl_banner.text = "РАУНД НАЧАЛСЯ!"
	elif phase == "LIVE":
		if bomb_state != "PLANTED":
			if game_mode != "train":
				round_timer -= delta
				if round_timer <= 0.0:
					end_round("CT", "Время вышло")
		elif bomb_state == "PLANTED":
			bomb_timer -= delta
			bomb_beep_acc += delta
			var beep_int := maxf(0.18, bomb_timer / 36.0)
			if bomb_led_mesh != null:
				bomb_led_mesh.visible = bomb_beep_acc < (beep_int * 0.35)
			if bomb_beep_acc >= beep_int:
				bomb_beep_acc = 0.0
				play_c4_tick(bomb_timer < 10.0)
			if bomb_timer <= 0.0:
				bomb_state = "EXPLODED"
				bomb_mesh.visible = false
				play_noise_burst(0.65, 0.5, 65.0)
				for a in actors:
					if a["alive"]:
						var body_a: CharacterBody3D = a["node"]
						if body_a.global_position.distance_to(bomb_pos) < 18.0:
							apply_damage(a, 200, {})
				end_round("T", "Бомба взорвалась")
	elif phase == "MATCH_END":
		match_end_timer -= delta
		if lbl_banner != null and match_end_timer > 0.0:
			var base_txt: String = lbl_banner.text.get_slice("\n", 0)
			lbl_banner.text = base_txt + "\nВозврат в меню через %d..." % int(ceil(match_end_timer))
		if match_end_timer <= 0.0:
			show_menu()
	elif phase == "ROUND_END":
		round_end_timer -= delta
		if round_end_timer <= 0.0:
			if score_t >= WIN_ROUNDS or score_ct >= WIN_ROUNDS:
				phase = "MATCH_END"
				match_end_timer = 5.0
				var win_team: String = "T" if score_t >= WIN_ROUNDS else "CT"
				var reward_txt: String = ""
				if win_team == player_team:
					if not infinite_coins:
						coins += MATCH_WIN_COINS
					total_wins_stat += 1
					save_settings()
					reward_txt = " · +%d МОНЕТ!" % MATCH_WIN_COINS
				lbl_banner.text = "ПОБЕДА %s! (%d : %d)%s" % [win_team, score_t, score_ct, reward_txt]
				Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			else:
				round_num += 1
				start_round()

	for a in actors:
		if not a["alive"]:
			if current_map == "aim_map" and not a["is_player"] and phase == "LIVE":
				var rt: float = float(a.get("respawn_timer", 0.0))
				if rt > 0.0:
					rt -= delta
					a["respawn_timer"] = rt
					if rt <= 0.0:
						a["alive"] = true
						a["hp"] = 100
						a["blind_timer"] = 0.0
						var sp_rect: Rect2 = MAPS["aim_map"]["spawns"][a["team"]]
						var sp2 := Vector2(randf_range(640.0, 1760.0), randf_range(640.0, 960.0)) if game_mode == "train" else Vector2(randf_range(sp_rect.position.x + 60.0, sp_rect.position.x + sp_rect.size.x - 60.0), randf_range(sp_rect.position.y + 40.0, sp_rect.position.y + sp_rect.size.y - 40.0))
						var bnode: CharacterBody3D = a["node"]
						bnode.global_position = to_3d(sp2, 1.0)
						bnode.visible = true
						bnode.process_mode = Node.PROCESS_MODE_INHERIT
			continue
		if float(a["fire_cd"]) > 0.0:
			a["fire_cd"] = float(a["fire_cd"]) - delta
		if float(a["blind_timer"]) > 0.0:
			a["blind_timer"] = float(a["blind_timer"]) - delta
		if float(a["reload_timer"]) > 0.0:
			a["reload_timer"] = float(a["reload_timer"]) - delta
			if float(a["reload_timer"]) <= 0.0:
				var ws: Dictionary = get_active_weapon(a)
				var wd: Dictionary = WEAPONS[ws["id"]]
				var take: int = mini(int(wd["mag"]) - int(ws["mag"]), int(ws["res"]))
				ws["mag"] = int(ws["mag"]) + take
				ws["res"] = int(ws["res"]) - take

		if a["is_player"]:
			update_player(a, delta)
		else:
			update_bot(a, delta)

	update_death_spectate(delta)
	update_grenades(delta)
	hud_accum += delta
	if hud_accum >= 0.066:
		hud_accum = 0.0
		update_hud()

func update_death_spectate(delta: float) -> void:
	var p: Dictionary = get_player()
	if p.is_empty() or p["alive"]:
		return
	if death_timer > 0.0:
		death_timer = maxf(0.0, death_timer - delta)
		if player_head != null:
			player_head.position.y = lerpf(player_head.position.y, -0.55, 6.0 * delta)
		if player_cam != null:
			player_cam.rotation_degrees.z = lerpf(player_cam.rotation_degrees.z, 34.0, 6.0 * delta)
		death_fade_alpha = lerpf(death_fade_alpha, 0.96, 3.5 * delta)
		if death_fade_rect != null:
			death_fade_rect.color.a = death_fade_alpha
	else:
		death_fade_alpha = lerpf(death_fade_alpha, 0.0, 6.0 * delta)
		if death_fade_rect != null:
			death_fade_rect.color.a = death_fade_alpha
		var alive_list: Array = []
		for a in actors:
			if a["alive"] and not a["is_player"]:
				alive_list.append(a)
		if alive_list.is_empty():
			if spectate_bar != null: spectate_bar.visible = false
			return
		var mate: Dictionary = {}
		for a in alive_list:
			if str(a["id"]) == spectate_id:
				mate = a
				break
		if mate.is_empty():
			spectate_idx = posmod(spectate_idx, alive_list.size())
			mate = alive_list[spectate_idx]
		if spectate_cam != null:
			spectate_id = str(mate["id"])
			var mbody: CharacterBody3D = mate["node"]
			var fwd: Vector3 = -mbody.global_transform.basis.z
			spectate_cam.global_position = mbody.global_position + Vector3(0, 0.62, 0) + fwd * 0.25
			spectate_cam.look_at(spectate_cam.global_position + fwd * 10.0, Vector3.UP)
			spectate_cam.current = true
			if spectate_bar != null: spectate_bar.visible = true
			var t_tag: String = "[%s]" % str(mate["team"])
			var sp_txt: String = "%s %s · HP %d" % [t_tag, spectate_id, int(mate["hp"])]
			if spectate_lbl != null: spectate_lbl.text = sp_txt
			lbl_banner.text = "НАБЛЮДЕНИЕ: " + sp_txt

func cycle_spectate(step: int) -> void:
	var alive_list: Array = []
	for a in actors:
		if a["alive"] and not a["is_player"]:
			alive_list.append(a)
	if alive_list.is_empty():
		return
	var cur_i: int = 0
	for i in range(alive_list.size()):
		if str(alive_list[i]["id"]) == spectate_id:
			cur_i = i
			break
	spectate_idx = posmod(cur_i + step, alive_list.size())
	spectate_id = str(alive_list[spectate_idx]["id"])
	play_tone(620.0, 0.03, 0.10, 0.0, true)

func update_player(p: Dictionary, delta: float) -> void:
	var body: CharacterBody3D = p["node"]
	# Freeze before round (buy phase)
	if phase == "BUY" and freeze_timer > 0.0:
		body.velocity = Vector3.ZERO
		body.move_and_slide()
		fire_held = false
		joy_vec = Vector2.ZERO
		return
	var move_2d: Vector2 = joy_vec
	if move_2d.length() < 0.05:
		if Input.is_key_pressed(KEY_W): move_2d.y -= 1.0
		if Input.is_key_pressed(KEY_S): move_2d.y += 1.0
		if Input.is_key_pressed(KEY_A): move_2d.x -= 1.0
		if Input.is_key_pressed(KEY_D): move_2d.x += 1.0

	var target_cam_y := 0.15 if is_crouching else 0.65
	player_head.position.y = lerpf(player_head.position.y, target_cam_y, 12.0 * delta)

	var wd: Dictionary = WEAPONS[get_active_weapon(p)["id"]]
	var base_spd: float = float(wd["speed"]) * (0.55 if is_crouching else 1.0)
	var dir: Vector3 = (body.transform.basis * Vector3(move_2d.x, 0, move_2d.y)).normalized()
	if body.is_on_floor():
		bhop_grace = maxf(0.0, bhop_grace - delta)
		if bhop_grace <= 0.0:
			bhop_speed = lerpf(bhop_speed, base_spd, 20.0 * delta)
	var spd: float = maxf(base_spd, bhop_speed)
	body.velocity.x = dir.x * spd
	body.velocity.z = dir.z * spd
	var want_hop: bool = jump_queued or (game_mode == "train" and Input.is_key_pressed(KEY_SPACE))
	if not body.is_on_floor():
		body.velocity.y -= 14.0 * delta
		bhop_grace = 0.16
	elif want_hop:
		body.velocity.y = 5.6
		is_crouching = false
		if dir.length() > 0.1:
			bhop_speed = minf(10.8, maxf(base_spd, bhop_speed) + 0.85)
	jump_queued = false
	body.move_and_slide()

	var hspd: float = Vector2(body.velocity.x, body.velocity.z).length()
	if body.is_on_floor() and hspd > 0.8:
		step_timer -= delta
		if step_timer <= 0.0:
			var is_run: bool = (not is_crouching) and hspd > 4.2
			play_footstep(is_crouching, is_run)
			step_timer = 0.52 if is_crouching else (0.29 if is_run else 0.36)
	else:
		step_timer = 0.05

	if buy_panel.visible and not can_player_buy(p):
		close_buy_menu()

	var pc_fire: bool = (not OS.has_feature("mobile")) and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
	var want_fire: bool = (fire_held or pc_fire) and not buy_panel.visible and phase == "LIVE"
	if p["slot"] == "grenade" and active_grenade_id != "" and phase == "LIVE":
		if want_fire:
			if not gren_charging:
				gren_charging = true
				gren_charge_time = 0.0
				play_tone(640.0, 0.03, 0.10, 820.0, true)
			gren_charge_time += delta
			prog_bar.visible = true
			prog_bar.value = clampf(gren_charge_time / 0.85, 0.0, 1.0) * 100.0
		elif gren_charging:
			gren_charging = false
			prog_bar.visible = false
			var g_to_throw: String = active_grenade_id
			if gren_charge_time < 0.22:
				throw_specific_grenade(p, g_to_throw, 9.2, 3.2)
			else:
				var pwr: float = clampf((gren_charge_time - 0.22) / 0.63, 0.0, 1.0)
				throw_specific_grenade(p, g_to_throw, lerpf(15.5, 25.0, pwr), 5.0)
			if int(p["grenades"].get(g_to_throw, 0)) <= 0:
				var nxt: String = prev_weapon_slot
				if nxt == "primary" and p["weapons"]["primary"] == null:
					nxt = "pistol"
				p["slot"] = nxt
				active_grenade_id = ""
				update_gun_visual(p)
	elif want_fire and phase == "LIVE":
		fire_weapon(p, player_cam.global_position, -player_cam.global_transform.basis.z)

	var p2: Vector2 = to_2d(body.global_position)
	var sites: Dictionary = MAPS[current_map]["sites"]
	var site: String = ""
	for k in sites.keys():
		var rect: Rect2 = sites[k]
		if rect.has_point(p2):
			site = str(k)

	var can_plant: bool = (phase == "LIVE" and p["team"] == "T" and bomb_state == "CARRIED" and bomb_carrier == p and site != "")
	var b_horiz: float = Vector2(body.global_position.x - bomb_pos.x, body.global_position.z - bomb_pos.z).length()
	var can_defuse: bool = (phase == "LIVE" and p["team"] == "CT" and bomb_state == "PLANTED" and b_horiz < 3.4 and absf(body.global_position.y - bomb_pos.y) < 2.6)
	btn_plant.visible = can_plant
	btn_defuse.visible = can_defuse

	if (plant_held or Input.is_key_pressed(KEY_E)) and can_plant:
		if not plant_anim_mode:
			plant_anim_mode = true
			plant_beep_acc = 0.0
			build_c4_hand_model()
		plant_beep_acc += delta
		if plant_beep_acc >= 0.35:
			plant_beep_acc = 0.0
			play_tone(1500.0 + randf_range(-120.0, 180.0), 0.04, 0.14, 0.0, true)
		action_progress += delta / 2.6
		prog_bar.visible = true
		prog_bar.value = action_progress * 100.0
		if action_progress >= 1.0:
			plant_anim_mode = false
			update_gun_visual(p)
			plant_bomb(body.global_position, site, p)
	elif (defuse_held or Input.is_key_pressed(KEY_E)) and can_defuse:
		action_progress += delta / 3.0
		prog_bar.visible = true
		prog_bar.value = action_progress * 100.0
		if action_progress >= 1.0:
			bomb_state = "DEFUSED"
			bomb_mesh.visible = false
			prog_bar.visible = false
			play_tone(1200.0, 0.25, 0.2, 1600.0, true)
			end_round("CT", "Бомба обезврежена")
	else:
		if plant_anim_mode:
			plant_anim_mode = false
			update_gun_visual(p)
		action_progress = 0.0
		prog_bar.visible = false

func plant_bomb(pos: Vector3, site: String, planter: Dictionary) -> void:
	bomb_state = "PLANTED"
	var plant_y: float = maxf(0.06, pos.y - 0.86)
	if get_world_3d() != null and get_world_3d().direct_space_state != null:
		var pq := PhysicsRayQueryParameters3D.create(pos + Vector3(0, 0.6, 0), pos - Vector3(0, 4.0, 0), 1)
		var pres := get_world_3d().direct_space_state.intersect_ray(pq)
		if not pres.is_empty():
			plant_y = float(pres["position"].y) + 0.06
	bomb_pos = Vector3(pos.x, plant_y, pos.z)
	bomb_site = site
	bomb_timer = 40.0
	bomb_beep_acc = 0.0
	bomb_mesh.position = bomb_pos
	bomb_mesh.visible = true
	planter["money"] = mini(16000, int(planter["money"]) + 300)
	prog_bar.visible = false
	play_tone(2200.0, 0.15, 0.25, 0.0, true)
	lbl_banner.text = "БОМБА УСТАНОВЛЕНА НА ТОЧКЕ %s!" % site

func nearest_wp_idx(pos2: Vector2, wps: Array) -> int:
	var best_i: int = 0
	var best_d: float = 999999.0
	for i in range(wps.size()):
		var d: float = pos2.distance_to(wps[i])
		if d < best_d:
			best_d = d
			best_i = i
	return best_i

func compute_wp_path(start_idx: int, goal_idx: int, graph: Dictionary) -> Array:
	if start_idx == goal_idx:
		return [goal_idx]
	var queue: Array = [start_idx]
	var parent: Dictionary = {start_idx: -1}
	while not queue.is_empty():
		var cur: int = int(queue.pop_front())
		if cur == goal_idx:
			break
		for nxt in graph[cur]:
			if not parent.has(nxt):
				parent[nxt] = cur
				queue.append(nxt)
	if not parent.has(goal_idx):
		return [goal_idx]
	var path: Array = []
	var step: int = goal_idx
	while step != -1:
		path.push_front(step)
		step = int(parent[step])
	return path

func animate_bot_limbs(body: CharacterBody3D, bot: Dictionary, speed: float, delta: float) -> void:
	var cam := get_viewport().get_camera_3d()
	if cam != null and body.global_position.distance_squared_to(cam.global_position) > 2800.0:
		return
	var leg_l: Node3D = body.get_node_or_null("LegL")
	var leg_r: Node3D = body.get_node_or_null("LegR")
	var arm_l: Node3D = body.get_node_or_null("ArmL")
	var arm_r: Node3D = body.get_node_or_null("ArmR")
	var wh: Node3D = body.get_node_or_null("WeaponHolder")
	var head_p: Node3D = body.get_node_or_null("HeadPiv")
	var torso: MeshInstance3D = body.get_node_or_null("TorsoMesh") if body.has_node("TorsoMesh") else null
	var draw_t: float = maxf(0.0, float(bot.get("draw_t", 0.0)) - delta)
	bot["draw_t"] = draw_t
	var fire_t: float = maxf(0.0, float(bot.get("fire_anim_t", 0.0)) - delta)
	bot["fire_anim_t"] = fire_t
	var rel_t: float = float(bot.get("reload_timer", 0.0))
	var draw_lift: float = sin(clampf(draw_t / 0.55, 0.0, 1.0) * PI) * 0.65 if draw_t > 0.0 else 0.0
	var fire_kick: float = sin(clampf(fire_t / 0.16, 0.0, 1.0) * PI) * 0.28 if fire_t > 0.0 else 0.0
	var rack_w: float = sin(clampf((0.40 - draw_t) / 0.40, 0.0, 1.0) * PI) * 0.9 if (draw_t > 0.0 and draw_t < 0.40) else 0.0
	# Reload stages for third-person
	var rel_amt: float = 0.0
	if rel_t > 0.05:
		var rmax: float = 2.5
		var ws: Dictionary = get_active_weapon(bot)
		if not ws.is_empty():
			rmax = maxf(0.5, float(WEAPONS.get(str(ws.get("id", "")), {}).get("reload", 2.5)))
		var rp: float = 1.0 - clampf(rel_t / rmax, 0.0, 1.0)
		rel_amt = sin(rp * PI)
	var spd_n: float = clampf(speed / 5.5, 0.0, 1.0)
	if speed > 0.25:
		bot["anim_t"] = float(bot.get("anim_t", 0.0)) + delta * lerpf(3.2, 7.5, spd_n)
		var ph: float = float(bot["anim_t"])
		var sw: float = sin(ph) * lerpf(0.35, 0.95, spd_n)
		var bob: float = abs(cos(ph)) * lerpf(0.02, 0.08, spd_n)
		if leg_l != null:
			leg_l.rotation.x = lerpf(leg_l.rotation.x, sw, 20.0 * delta)
			leg_l.position.y = lerpf(leg_l.position.y, -0.10 + maxf(0.0, sin(ph)) * 0.06, 12.0 * delta)
		if leg_r != null:
			leg_r.rotation.x = lerpf(leg_r.rotation.x, -sw, 20.0 * delta)
			leg_r.position.y = lerpf(leg_r.position.y, -0.10 + maxf(0.0, -sin(ph)) * 0.06, 12.0 * delta)
		if arm_l != null:
			var alx: float = -sw * 0.55 + draw_lift * 0.7 + rack_w * 0.9 + rel_amt * 0.85
			arm_l.rotation.x = lerpf(arm_l.rotation.x, alx, 12.0 * delta)
			arm_l.rotation.y = lerpf(arm_l.rotation.y, rack_w * -0.6 + rel_amt * 0.4, 12.0 * delta)
			arm_l.rotation.z = lerpf(arm_l.rotation.z, rel_amt * -0.35, 10.0 * delta)
		if arm_r != null:
			arm_r.rotation.x = lerpf(arm_r.rotation.x, sw * 0.28 - draw_lift * 0.85 + fire_kick + rel_amt * 0.15, 20.0 * delta)
			arm_r.rotation.z = lerpf(arm_r.rotation.z, rack_w * -0.25 + fire_kick * 0.2, 12.0 * delta)
		if head_p != null:
			head_p.position.y = lerpf(head_p.position.y, 0.64 + bob * 0.5, 10.0 * delta)
			head_p.rotation.z = lerpf(head_p.rotation.z, cos(ph) * 0.05, 10.0 * delta)
		if wh != null:
			wh.position.y = lerpf(wh.position.y, 0.18 + bob * 0.4 - draw_lift * 0.14 - rel_amt * 0.08, 12.0 * delta)
			wh.position.z = lerpf(wh.position.z, -0.44 + fire_kick * 0.2 + rack_w * 0.05, 20.0 * delta)
			wh.rotation = wh.rotation.lerp(Vector3(-draw_lift * 0.5 + fire_kick * 0.4 - rel_amt * 0.25, rack_w * 0.3 + sin(ph) * 0.03, rack_w * -0.3), 12.0 * delta)
	else:
		# Idle / aim hold — smooth settle
		if leg_l != null: leg_l.rotation.x = lerpf(leg_l.rotation.x, 0.05, 8.0 * delta)
		if leg_r != null: leg_r.rotation.x = lerpf(leg_r.rotation.x, -0.05, 8.0 * delta)
		if arm_l != null:
			arm_l.rotation.x = lerpf(arm_l.rotation.x, draw_lift * 0.7 + rack_w * 0.9 + rel_amt * 0.9 - 0.15, 10.0 * delta)
			arm_l.rotation.y = lerpf(arm_l.rotation.y, rack_w * -0.55 + rel_amt * 0.45, 10.0 * delta)
			arm_l.rotation.z = lerpf(arm_l.rotation.z, rel_amt * -0.4, 10.0 * delta)
		if arm_r != null:
			arm_r.rotation.x = lerpf(arm_r.rotation.x, -0.25 - draw_lift * 0.8 + fire_kick, 12.0 * delta)
			arm_r.rotation.z = lerpf(arm_r.rotation.z, rack_w * -0.2, 10.0 * delta)
		if head_p != null:
			head_p.position.y = lerpf(head_p.position.y, 0.64, 8.0 * delta)
			head_p.rotation.z = lerpf(head_p.rotation.z, 0.0, 8.0 * delta)
		if wh != null:
			wh.position.y = lerpf(wh.position.y, 0.18 - draw_lift * 0.12 - rel_amt * 0.1, 10.0 * delta)
			wh.position.z = lerpf(wh.position.z, -0.44 + fire_kick * 0.15, 12.0 * delta)
			wh.rotation = wh.rotation.lerp(Vector3(-0.08 - draw_lift * 0.5 + fire_kick * 0.35 - rel_amt * 0.3, rack_w * 0.25, -0.05), 10.0 * delta)


func update_bot(bot: Dictionary, delta: float) -> void:
	if phase != "LIVE":
		return
	var body: CharacterBody3D = bot["node"]
	if not body.is_on_floor():
		body.velocity.y -= 14.0 * delta

	if float(bot["blind_timer"]) > 0.0:
		body.rotate_y(3.5 * delta)
		body.velocity.x = 0.0
		body.velocity.z = 0.0
		body.move_and_slide()
		return

	var sep := Vector3.ZERO
	for other in actors:
		if other == bot or not other["alive"]:
			continue
		var obody: CharacterBody3D = other["node"]
		var diff: Vector3 = body.global_position - obody.global_position
		diff.y = 0.0
		var dist: float = diff.length()
		if dist > 0.01 and dist < 2.1:
			sep += diff.normalized() * (2.1 - dist) * 2.4

	if current_map == "aim_map" and game_mode == "train":
		bot["strafe_timer"] = float(bot["strafe_timer"]) - delta
		if float(bot["strafe_timer"]) <= 0.0:
			bot["strafe_dir"] = -1.0 if randf() < 0.5 else 1.0
			bot["strafe_timer"] = randf_range(0.6, 1.4)
		var p_act: Dictionary = get_player()
		if not p_act.is_empty() and p_act["alive"]:
			var to_p: Vector3 = p_act["node"].global_position - body.global_position
			to_p.y = 0.0
			if to_p.length() > 0.1:
				body.rotation.y = lerp_angle(body.rotation.y, atan2(-to_p.x, -to_p.z), 8.0 * delta)
		var mv_x: float = float(bot["strafe_dir"]) * 2.2
		body.velocity.x = mv_x + sep.x
		body.velocity.z = sep.z
		body.move_and_slide()
		animate_bot_limbs(body, bot, absf(mv_x), delta)
		return

	var react_mult: float = 1.30 if difficulty == "easy" else (0.58 if difficulty == "hard" else 0.90)
	bot["crouch_t"] = maxf(0.0, float(bot.get("crouch_t", 0.0)) - delta)
	bot["crouch_cd"] = maxf(0.0, float(bot.get("crouch_cd", 0.0)) - delta)
	var is_bot_crouch: bool = float(bot["crouch_t"]) > 0.0
	body.scale.y = lerpf(body.scale.y, 0.72 if is_bot_crouch else 1.0, 12.0 * delta)
	var eye_h: float = 0.96 if is_bot_crouch else 1.32
	var eye_pos: Vector3 = body.global_position + Vector3(0, eye_h, 0)

	var target: Dictionary = bot.get("cached_target", {})
	var best_d: float = 70.0 if current_map == "aim_map" else 42.0
	if target.is_empty() or not target.get("alive", false):
		target = {}
	else:
		best_d = body.global_position.distance_to(target["node"].global_position)
		# Strict LOS check every frame on active target so bots never shoot through walls
		if not has_los(eye_pos, target["node"].global_position + Vector3(0, 1.24, 0), body):
			target = {}
			bot["cached_target"] = {}

	var los_cd: float = float(bot.get("los_cd", 0.0)) - delta
	if los_cd <= 0.0:
		los_cd = 0.16 + randf_range(0.0, 0.05)
		target = {}
		best_d = 70.0 if current_map == "aim_map" else 42.0
		for other in actors:
			if not other["alive"] or other["team"] == bot["team"]:
				continue
			var obody: CharacterBody3D = other["node"]
			var d: float = body.global_position.distance_to(obody.global_position)
			if d < best_d and has_los(eye_pos, obody.global_position + Vector3(0, 1.24, 0), body):
				best_d = d
				target = other
		bot["cached_target"] = target
	bot["los_cd"] = los_cd

	if not target.is_empty():
		var tbody: CharacterBody3D = target["node"]
		var tpos: Vector3 = tbody.global_position
		var to_enemy: Vector3 = tpos - body.global_position
		to_enemy.y = 0.0
		if to_enemy.length() > 0.05:
			var target_yaw: float = atan2(-to_enemy.x, -to_enemy.z)
			# Smooth aim turn — not instant snap
			var turn_spd: float = 10.0 if difficulty == "hard" else (6.0 if difficulty == "easy" else 8.0)
			body.rotation.y = lerp_angle(body.rotation.y, target_yaw, turn_spd * delta)
		# Tactical crouch peek at mid range
		if best_d > 6.0 and best_d < 22.0 and float(bot["crouch_cd"]) <= 0.0 and randf() < 0.05:
			bot["crouch_t"] = randf_range(0.45, 0.95)
			bot["crouch_cd"] = randf_range(1.4, 2.6)
		# Low HP: longer retreat + prefer cover strafe
		var low_hp: bool = int(bot["hp"]) < 40
		var reloading: bool = float(bot.get("reload_timer", 0.0)) > 0.0
		bot["burst_pause"] = maxf(0.0, float(bot.get("burst_pause", 0.0)) - delta)
		# Hold fire while reloading or if enemy too close with knife advantage
		if not reloading and float(bot["fire_cd"]) <= 0.0 and float(bot["burst_pause"]) <= 0.0:
			var aim_err: float = 0.048 if difficulty == "easy" else (0.009 if difficulty == "hard" else 0.020)
			# Lead slightly if target moving
			var lead: Vector3 = Vector3.ZERO
			if tbody.velocity.length() > 1.0:
				lead = tbody.velocity.normalized() * clampf(best_d * 0.02, 0.0, 0.35)
			var aim_pt: Vector3 = tpos + lead + Vector3(randf_range(-aim_err, aim_err) * best_d * 0.22, 1.20 + randf_range(-0.06, 0.12), randf_range(-aim_err, aim_err) * best_d * 0.22)
			var aim_dir: Vector3 = (aim_pt - eye_pos).normalized()
			fire_weapon(bot, eye_pos, aim_dir)
			bot["fire_anim_t"] = 0.16
			bot["fire_cd"] = maxf(float(bot["fire_cd"]), 0.14 * react_mult)
			var bl: int = int(bot.get("burst_left", 0)) - 1
			if bl <= 0:
				bot["burst_left"] = randi_range(2, 4) if best_d > 12.0 else randi_range(3, 7)
				bot["burst_pause"] = (0.22 if best_d > 16.0 else 0.10) * react_mult
			else:
				bot["burst_left"] = bl

		bot["strafe_timer"] = float(bot["strafe_timer"]) - delta
		if float(bot["strafe_timer"]) <= 0.0:
			# Prefer longer counter-strafes like CS
			bot["strafe_dir"] = -float(bot.get("strafe_dir", 1.0))
			bot["strafe_timer"] = randf_range(0.45, 1.10)
		var dir_e: Vector3 = to_enemy.normalized() if to_enemy.length() > 0.05 else body.global_transform.basis.z
		var side: Vector3 = dir_e.cross(Vector3.UP) * float(bot["strafe_dir"])
		if not has_los(body.global_position + Vector3(0, 0.85, 0), body.global_position + Vector3(0, 0.85, 0) + side * 1.3, body):
			bot["strafe_dir"] = -float(bot["strafe_dir"])
			side = -side
		# Distance control: close gap / hold / fall back
		var fwd_push: float = 0.0
		if reloading:
			fwd_push = -0.55
		elif low_hp and best_d < 12.0:
			fwd_push = -0.65
		elif best_d > 16.0:
			fwd_push = 0.40
		elif best_d < 5.0:
			fwd_push = -0.40
		else:
			fwd_push = 0.05
		var side_w: float = 0.90
		var move_spd: float = (2.2 if is_bot_crouch else 4.0)
		var wish_combat: Vector3 = (side * side_w + dir_e * fwd_push)
		if wish_combat.length() > 0.05:
			wish_combat = wish_combat.normalized()
		if not has_los(body.global_position + Vector3(0, 0.85, 0), body.global_position + Vector3(0, 0.85, 0) + wish_combat * 1.15, body):
			wish_combat = side if has_los(body.global_position + Vector3(0, 0.85, 0), body.global_position + Vector3(0, 0.85, 0) + side * 1.1, body) else -side
		var move_v: Vector3 = wish_combat * move_spd + sep
		body.velocity.x = move_v.x
		body.velocity.z = move_v.z
		if not body.is_on_floor():
			body.velocity.y -= 22.0 * delta
		else:
			if not is_bot_crouch and best_d > 4.0 and randf() < 0.008:
				body.velocity.y = 6.2
			else:
				body.velocity.y = 0.0
		body.move_and_slide()
		animate_bot_limbs(body, bot, Vector2(move_v.x, move_v.z).length(), delta)
		return

	var mdata: Dictionary = MAPS[current_map]
	var wps: Array = mdata["waypoints"]
	var graph: Dictionary = mdata["graph"]
	var lanes: Dictionary = mdata["lanes"]
	var sites: Dictionary = mdata["sites"]

	var b2: Vector2 = to_2d(body.global_position)
	var role: String = str(bot.get("role", "rush"))
	var g_idx: int = int(lanes[bot["lane"]])
	var goal_key: String = str(bot["lane"])
	if role == "roam" and wps.size() > 0:
		var r_idx: int = int(bot.get("roam_idx", -1))
		if r_idx < 0 or r_idx >= wps.size():
			r_idx = randi() % wps.size()
			bot["roam_idx"] = r_idx
		g_idx = r_idx
		goal_key = "ROAM_%d" % r_idx
	var goal_2d: Vector2 = wps[g_idx]

	if bomb_state == "PLANTED":
		var b_2d: Vector2 = to_2d(bomb_pos)
		var b_ang: float = float(abs(hash(str(bot["id"]))) % 360) * 0.017453
		if bot["team"] == "CT":
			var is_closest_ct: bool = true
			var my_d: float = body.global_position.distance_to(bomb_pos)
			for other in actors:
				if other != bot and other["alive"] and other["team"] == "CT":
					if other["node"].global_position.distance_to(bomb_pos) < my_d - 0.5:
						is_closest_ct = false
						break
			if is_closest_ct:
				goal_2d = b_2d
				goal_key = "PLANTED_DEFUSE"
				if my_d < 2.6:
					bomb_state = "DEFUSED"
					bomb_mesh.visible = false
					end_round("CT", "Бот обезвредил C4")
					return
			else:
				goal_2d = b_2d + Vector2(cos(b_ang), sin(b_ang)) * 180.0
				goal_key = "PLANTED_COVER_CT"
		else:
			goal_2d = b_2d + Vector2(cos(b_ang), sin(b_ang)) * 165.0
			goal_key = "PLANTED_GUARD_T"
		g_idx = nearest_wp_idx(goal_2d, wps)
	elif bot["team"] == "T" and bomb_state == "CARRIED" and bomb_carrier == bot:
		var t_site_rect: Rect2 = sites[bot["target_site"]]
		goal_2d = t_site_rect.position + t_site_rect.size * 0.5
		g_idx = nearest_wp_idx(goal_2d, wps)
		goal_key = "CARRIER_" + str(bot["target_site"])
		if t_site_rect.has_point(b2):
			plant_bomb(body.global_position, str(bot["target_site"]), bot)
			return

	var wp_path: Array = bot["wp_path"]
	if str(bot["wp_goal_key"]) != goal_key or wp_path.is_empty():
		bot["wp_path"] = compute_grid_path(body.global_position, goal_2d)
		bot["wp_step"] = 0
		bot["wp_goal_key"] = goal_key
		wp_path = bot["wp_path"]

	var step_i: int = int(bot["wp_step"])
	var nav_2d: Vector2 = goal_2d
	if step_i < wp_path.size():
		nav_2d = wp_path[step_i]
		if b2.distance_to(nav_2d) < 18.0:
			bot["wp_step"] = step_i + 1

	var dir3: Vector3 = to_3d(nav_2d, body.global_position.y) - body.global_position
	dir3.y = 0.0
	if dir3.length() > 0.60:
		var wish_dir: Vector3 = dir3.normalized()
		var probe_o: Vector3 = body.global_position + Vector3(0, 1.05, 0)
		var low_blocked: bool = not has_los(body.global_position + Vector3(0, 0.40, 0), body.global_position + Vector3(0, 0.40, 0) + wish_dir * 1.25, body)
		var high_blocked: bool = not has_los(probe_o, probe_o + wish_dir * 1.35, body)
		if low_blocked and not high_blocked and body.is_on_floor():
			body.velocity.y = 6.8
		elif high_blocked or body.is_on_wall():
			var av_pref: float = float(bot.get("avoid_dir", 1.0 if (int(bot["id"].hash()) % 2 == 0) else -1.0))
			var steered: bool = false
			for ang in [0.48, 0.92, 1.38]:
				var d_a: Vector3 = wish_dir.rotated(Vector3.UP, ang * av_pref)
				var d_b: Vector3 = wish_dir.rotated(Vector3.UP, -ang * av_pref)
				if has_los(probe_o, probe_o + d_a * 1.65, body):
					wish_dir = d_a
					steered = true
					break
				elif has_los(probe_o, probe_o + d_b * 1.65, body):
					wish_dir = d_b
					bot["avoid_dir"] = -av_pref
					steered = true
					break
			if not steered:
				wish_dir = wish_dir.rotated(Vector3.UP, 1.65 * av_pref)
		dir3 = (wish_dir * 4.8 + sep)
		var move_dir: Vector3 = Vector3(dir3.x, 0, dir3.z)
		if move_dir.length() > 0.1:
			var target_yaw: float = atan2(-move_dir.x, -move_dir.z)
			body.rotation.y = lerp_angle(body.rotation.y, target_yaw, 8.5 * delta)
		body.velocity.x = dir3.x
		body.velocity.z = dir3.z
		bot["stuck_timer"] = float(bot["stuck_timer"]) + delta
		if float(bot["stuck_timer"]) > 0.65:
			var moved: float = body.global_position.distance_to(bot["last_pos"])
			bot["last_pos"] = body.global_position
			bot["stuck_timer"] = 0.0
			if moved < 0.42:
				bot["avoid_dir"] = -float(bot.get("avoid_dir", 1.0))
				if body.is_on_floor():
					body.velocity.y = 6.6
				if wps.size() > 0:
					bot["roam_idx"] = randi() % wps.size()
					bot["role"] = "roam"
				bot["wp_goal_key"] = ""
	else:
		body.velocity.x = 0.0
		body.velocity.z = 0.0
		body.rotate_y(sin(Time.get_ticks_msec() * 0.0022 + float(bot["anim_t"])) * 1.15 * delta)
		bot["stuck_timer"] = float(bot["stuck_timer"]) + delta
		var hold_limit: float = float(bot.get("hold_timer", 0.0))
		if hold_limit <= 0.0:
			hold_limit = randf_range(1.2, 2.8)
			bot["hold_timer"] = hold_limit
		if float(bot["stuck_timer"]) > hold_limit:
			bot["stuck_timer"] = 0.0
			bot["hold_timer"] = randf_range(1.2, 2.8)
			var next_roles := ["rush", "lurk", "anchor", "roam"]
			bot["role"] = next_roles[randi() % next_roles.size()]
			var next_lanes := ["A_LONG", "A_SHORT", "MID", "B_TUN"]
			bot["lane"] = next_lanes[randi() % next_lanes.size()]
			if wps.size() > 0:
				bot["roam_idx"] = randi() % wps.size()
			bot["wp_goal_key"] = ""
	if not body.is_on_floor():
		body.velocity.y -= 22.0 * delta
	elif body.velocity.y < 0.0:
		body.velocity.y = 0.0
	body.move_and_slide()
	animate_bot_limbs(body, bot, Vector2(body.velocity.x, body.velocity.z).length(), delta)

func has_los(from: Vector3, to: Vector3, exclude_body: Node = null) -> bool:
	var q := PhysicsRayQueryParameters3D.create(from, to)
	q.collision_mask = 1
	if exclude_body != null:
		q.exclude = [exclude_body]
	var res: Dictionary = get_world_3d().direct_space_state.intersect_ray(q)
	return res.is_empty()

func fire_weapon(a: Dictionary, origin: Vector3, dir: Vector3) -> void:
	if float(a["fire_cd"]) > 0.0 or float(a["reload_timer"]) > 0.0:
		return
	var ws: Dictionary = get_active_weapon(a)
	var wd: Dictionary = WEAPONS[ws["id"]]
	if not a.get("is_player", false):
		a["fire_anim_t"] = 0.14
	if WEAPONS[ws["id"]]["slot"] != "knife" and int(ws["mag"]) <= 0:
		start_reload(a)
		return

	if WEAPONS[ws["id"]]["slot"] != "knife":
		ws["mag"] = int(ws["mag"]) - 1
	a["fire_cd"] = float(wd["rate"])

	if a["is_player"]:
		var fw_id: String = str(ws["id"])
		sfx_shoot(fw_id)
		if WEAPONS[fw_id]["slot"] == "knife":
			knife_slash_timer = 0.28
			knife_slash_dir = -knife_slash_dir
			knife_slash_mode = 1 - knife_slash_mode
		elif fw_id == "dualies":
			dualies_side = 1 - dualies_side
			if dualies_side == 0:
				dual_recoil_r = 0.068
			else:
				dual_recoil_l = 0.068
			gun_recoil = 0.022
			gun_recoil_rot = 3.2
		else:
			gun_recoil = 0.075
			gun_recoil_rot = 8.5
		if WEAPONS[fw_id]["slot"] != "knife":
			recoil_shot_idx += 1
			recoil_reset_timer = 0.26
			var mag_cap: int = maxi(1, int(wd.get("mag", 30)))
			var climb_limit: int = maxi(3, mag_cap - 3)
			var r_pitch: float = 0.018
			var r_yaw: float = sin(float(recoil_shot_idx) * 0.75) * 0.007
			if fw_id == "negev":
				if recoil_shot_idx <= 10:
					r_pitch = 0.024
					r_yaw = sin(float(recoil_shot_idx) * 0.85) * 0.015
				else:
					r_pitch = 0.0
					r_yaw = sin(float(recoil_shot_idx) * 0.95) * 0.0022
			elif fw_id == "awp":
				r_pitch = 0.055; r_yaw = randf_range(-0.010, 0.010)
			elif fw_id in ["scar20", "g3sg1"]:
				r_pitch = 0.032; r_yaw = sin(float(recoil_shot_idx) * 0.7) * 0.006
			elif fw_id == "ssg08":
				r_pitch = 0.036; r_yaw = randf_range(-0.007, 0.007)
			elif fw_id == "deagle":
				r_pitch = 0.044; r_yaw = randf_range(-0.009, 0.009)
			elif fw_id == "xm1014":
				r_pitch = 0.048; r_yaw = randf_range(-0.012, 0.012)
			elif fw_id == "ak47":
				r_pitch = 0.025; r_yaw = sin(float(recoil_shot_idx) * 0.68) * 0.011
			elif fw_id in ["galil", "famas", "aug", "sg553", "m4a4"]:
				r_pitch = 0.019; r_yaw = sin(float(recoil_shot_idx) * 0.65) * 0.008
			elif fw_id == "m4a1s":
				r_pitch = 0.015; r_yaw = sin(float(recoil_shot_idx) * 0.60) * 0.006
			elif fw_id in ["mac10", "mp9", "mp7", "mp5sd", "p90"]:
				r_pitch = 0.013; r_yaw = sin(float(recoil_shot_idx) * 0.85) * 0.009
			if fw_id != "negev" and recoil_shot_idx > climb_limit:
				r_pitch = 0.0
			if player_head != null and player_body != null:
				player_head.rotation.x = clampf(player_head.rotation.x + r_pitch, -1.35, 1.35)
				player_body.rotate_y(r_yaw)
				recoil_pitch = minf(0.22, recoil_pitch + r_pitch * 0.65)
				recoil_yaw = clampf(recoil_yaw + r_yaw * 0.65, -0.10, 0.10)
			if fw_id in ["awp", "ssg08"]:
				if scope_level > 0:
					rescoping_level = scope_level
					scope_level = 0
					apply_scope_state()
				bolt_duration = float(wd["rate"]) * 0.86
				bolt_timer = bolt_duration
		if muzzle_flash_mesh != null and WEAPONS[fw_id]["slot"] != "knife":
			if fw_id == "dualies":
				muzzle_flash_mesh.position = Vector3(-0.24 if dualies_side == 1 else 0.0, 0.028, -0.22)
			muzzle_flash_mesh.visible = true
			muzzle_timer = 0.05
	else:
		var p: Dictionary = get_player()
		if not p.is_empty() and p["node"] != null and bot_sfx_cd <= 0.0:
			var d: float = p["node"].global_position.distance_to(a["node"].global_position)
			if d < 28.0:
				var atten: float = pow(clampf(1.0 - d / 28.0, 0.05, 1.0), 1.6) * 0.72
				sfx_shoot(str(ws["id"]), atten)
				bot_sfx_cd = 0.085

	var is_gun: bool = (WEAPONS[ws["id"]]["slot"] != "knife")
	var tracer_start: Vector3 = origin + dir * 0.45
	if a["is_player"] and player_cam != null:
		var x_off: float = (-0.12 if dualies_side == 1 else 0.12) if str(ws["id"]) == "dualies" else 0.13
		tracer_start = origin + player_cam.global_transform.basis.x * x_off - player_cam.global_transform.basis.y * 0.09 + dir * 0.45
	var pellets: int = int(wd["pellets"])
	var bot_crouch: bool = (not a["is_player"]) and float(a.get("crouch_t", 0.0)) > 0.0
	var sp: float = float(wd["spread"]) * (0.6 if ((a["is_player"] and is_crouching) or bot_crouch) else 1.0)
	if str(ws["id"]) == "negev" and a["is_player"] and recoil_shot_idx > 10:
		sp *= 0.22
	for _i in pellets:
		var spread_dir: Vector3 = (dir + Vector3(randf_range(-sp, sp), randf_range(-sp, sp), randf_range(-sp, sp))).normalized()
		var end_pt: Vector3 = origin + spread_dir * float(wd["range"])
		var q := PhysicsRayQueryParameters3D.create(origin, end_pt)
		q.collision_mask = 1 | 2
		q.exclude = [a["node"]]
		var res: Dictionary = get_world_3d().direct_space_state.intersect_ray(q)
		var hit_actor: bool = false
		if not res.is_empty():
			end_pt = res["position"]
			var hit_node = res["collider"]
			for other in actors:
				if other["alive"] and other["node"] == hit_node and other["team"] != a["team"]:
					hit_actor = true
					apply_damage(other, int(wd["dmg"]), a)
					break
			if is_gun:
				spawn_bullet_impact(res["position"], res["normal"], hit_actor)
		if is_gun:
			spawn_bullet_tracer(tracer_start, end_pt)

func spawn_bullet_tracer(start_pos: Vector3, end_pos: Vector3) -> void:
	if not show_bullet_tracers or world_root == null or cached_tracer_mesh == null:
		return
	var diff: Vector3 = end_pos - start_pos
	var dist: float = diff.length()
	if dist < 0.25:
		return
	if bullet_tracers.size() >= 18:
		var old_tr: Dictionary = bullet_tracers.pop_front()
		var old_n = old_tr.get("node")
		if old_n != null and is_instance_valid(old_n):
			old_n.queue_free()
	var mi := MeshInstance3D.new()
	mi.mesh = cached_tracer_mesh
	mi.material_override = cached_tracer_mat
	var mid_pos: Vector3 = (start_pos + end_pos) * 0.5
	var up_dir: Vector3 = diff / dist
	var ref_up: Vector3 = Vector3.FORWARD if absf(up_dir.dot(Vector3.UP)) > 0.95 else Vector3.UP
	var side_x: Vector3 = ref_up.cross(up_dir).normalized()
	var ortho_z: Vector3 = side_x.cross(up_dir).normalized()
	world_root.add_child(mi)
	mi.global_transform = Transform3D(Basis(side_x, up_dir * dist, ortho_z), mid_pos)
	push_tracer(mi, 0.09)

func push_impact(mi: MeshInstance3D, timer: float = 0.35) -> void:
	var max_n: int = 6 if graphics_quality == "low" else 20
	while bullet_impacts.size() >= max_n:
		var old = bullet_impacts.pop_front()
		if old is Dictionary and old.get("node") and is_instance_valid(old["node"]):
			old["node"].queue_free()
		elif old != null and is_instance_valid(old):
			old.queue_free()
	bullet_impacts.append(mi)

func push_tracer(mi: MeshInstance3D, timer: float = 0.09) -> void:
	if graphics_quality == "low" and bullet_tracers.size() >= 4:
		var old = bullet_tracers.pop_front()
		if old is Dictionary and old.get("node") and is_instance_valid(old["node"]):
			old["node"].queue_free()
	elif bullet_tracers.size() >= 18:
		var old2 = bullet_tracers.pop_front()
		if old2 is Dictionary and old2.get("node") and is_instance_valid(old2["node"]):
			old2["node"].queue_free()
	bullet_tracers.append({"node": mi, "timer": timer})

func spawn_bullet_impact(pos: Vector3, normal: Vector3, is_flesh: bool) -> void:
	if not show_bullet_impacts or world_root == null or cached_hole_mesh == null:
		return
	if is_flesh:
		var sp := MeshInstance3D.new()
		sp.mesh = cached_flesh_mesh
		sp.material_override = cached_flesh_mat
		world_root.add_child(sp)
		sp.global_position = pos + normal * 0.03
		push_tracer(sp, 0.10)
		return
	var hole := MeshInstance3D.new()
	hole.mesh = cached_hole_mesh
	hole.material_override = cached_hole_mat
	var n_dir: Vector3 = normal.normalized()
	var ref_v: Vector3 = Vector3.RIGHT if absf(n_dir.dot(Vector3.UP)) > 0.95 else Vector3.UP
	world_root.add_child(hole)
	hole.global_transform = Transform3D(Basis.looking_at(-n_dir, ref_v), pos + n_dir * 0.012)
	# impacts stored as MeshInstance3D historically - normalize to dict via push if needed
	if graphics_quality == "low":
		while bullet_impacts.size() >= 6:
			var old_h = bullet_impacts.pop_front()
			if old_h is Dictionary and old_h.get("node") and is_instance_valid(old_h["node"]):
				old_h["node"].queue_free()
			elif old_h != null and is_instance_valid(old_h):
				old_h.queue_free()
	elif bullet_impacts.size() > 24:
		var old_h2 = bullet_impacts.pop_front()
		if old_h2 is Dictionary and old_h2.get("node") and is_instance_valid(old_h2["node"]):
			old_h2["node"].queue_free()
		elif old_h2 != null and is_instance_valid(old_h2):
			old_h2.queue_free()
	bullet_impacts.append(hole)
	var spark := MeshInstance3D.new()
	spark.mesh = cached_spark_mesh
	spark.material_override = cached_spark_mat
	world_root.add_child(spark)
	spark.global_position = pos + n_dir * 0.03
	push_tracer(spark, 0.07)

func begin_inspect(wid: String = "") -> void:
	if wid == "":
		var p0: Dictionary = get_player()
		if not p0.is_empty():
			wid = str(get_active_weapon(p0)["id"])
	inspect_total = 3.6 if wid == "butterfly" else 1.85
	inspect_timer = inspect_total
	var slot: String = str(WEAPONS.get(wid, {}).get("slot", ""))
	if slot == "knife":
		play_cached_sfx("inspect_knife", 1.0)
	elif slot == "pistol":
		play_cached_sfx("inspect_pistol", 0.95)
	else:
		play_cached_sfx("inspect_gun", 0.95)

func start_reload(a: Dictionary) -> void:
	if a.get("is_player", false):
		bolt_timer = 0.0
		rescoping_level = 0
		scope_level = 0
		apply_scope_state()
		inspect_timer = 0.0
		reload_bolt_played = false
	var ws: Dictionary = get_active_weapon(a)
	var wd: Dictionary = WEAPONS[ws["id"]]
	if int(wd["mag"]) == 0 or int(ws["mag"]) >= int(wd["mag"]) or int(ws["res"]) <= 0:
		return
	a["reload_timer"] = float(wd["reload"])
	if a.get("is_player", false):
		reload_start_dur = float(wd["reload"])
		var wid: String = str(ws["id"])
		var slot: String = str(wd.get("slot", ""))
		if wid in ["awp", "ssg08", "scar20", "g3sg1"]:
			play_cached_sfx("reload_sniper", 1.0)
		elif slot == "pistol":
			play_cached_sfx("reload_pistol", 1.0)
		else:
			play_cached_sfx("reload", 1.0)

func apply_damage(victim: Dictionary, dmg: int, attacker: Dictionary) -> void:
	var arm: int = int(victim.get("armor", 0))
	if arm > 0:
		var absorbed: int = mini(arm, maxi(1, int(round(float(dmg) * 0.35))))
		victim["armor"] = arm - absorbed
		dmg = maxi(1, dmg - absorbed)
	victim["hp"] = int(victim["hp"]) - dmg
	if victim["is_player"] and int(victim["hp"]) > 0:
		damage_alpha = 0.42
		play_noise_burst(0.075, 0.28, 105.0)
		play_tone(190.0, 0.055, 0.18, 95.0, true)
	if not attacker.is_empty() and attacker["is_player"]:
		play_tone(1100.0, 0.04, 0.18, 600.0, true)
	if int(victim["hp"]) <= 0:
		victim["hp"] = 0
		victim["alive"] = false
		if victim["is_player"]:
			damage_alpha = 0.65
			death_timer = 1.6
			fire_held = false
			inspect_timer = 0.0
			scope_level = 0
			apply_scope_state()
			if gun_pivot != null: gun_pivot.visible = false
			play_noise_burst(0.24, 0.38, 70.0)
			play_tone(310.0, 0.36, 0.25, 105.0, true)
			lbl_banner.text = "ВЫ ПОГИБЛИ!"
		var vnode: CharacterBody3D = victim["node"]
		var drop_slot: String = "primary" if victim["weapons"]["primary"] != null else ("pistol" if victim["weapons"]["pistol"] != null else "")
		if drop_slot != "" and current_map != "aim_map":
			var dw: Dictionary = victim["weapons"][drop_slot]
			var dskin: String = str(equipped_skins.get(dw["id"], "default")) if victim["is_player"] else "default"
			spawn_dropped_weapon(str(dw["id"]), drop_slot, int(dw["mag"]), int(dw["res"]), vnode.global_position + Vector3(0, 1.0, 0), Vector3(randf_range(-1.8, 1.8), 2.2, randf_range(-1.8, 1.8)), dskin)
			victim["weapons"][drop_slot] = null
		if not victim["is_player"]:
			vnode.visible = false
			vnode.process_mode = Node.PROCESS_MODE_DISABLED
			if current_map == "aim_map":
				victim["respawn_timer"] = 0.7 if game_mode == "train" else 1.8
		victim["deaths"] = int(victim.get("deaths", 0)) + 1
		if not attacker.is_empty() and attacker["team"] != victim["team"]:
			attacker["money"] = mini(16000, int(attacker["money"]) + 300)
			attacker["kills"] = int(attacker.get("kills", 0)) + 1
			if attacker.get("is_player", false):
				if not infinite_coins:
					coins += KILL_COINS
				total_kills_stat += 1
				save_settings()
		check_elimination()

func check_elimination() -> void:
	if phase != "LIVE" or game_mode == "train":
		return
	var t_alive: bool = actors.any(func(a): return a["team"] == "T" and a["alive"])
	var ct_alive: bool = actors.any(func(a): return a["team"] == "CT" and a["alive"])
	if not ct_alive:
		end_round("T", "Все CT уничтожены")
	elif not t_alive and bomb_state != "PLANTED":
		end_round("CT", "Все T уничтожены")

func end_round(winner: String, reason: String) -> void:
	if phase == "ROUND_END" or phase == "MATCH_END":
		return
	phase = "ROUND_END"
	round_end_timer = 2.0
	if winner == "T":
		score_t += 1
	else:
		score_ct += 1
	for a in actors:
		a["money"] = mini(16000, int(a["money"]) + (3250 if a["team"] == winner else 1900))
		if not a["alive"]:
			a["weapons"]["primary"] = null
			a["grenades"] = {"he": 0, "flash": 0, "smoke": 0, "molly": 0}
	play_tone(523.0 if winner == player_team else 220.0, 0.25, 0.2, 784.0 if winner == player_team else 140.0, true)
	lbl_banner.text = "%s ПОБЕДИЛИ · %s" % ["ТЕРРОРИСТЫ" if winner == "T" else "СПЕЦНАЗ", reason]

func equip_grenade(p: Dictionary, gid: String) -> void:
	if p.is_empty() or not p["alive"] or int(p["grenades"].get(gid, 0)) <= 0:
		return
	if p["slot"] == "grenade" and active_grenade_id == gid:
		begin_inspect("")
		return
	if p["slot"] != "grenade":
		prev_weapon_slot = str(p["slot"])
	p["slot"] = "grenade"
	active_grenade_id = gid
	p["reload_timer"] = 0.0
	bolt_timer = 0.0
	rescoping_level = 0
	scope_level = 0
	gren_charging = false
	gren_charge_time = 0.0
	apply_scope_state()
	update_gun_visual(p)

func throw_specific_grenade(a: Dictionary, gid: String, throw_speed: float = 18.0, up_boost: float = 4.5) -> void:
	if phase != "LIVE" or int(a["grenades"].get(gid, 0)) <= 0:
		return
	a["grenades"][gid] = int(a["grenades"][gid]) - 1
	var mi := MeshInstance3D.new()
	var sm := SphereMesh.new()
	sm.radius = 0.16
	sm.height = 0.32
	mi.mesh = sm
	mi.material_override = make_mat(GRENADES[gid]["color"])
	var body_a: CharacterBody3D = a["node"]
	var start_pos: Vector3 = player_cam.global_position if a["is_player"] else body_a.global_position + Vector3(0, 1.4, 0)
	var fwd: Vector3 = -player_cam.global_transform.basis.z if a["is_player"] else -body_a.global_transform.basis.z
	mi.position = start_pos + fwd * 0.8
	world_root.add_child(mi)
	if a["is_player"]:
		play_tone(500.0, 0.06, 0.14, 720.0, true)
	grenades_active.append({"id": gid, "node": mi, "vel": fwd * throw_speed + Vector3.UP * up_boost, "fuse": 1.35, "owner": a})

func update_grenades(delta: float) -> void:
	for i in range(grenades_active.size() - 1, -1, -1):
		var g: Dictionary = grenades_active[i]
		var gnode: MeshInstance3D = g["node"]
		var vel: Vector3 = g["vel"]
		vel.y -= 13.5 * delta
		var old_pos: Vector3 = gnode.position
		var next_pos: Vector3 = old_pos + vel * delta
		var move_v: Vector3 = next_pos - old_pos
		var move_len: float = move_v.length()
		if move_len > 0.001:
			var q := PhysicsRayQueryParameters3D.create(old_pos, next_pos + move_v.normalized() * 0.14)
			q.collision_mask = 1
			var hit: Dictionary = get_world_3d().direct_space_state.intersect_ray(q)
			if not hit.is_empty():
				var n: Vector3 = hit["normal"]
				next_pos = hit["position"] + n * 0.14
				var damp: float = 0.44 if absf(n.y) > 0.6 else 0.58
				vel = vel.bounce(n) * damp
				if str(g.get("id", "")) == "molly" and n.y > 0.65:
					g["fuse"] = 0.0
				else:
					gnode.rotate_x(1.6)
					gnode.rotate_z(1.1)
		if next_pos.y < 0.16:
			next_pos.y = 0.16
			vel.y = absf(vel.y) * 0.42
			vel.x *= 0.68
			vel.z *= 0.68
		gnode.position = next_pos
		gnode.rotate_x(delta * vel.length() * 0.8)
		g["vel"] = vel
		g["fuse"] = float(g["fuse"]) - delta
		if float(g["fuse"]) <= 0.0:
			detonate_grenade(g)
			gnode.queue_free()
			grenades_active.remove_at(i)

	for i in range(smokes_active.size() - 1, -1, -1):
		smokes_active[i]["timer"] = float(smokes_active[i]["timer"]) - delta
		if float(smokes_active[i]["timer"]) <= 0.0:
			smokes_active[i]["node"].queue_free()
			smokes_active.remove_at(i)

	for i in range(he_explosions.size() - 1, -1, -1):
		var ex: Dictionary = he_explosions[i]
		ex["timer"] = float(ex["timer"]) - delta
		var prog: float = 1.0 - clampf(float(ex["timer"]) / 0.45, 0.0, 1.0)
		var ex_node: Node3D = ex["node"]
		if ex_node != null and is_instance_valid(ex_node):
			var sc: float = 0.5 + prog * 2.8
			ex_node.scale = Vector3(sc, sc, sc)
			var ex_mat: StandardMaterial3D = ex["mat"]
			ex_mat.albedo_color.a = clampf((1.0 - prog) * 0.9, 0.0, 1.0)
		if float(ex["timer"]) <= 0.0:
			if ex_node != null and is_instance_valid(ex_node):
				ex_node.queue_free()
			he_explosions.remove_at(i)

	for i in range(bullet_tracers.size() - 1, -1, -1):
		var tr: Dictionary = bullet_tracers[i]
		tr["timer"] = float(tr["timer"]) - delta
		var tnode: MeshInstance3D = tr["node"]
		if float(tr["timer"]) <= 0.0 or tnode == null or not is_instance_valid(tnode):
			if tnode != null and is_instance_valid(tnode):
				tnode.queue_free()
			bullet_tracers.remove_at(i)

	for i in range(fires_active.size() - 1, -1, -1):
		var fz: Dictionary = fires_active[i]
		fz["timer"] = float(fz["timer"]) - delta
		fz["tick"] = float(fz["tick"]) + delta
		if float(fz["tick"]) >= 0.35:
			fz["tick"] = 0.0
			var fpos: Vector3 = fz["pos"]
			for a in actors:
				if a["alive"] and a["node"].global_position.distance_to(fpos) < 3.4:
					apply_damage(a, 12, fz["owner"])
		if float(fz["timer"]) <= 0.0:
			fz["node"].queue_free()
			fires_active.remove_at(i)

func detonate_grenade(g: Dictionary) -> void:
	var gnode: MeshInstance3D = g["node"]
	var pos: Vector3 = gnode.position
	if g["id"] == "he":
		play_noise_burst(0.45, 0.4, 85.0)
		var ex_root := Node3D.new()
		ex_root.position = pos + Vector3(0, 0.35, 0)
		var ex_mat := StandardMaterial3D.new()
		ex_mat.albedo_color = Color(1.0, 0.55, 0.12, 0.92)
		ex_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		ex_mat.emission_enabled = true
		ex_mat.emission = Color(1.0, 0.45, 0.08)
		ex_mat.emission_energy_multiplier = 4.2
		var ex_core := MeshInstance3D.new()
		var ex_sph := SphereMesh.new()
		ex_sph.radius = 1.4
		ex_sph.height = 2.8
		ex_core.mesh = ex_sph
		ex_core.material_override = ex_mat
		ex_root.add_child(ex_core)
		var ex_puff := MeshInstance3D.new()
		var puff_sph := SphereMesh.new()
		puff_sph.radius = 1.9
		puff_sph.height = 3.2
		ex_puff.mesh = puff_sph
		ex_puff.material_override = make_mat(Color(0.20, 0.19, 0.18, 0.65), 0.65)
		ex_root.add_child(ex_puff)
		world_root.add_child(ex_root)
		he_explosions.append({"node": ex_root, "mat": ex_mat, "timer": 0.45})
		for a in actors:
			if a["alive"]:
				var body_a: CharacterBody3D = a["node"]
				var d: float = body_a.global_position.distance_to(pos)
				if d < 7.0:
					apply_damage(a, int(85.0 * (1.0 - d / 7.0)), g["owner"])
	elif g["id"] == "flash":
		play_tone(1900.0, 0.22, 0.2, 1200.0, true)
		for a in actors:
			if a["alive"]:
				var body_a: CharacterBody3D = a["node"]
				if body_a.global_position.distance_to(pos) < 16.0:
					a["blind_timer"] = 2.8
					if a["is_player"]:
						flash_alpha = 0.92
	elif g["id"] == "smoke":
		play_noise_burst(0.3, 0.15, 320.0)
		var sm := Node3D.new()
		sm.position = pos + Vector3(0, 1.4, 0)
		var core_sph := SphereMesh.new()
		core_sph.radius = 3.3
		core_sph.height = 4.2
		var core_m := MeshInstance3D.new()
		core_m.mesh = core_sph
		core_m.material_override = make_mat(Color(0.76, 0.79, 0.83, 0.97), 0.97)
		sm.add_child(core_m)
		var billow_sph := SphereMesh.new()
		billow_sph.radius = 2.4
		billow_sph.height = 3.2
		var billow_mat := make_mat(Color(0.70, 0.73, 0.78, 0.90), 0.90)
		for boff in [Vector3(1.6, 0.3, 0.6), Vector3(-1.6, 0.4, -0.5), Vector3(0.4, 0.9, 1.6), Vector3(-0.5, 0.8, -1.6), Vector3(0.0, 1.5, 0.0)]:
			var bm := MeshInstance3D.new()
			bm.mesh = billow_sph
			bm.material_override = billow_mat
			bm.position = boff
			sm.add_child(bm)
		world_root.add_child(sm)
		smokes_active.append({"node": sm, "timer": 12.0})
	elif g["id"] == "molly":
		play_noise_burst(0.35, 0.25, 220.0)
		var fm := MeshInstance3D.new()
		var cyl := CylinderMesh.new()
		cyl.top_radius = 3.2
		cyl.bottom_radius = 3.4
		cyl.height = 0.18
		fm.mesh = cyl
		var fmat := make_mat(Color(0.98, 0.42, 0.08, 0.78), 0.78)
		fmat.emission_enabled = true
		fmat.emission = Color(1.0, 0.35, 0.05)
		fmat.emission_energy_multiplier = 2.0
		fm.material_override = fmat
		fm.position = Vector3(pos.x, 0.09, pos.z)
		world_root.add_child(fm)
		fires_active.append({"node": fm, "pos": fm.position, "timer": 7.0, "tick": 0.0, "owner": g["owner"]})

func open_buy_menu() -> void:
	if phase == "MENU" or (menu_panel != null and menu_panel.visible):
		return
	var p: Dictionary = get_player()
	if p.is_empty():
		return
	if not can_player_buy(p):
		lbl_banner.text = "Магазин работает только на спавне в первые 40с!"
		return
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	buy_money_lbl.text = "МАГАЗИН (%dс) · $%d · Броня: %d" % [int(ceil(buy_timer)), int(p["money"]), int(p.get("armor", 0))]
	for c in buy_wheel_ctrl.get_children():
		c.queue_free()

	var center_x: float = 335.0
	var center_y: float = 180.0
	var hub := Button.new()
	hub.text = "$%d\nБроня: %d" % [int(p["money"]), int(p.get("armor", 0))]
	hub.size = Vector2(132, 74)
	hub.position = Vector2(center_x - 66.0, center_y - 37.0)
	style_hud_btn(hub, Color(0.10, 0.13, 0.18, 0.96), Color(1.0, 0.68, 0.18, 0.95), 16)
	hub.pressed.connect(close_buy_menu)
	buy_wheel_ctrl.add_child(hub)

	var cat_items: Dictionary = {
		"pistols": ["glock", "usps", "p2000", "p250", "dualies", "fiveseven", "tec9", "cz75", "deagle"],
		"smg": ["mac10", "mp9", "mp7", "mp5sd", "p90", "negev", "nova", "sawedoff", "mag7", "xm1014"],
		"rifles": ["galil", "famas", "ak47", "m4a1s", "m4a4", "sg553", "aug"],
		"snipers": ["ssg08", "awp", "scar20", "g3sg1"],
		"nades": ["he", "flash", "smoke", "molly"],
		"gear": ["kevlar", "helmet", "ammo"]
	}
	var raw_items: Array = cat_items.get(buy_cat, cat_items["rifles"])
	var items: Array = []
	if buy_cat in ["nades", "gear"]:
		items = raw_items
	else:
		var p_team: String = str(p["team"])
		for wid_raw in raw_items:
			var w_team: String = str(WEAPONS[str(wid_raw)].get("team", "BOTH"))
			if w_team == "BOTH" or w_team == p_team:
				items.append(wid_raw)
	var n: int = maxi(1, items.size())
	var rx: float = 235.0
	var ry: float = 128.0

	for idx in items.size():
		var ang: float = -PI * 0.5 + (TAU * float(idx) / float(n))
		var bx: float = center_x + cos(ang) * rx - 76.0
		var by: float = center_y + sin(ang) * ry - 30.0
		var key: String = str(items[idx])
		var b := Button.new()
		b.size = Vector2(152, 60)
		b.position = Vector2(bx, by)

		if buy_cat == "nades":
			var gd: Dictionary = GRENADES[key]
			var owned: int = int(p["grenades"].get(key, 0))
			var can_afford: bool = int(p["money"]) >= int(gd["price"])
			b.text = "%s (%d)\n$%d · %s" % [gd["short"], owned, int(gd["price"]), "Взять/Куп." if owned > 0 else "Купить"]
			style_hud_btn(b, Color(0.16, 0.24, 0.34, 0.95) if owned > 0 else Color(0.11, 0.14, 0.20, 0.92), gd["color"], 15)
			b.disabled = (not can_afford and owned <= 0)
			var g_copy: String = key
			b.pressed.connect(func():
				var cur_cnt: int = int(p["grenades"].get(g_copy, 0))
				var max_cnt: int = 2 if g_copy == "flash" else 1
				if cur_cnt < max_cnt and int(p["money"]) >= int(GRENADES[g_copy]["price"]):
					p["money"] = int(p["money"]) - int(GRENADES[g_copy]["price"])
					p["grenades"][g_copy] = cur_cnt + 1
					play_tone(640.0, 0.06, 0.15, 0.0, true)
				equip_grenade(p, g_copy)
				open_buy_menu()
			)
		elif buy_cat == "gear":
			if key == "kevlar":
				b.text = "Бронежилет\n$650"
				b.disabled = (int(p["money"]) < 650 or int(p.get("armor", 0)) >= 100)
				b.pressed.connect(func():
					p["money"] = int(p["money"]) - 650
					p["armor"] = 100
					play_tone(640.0, 0.06, 0.15, 0.0, true)
					open_buy_menu()
				)
			elif key == "helmet":
				b.text = "Броня + Шлем\n$1000"
				b.disabled = (int(p["money"]) < 1000 or int(p.get("armor", 0)) >= 100)
				b.pressed.connect(func():
					p["money"] = int(p["money"]) - 1000
					p["armor"] = 100
					play_tone(640.0, 0.06, 0.15, 0.0, true)
					open_buy_menu()
				)
			else:
				b.text = "Пополнить\nпатроны ($200)"
				b.disabled = (int(p["money"]) < 200)
				b.pressed.connect(func():
					p["money"] = int(p["money"]) - 200
					for s in ["pistol", "primary"]:
						if p["weapons"][s] != null:
							var wd: Dictionary = WEAPONS[p["weapons"][s]["id"]]
							p["weapons"][s]["mag"] = wd["mag"]
							p["weapons"][s]["res"] = wd["res"]
					play_tone(640.0, 0.06, 0.15, 0.0, true)
					open_buy_menu()
				)
			style_hud_btn(b, Color(0.12, 0.18, 0.26, 0.94), Color(0.45, 0.78, 1.0, 0.9), 15)
		else:
			var w: Dictionary = WEAPONS[key]
			var cur_slot: String = str(w["slot"])
			var is_eq: bool = (p["weapons"][cur_slot] != null and str(p["weapons"][cur_slot]["id"]) == key)
			b.text = "%s\n$%d" % [w["name"], int(w["price"])]
			b.disabled = (int(p["money"]) < int(w["price"]) and not is_eq)
			style_hud_btn(b, Color(0.22, 0.30, 0.42, 0.96) if is_eq else Color(0.11, 0.14, 0.20, 0.92), Color(1.0, 0.72, 0.2, 1.0) if is_eq else Color(0.42, 0.50, 0.62, 0.7), 15)
			var id_copy: String = key
			b.pressed.connect(func():
				var slot: String = str(WEAPONS[id_copy]["slot"])
				if p["weapons"][slot] == null or str(p["weapons"][slot]["id"]) != id_copy:
					p["money"] = int(p["money"]) - int(WEAPONS[id_copy]["price"])
					if p["weapons"][slot] != null and current_map != "aim_map":
						var old_w: Dictionary = p["weapons"][slot]
						var fwd_b: Vector3 = -player_cam.global_transform.basis.z if player_cam != null else Vector3(0, 0, -1)
						spawn_dropped_weapon(str(old_w["id"]), slot, int(old_w["mag"]), int(old_w["res"]), p["node"].global_position + Vector3(0, 1.1, 0) + fwd_b * 0.5, fwd_b * 4.5 + Vector3(0, 1.5, 0), str(equipped_skins.get(old_w["id"], "default")))
					p["weapons"][slot] = {"id": id_copy, "mag": WEAPONS[id_copy]["mag"], "res": WEAPONS[id_copy]["res"]}
				p["slot"] = slot
				update_gun_visual(p)
				play_tone(640.0, 0.06, 0.15, 0.0, true)
				open_buy_menu()
			)
		buy_wheel_ctrl.add_child(b)

	buy_panel.visible = true

func close_buy_menu() -> void:
	buy_panel.visible = false
	if not OS.has_feature("mobile") and phase != "MENU":
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _make_avatar_card(is_t_team: bool, is_me: bool, sz: Vector2) -> PanelContainer:
	var pc := PanelContainer.new()
	pc.custom_minimum_size = sz
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(0.18, 0.13, 0.09, 0.90) if is_t_team else Color(0.09, 0.14, 0.22, 0.90)
	sb.border_color = Color(1.0, 0.88, 0.25, 1.0) if is_me else (Color(0.96, 0.58, 0.14, 0.85) if is_t_team else Color(0.24, 0.62, 0.98, 0.85))
	sb.set_border_width_all(2 if is_me else 1)
	sb.set_corner_radius_all(4)
	pc.add_theme_stylebox_override("panel", sb)
	var l := Label.new()
	l.name = "Icon"
	l.text = "★" if is_me else ("T" if is_t_team else "CT")
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	l.add_theme_font_size_override("font_size", 12 if sz.x >= 24.0 else 9)
	pc.add_child(l)
	return pc

func _wpn_glyph(wid: String, slot: String) -> String:
	if slot == "knife": return "🔪"
	if slot == "grenade": return "💣"
	if slot == "pistol": return "▄︻"
	if wid in ["awp", "ssg08", "scar20", "g3sg1"]: return "▄︻═══━"
	if wid == "negev": return "▄︻██═━"
	return "▄︻┻═━"

func update_hud() -> void:
	if lbl_fps != null:
		lbl_fps.visible = show_fps
		if show_fps:
			lbl_fps.text = "FPS: %d" % Engine.get_frames_per_second()
	if radar_ctrl != null and radar_ctrl.visible:
		radar_ctrl.queue_redraw()
	if lbl_score_t != null: lbl_score_t.text = str(score_t)
	if lbl_score_ct != null: lbl_score_ct.text = str(score_ct)
	if bomb_state == "PLANTED":
		lbl_timer.text = "C4 %d" % int(ceil(bomb_timer))
		lbl_timer.modulate = Color(1, 0.25, 0.25)
	else:
		lbl_timer.modulate = Color(1, 1, 1)
		var sec: int = int(ceil(freeze_timer if phase == "BUY" else round_timer))
		lbl_timer.text = "%d:%02d" % [sec / 60, sec % 60]

	if t_avatar_row != null and ct_avatar_row != null:
		var t_list: Array = []
		var ct_list: Array = []
		for a in actors:
			if a["team"] == "T": t_list.append(a)
			else: ct_list.append(a)
		if t_avatar_cards.size() != t_list.size():
			for c in t_avatar_row.get_children(): c.queue_free()
			t_avatar_cards.clear()
			var sz := Vector2(26, 32) if t_list.size() <= 5 else Vector2(18, 26)
			for a in t_list:
				var card := _make_avatar_card(true, bool(a.get("is_player", false)), sz)
				t_avatar_row.add_child(card)
				t_avatar_cards.append(card)
		if ct_avatar_cards.size() != ct_list.size():
			for c in ct_avatar_row.get_children(): c.queue_free()
			ct_avatar_cards.clear()
			var sz := Vector2(26, 32) if ct_list.size() <= 5 else Vector2(18, 26)
			for a in ct_list:
				var card := _make_avatar_card(false, bool(a.get("is_player", false)), sz)
				ct_avatar_row.add_child(card)
				ct_avatar_cards.append(card)
		for i in t_list.size():
			var alive_t: bool = bool(t_list[i]["alive"])
			var card_t: PanelContainer = t_avatar_cards[i]
			card_t.modulate = Color(1.0, 1.0, 1.0, 1.0) if alive_t else Color(0.28, 0.28, 0.32, 0.52)
			var ic_t := card_t.get_node_or_null("Icon") as Label
			if ic_t != null: ic_t.text = ("★" if bool(t_list[i].get("is_player", false)) else "T") if alive_t else "✕"
		for i in ct_list.size():
			var alive_c: bool = bool(ct_list[i]["alive"])
			var card_c: PanelContainer = ct_avatar_cards[i]
			card_c.modulate = Color(1.0, 1.0, 1.0, 1.0) if alive_c else Color(0.28, 0.28, 0.32, 0.52)
			var ic_c := card_c.get_node_or_null("Icon") as Label
			if ic_c != null: ic_c.text = ("★" if bool(ct_list[i].get("is_player", false)) else "CT") if alive_c else "✕"

	var p: Dictionary = get_player()
	if not p.is_empty():
		var can_buy := can_player_buy(p)
		btn_buy.disabled = not can_buy
		if buy_timer > 0.0:
			lbl_buy_timer.text = ("Покупка: %dс" % int(ceil(buy_timer))) if is_player_in_spawn(p) else ("Вернись на спавн (%dс)" % int(ceil(buy_timer)))
		else:
			lbl_buy_timer.text = "Время закупки вышло"

		var ws: Dictionary = get_active_weapon(p)
		var wid_p: String = str(ws["id"])
		var slot_p: String = str(WEAPONS[wid_p]["slot"])
		var is_knife: bool = (slot_p in ["knife", "grenade"])
		var ammo_txt: String = ("ГРАНАТА" if slot_p == "grenade" else "НОЖ") if is_knife else ("%d / %d" % [int(ws["mag"]), int(ws["res"])])
		if float(p["reload_timer"]) > 0.0:
			ammo_txt = "ПЕРЕЗАРЯДКА..."

		var cur_hp: int = int(p["hp"])
		if cur_hp < last_player_hp:
			hp_flash_timer = 0.35
		last_player_hp = cur_hp
		if hp_flash_timer > 0.0:
			hp_flash_timer = maxf(0.0, hp_flash_timer - get_process_delta_time())

		var is_t_side: bool = (str(p["team"]) == "T")
		var team_col: Color = Color(0.98, 0.60, 0.14) if is_t_side else Color(0.26, 0.66, 1.0)
		if bottom_hud_panel != null:
			var sb_b := bottom_hud_panel.get_theme_stylebox("panel") as StyleBoxFlat
			if sb_b != null:
				sb_b.border_color = Color(1.0, 0.22, 0.22, 0.95) if hp_flash_timer > 0.0 else team_col
		if bottom_team_badge != null:
			bottom_team_badge.text = "☠ T" if is_t_side else "🛡 CT"
			bottom_team_badge.modulate = team_col
		if bottom_hp_lbl != null:
			bottom_hp_lbl.text = "♥ %d" % cur_hp
			bottom_hp_lbl.modulate = Color(1.0, 0.25, 0.25) if (cur_hp <= 30 or hp_flash_timer > 0.0) else (Color(1.0, 0.82, 0.25) if cur_hp <= 60 else Color(0.95, 0.97, 1.0))
		if bottom_hp_bar != null:
			bottom_hp_bar.value = float(cur_hp)
			bottom_hp_bar.modulate = Color(1.0, 0.22, 0.22) if (cur_hp <= 30 or hp_flash_timer > 0.0) else (Color(1.0, 0.78, 0.18) if cur_hp <= 60 else team_col)
		if bottom_armor_lbl != null:
			bottom_armor_lbl.text = "⛨ %d" % int(p.get("armor", 0))
		if bottom_money_lbl != null:
			bottom_money_lbl.text = "$%d" % int(p["money"])
		if bottom_kills_lbl != null:
			bottom_kills_lbl.text = "💀 %d" % int(p.get("kills", 0))
		if bottom_wpn_icon != null:
			bottom_wpn_icon.text = _wpn_glyph(wid_p, slot_p)
			bottom_wpn_icon.modulate = team_col
		if bottom_wpn_name != null:
			bottom_wpn_name.text = str(WEAPONS[wid_p]["name"])
		if bottom_ammo_lbl != null:
			bottom_ammo_lbl.text = ammo_txt
			bottom_ammo_lbl.modulate = Color(1.0, 0.30, 0.28) if (not is_knife and int(ws["mag"]) <= 5) else team_col

		if btn_scope != null:
			btn_scope.visible = (str(ws["id"]) in ["awp", "ssg08", "aug", "sg553", "scar20", "g3sg1"])
		if btn_drop != null:
			btn_drop.visible = (p["alive"] and str(p["slot"]) in ["primary", "pistol"] and p["weapons"].get(p["slot"], null) != null)
		for gid in nade_buttons.keys():
			var cnt: int = int(p["grenades"].get(gid, 0))
			var gb: Button = nade_buttons[gid]
			gb.text = "%s (%d)" % [GRENADES[gid]["short"], cnt]
			gb.disabled = (cnt <= 0)

		var slot_num_map := {"primary": "1", "pistol": "2", "knife": "3"}
		for skey in ["primary", "pistol", "knife"]:
			if not slot_buttons.has(skey):
				continue
			var sb: Button = slot_buttons[skey]
			var w_ico := sb.get_node_or_null("WpnIcon") as HudIconDraw
			var w_entry = p["weapons"].get(skey, null)
			var s_num: String = slot_num_map[skey]
			if w_entry == null:
				sb.disabled = true
				sb.text = " " + s_num + "  —"
				if w_ico != null: w_ico.visible = false
				sb.modulate = Color(0.7, 0.7, 0.7, 0.45)
			else:
				sb.disabled = false
				var w_id_s: String = str(w_entry["id"])
				sb.text = " " + s_num if skey == "knife" else " %s\n %d/%d" % [s_num, int(w_entry["mag"]), int(w_entry["res"])]
				var is_act: bool = (p["slot"] == skey)
				if w_ico != null:
					w_ico.visible = true
					if w_ico.weapon_id != w_id_s:
						w_ico.weapon_id = w_id_s
						w_ico.queue_redraw()
				sb.modulate = Color(1.0, 0.92, 0.55, 1.0) if is_act else Color(1.0, 1.0, 1.0, 0.88)

func build_dropped_gun_mesh(wid: String, skin_id: String = "default") -> Node3D:
	var root := Node3D.new()
	var sk: Dictionary = SKINS.get(skin_id, SKINS["default"])
	var main_c: Color = sk["main"]
	var acc_c: Color = sk["accent"]
	var met: float = float(sk["metal"])
	var dark_c := Color(0.14, 0.15, 0.18)
	var is_pistol: bool = (str(WEAPONS[wid]["slot"]) == "pistol")
	var body_len: float = 0.22 if is_pistol else (0.72 if wid in ["awp", "ssg08"] else 0.50)
	var body_h: float = 0.045 if is_pistol else 0.075
	add_gun_part(root, Vector3(0.042, body_h, body_len), Vector3(0, 0, 0), main_c, met)
	add_gun_part(root, Vector3(0.034, 0.085, 0.040), Vector3(0, -0.05, body_len * 0.28), acc_c, 0.2, Vector3(-14, 0, 0))
	if not is_pistol:
		add_gun_part(root, Vector3(0.038, 0.075, 0.18), Vector3(0, -0.015, body_len * 0.45), acc_c, 0.3)
		add_gun_part(root, Vector3(0.032, 0.11, 0.045), Vector3(0, -0.075, -body_len * 0.05), dark_c, 0.4, Vector3(14, 0, 0))
		add_gun_cyl(root, 0.011, 0.28, Vector3(0, 0.012, -body_len * 0.65), Color(0.22, 0.24, 0.28), 0.7)
	return root

func spawn_dropped_weapon(wid: String, slot_type: String, mag: int, res: int, pos: Vector3, vel: Vector3, skin_id: String = "default") -> void:
	if world_root == null or not WEAPONS.has(wid):
		return
	if dropped_weapons.size() >= 24:
		var oldest: Dictionary = dropped_weapons.pop_front()
		if is_instance_valid(oldest["node"]):
			oldest["node"].queue_free()
	var n := build_dropped_gun_mesh(wid, skin_id)
	n.position = pos
	n.rotation_degrees = Vector3(0, randf_range(0, 360), 90)
	world_root.add_child(n)
	dropped_weapons.append({
		"node": n, "id": wid, "slot": slot_type, "mag": mag, "res": res,
		"skin_id": skin_id, "pos": pos, "vel": vel, "pickup_cd": 0.70
	})

func drop_current_weapon(p: Dictionary) -> void:
	if p.is_empty() or not p["alive"]:
		return
	var cur_slot: String = str(p["slot"])
	if not (cur_slot in ["primary", "pistol"]) or p["weapons"].get(cur_slot, null) == null:
		return
	var w: Dictionary = p["weapons"][cur_slot]
	var wid: String = str(w["id"])
	var fwd: Vector3 = -player_cam.global_transform.basis.z if player_cam != null else Vector3(0, 0, -1)
	var spawn_p: Vector3 = p["node"].global_position + Vector3(0, 1.25, 0) + fwd * 0.55
	var throw_v: Vector3 = fwd * 5.8 + Vector3(0, 1.8, 0)
	spawn_dropped_weapon(wid, cur_slot, int(w["mag"]), int(w["res"]), spawn_p, throw_v, str(equipped_skins.get(wid, "default")))
	p["weapons"][cur_slot] = null
	p["reload_timer"] = 0.0
	bolt_timer = 0.0
	scope_level = 0
	rescoping_level = 0
	apply_scope_state()
	if p["weapons"]["primary"] != null:
		p["slot"] = "primary"
	elif p["weapons"]["pistol"] != null:
		p["slot"] = "pistol"
	else:
		p["slot"] = "knife"
	update_gun_visual(p)
	play_tone(240.0, 0.06, 0.14, 150.0, true)

func find_nearest_dropped(p: Dictionary, max_dist: float) -> int:
	if p.is_empty() or not p["alive"]:
		return -1
	var ppos: Vector3 = p["node"].global_position
	var best_i: int = -1
	var best_d: float = max_dist
	for i in range(dropped_weapons.size()):
		var dw: Dictionary = dropped_weapons[i]
		if float(dw["pickup_cd"]) > 0.0:
			continue
		var d: float = ppos.distance_to(dw["pos"])
		if d < best_d:
			best_d = d
			best_i = i
	return best_i

func try_pickup_weapon(p: Dictionary, idx: int, manual_swap: bool) -> void:
	if idx < 0 or idx >= dropped_weapons.size():
		return
	var dw: Dictionary = dropped_weapons[idx]
	var slot_type: String = str(dw["slot"])
	var wid: String = str(dw["id"])
	var existing = p["weapons"].get(slot_type, null)
	if existing != null and not manual_swap:
		return
	if existing != null and manual_swap:
		var fwd: Vector3 = -player_cam.global_transform.basis.z if (p["is_player"] and player_cam != null) else -p["node"].global_transform.basis.z
		var old_skin: String = str(equipped_skins.get(existing["id"], "default")) if p["is_player"] else "default"
		spawn_dropped_weapon(str(existing["id"]), slot_type, int(existing["mag"]), int(existing["res"]), p["node"].global_position + Vector3(0, 1.15, 0) + fwd * 0.45, fwd * 4.5 + Vector3(0, 1.5, 0), old_skin)
	p["weapons"][slot_type] = {"id": wid, "mag": int(dw["mag"]), "res": int(dw["res"])}
	if is_instance_valid(dw["node"]):
		dw["node"].queue_free()
	dropped_weapons.remove_at(idx)
	if p["is_player"]:
		if p["slot"] == "knife" or manual_swap:
			p["slot"] = slot_type
			p["reload_timer"] = 0.0
			scope_level = 0
			apply_scope_state()
		update_gun_visual(p)
		play_tone(640.0, 0.06, 0.16, 880.0, true)

func process_dropped_weapons(delta: float) -> void:
	for i in range(dropped_weapons.size() - 1, -1, -1):
		var dw: Dictionary = dropped_weapons[i]
		if not is_instance_valid(dw["node"]):
			dropped_weapons.remove_at(i)
			continue
		if float(dw["pickup_cd"]) > 0.0:
			dw["pickup_cd"] = maxf(0.0, float(dw["pickup_cd"]) - delta)
		var pos: Vector3 = dw["pos"]
		var vel: Vector3 = dw["vel"]
		if vel.length_squared() > 0.005:
			vel.y -= 20.0 * delta
			var next_pos: Vector3 = pos + vel * delta
			next_pos.x = clampf(next_pos.x, -MAP_W * 0.48, MAP_W * 0.48)
			next_pos.z = clampf(next_pos.z, -MAP_H * 0.48, MAP_H * 0.48)
			var floor_y: float = 0.04
			if get_world_3d() != null and get_world_3d().direct_space_state != null:
				var rq := PhysicsRayQueryParameters3D.create(Vector3(next_pos.x, pos.y + 0.5, next_pos.z), Vector3(next_pos.x, -2.0, next_pos.z), 1)
				var rres := get_world_3d().direct_space_state.intersect_ray(rq)
				if not rres.is_empty():
					floor_y = float(rres["position"].y) + 0.04
			if next_pos.y <= floor_y:
				next_pos.y = floor_y
				vel = Vector3.ZERO
			dw["pos"] = next_pos
			dw["vel"] = vel
			dw["node"].position = next_pos

	var p: Dictionary = get_player()
	if not p.is_empty() and p["alive"] and phase == "LIVE":
		for i in range(dropped_weapons.size() - 1, -1, -1):
			var dw: Dictionary = dropped_weapons[i]
			if float(dw["pickup_cd"]) <= 0.0 and p["weapons"].get(dw["slot"], null) == null:
				if p["node"].global_position.distance_to(dw["pos"]) < 1.55:
					try_pickup_weapon(p, i, false)
					break
		if btn_pickup != null:
			var near_i: int = find_nearest_dropped(p, 2.3)
			if near_i >= 0 and not btn_plant.visible and not btn_defuse.visible:
				var near_w: Dictionary = dropped_weapons[near_i]
				btn_pickup.text = "ПОДОБРАТЬ: " + str(WEAPONS[near_w["id"]]["name"])
				btn_pickup.visible = true
			else:
				btn_pickup.visible = false
	elif btn_pickup != null:
		btn_pickup.visible = false
