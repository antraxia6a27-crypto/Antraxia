-- ========================================================
-- ANTRAXIA FULL ACCESS SCRIPT (v1.1 - BUG FIXED)
-- ========================================================
if MY_SECRET_TICKET ~= "AKSES_VIP_2026" then
    gg.alert("[X] Akses Ditolak! Jalankan melalui Antraxia Loader.")
    os.exit()
end

MEMORY_RANGE = gg.REGION_C_ALLOC
MEMORY_NAME = "Ca"
USER_NAME = "Antraxia [OWNER]"

local backupSkills = {}
local editHistory = {}
local favoriteSkills = {}
local favFile = "/sdcard/Notes/Antraxia_Favorite.txt"

local dummyActive = false
local dummyAddresses = {}
local fastWinActive = false
local fastWinAddresses = {}

local function loadFavorite()
    favoriteSkills = {}
    local file = io.open(favFile, "r")
    if file then
        for line in file:lines() do
            local clean = line:match("^%s*(.-)%s*$")
            if clean ~= "" then
                table.insert(favoriteSkills, clean)
            end
        end
        file:close()
    end
end

local function saveFavorite()
    local file = io.open(favFile, "w")
    if file then
        for _, skill in ipairs(favoriteSkills) do
            file:write(skill .. "\n")
        end
        file:close()
    else
        gg.toast("[!] Pastikan folder /sdcard/Notes/ tersedia.")
    end
end

local function showFeatureFailure(featureName)
    gg.alert("[X] Gagal menjalankan fitur " .. tostring(featureName) .. ".\nPastikan nilai/UID yang dimasukkan benar.")
end

-- ========================================================
-- DATABASE LIST SKILL (GLOBAL)
-- ========================================================
local allNormalSkills = {
    "AbsoluteBlock", "AbyssToss_SkinStarOfTheEncore", "AlwaysGotoBlock", "AlwaysNoon", "AlwaysParry",
    "AssistModeBallPause", "AutoCorrectSpike", "BeastFang", "BeastSpike", "BeastSpikeForAI",
    "BladeWind", "BlinkBallHighSchool", "BlinkBall_BlackThunder", "BlinkBall_Rainbow", "BlitzSpin",
    "BlueDragon", "BlueDragon_SkinDosa", "BlueDragon_SkinRedhood", "BraveHeart", "BraveTiger",
    "BraveTiger_SkinMaid", "BungeoPpang", "CalmBeforeTheStorm", "CancelBlockOnOut", "CannotSlide",
    "CemeteryGates", "Charge", "Charge_Jenny", "Charge_Jenny_SkinShootingStar", "ChemicalHit",
    "ChemicalHit_SkinAhyeonStein", "CoreHit", "CourtCompass", "CowardJacobHorror",
    "CriticalToss_SkinWaterSplash", "CrownPass", "DarkCrow", "DeathFlower_SkinMidnight",
    "DeepSpike", "DeepSpikeInsteadFeint", "Determination", "Determination_Training",
    "DirectSpiker", "DirectToss", "DoubleSpike", "DoubleSpike_SkinBlack", "DreamEater",
    "EasyAttackForBeginnerToss", "EveryActionSpike", "ExcellentConcentration", "FarPassFeint",
    "FastBlockCharge", "FastNoon", "FeintNearTheNet", "FeintWhenNotToss", "FeintWhenOpponentHPLow",
    "FeintWhenWinning", "Flare", "Flare_SkinSummerTraining", "FlowerReceive", "FlyingGuard",
    "FocusOnQuickWhenWinning", "ForceSpikeAimCenter", "FortuneTurn", "Frantic", "GearUp",
    "GearUp_SkinHomunculus", "GetWeaker", "GitaeFirstBlock", "Gitae_AI", "GladiusWall",
    "GladiusWall_SkinBountyHunter", "GuardStrike", "Gust", "HeadToHead", "HealingToss",
    "HealingToss_SkinSummerTraining", "Helios", "Helios_SkinSummerTraining", "HiddenBrilliance",
    "HighThirdReceive", "HighVerticalServeToss", "HighVerticalServeToss_BlackThunder",
    "Highlight", "HundredForgedSteel", "HybridFloaterServe", "HybridFloaterServe_SkinStarOfTheEncore",
    "Icarus", "Icarus_SkinShootingStar", "Icarus_SkinStrawHat", "ImperialOrder", "Intimidation",
    "Intimidation_2", "IronClaw", "IronHalberd", "IsabelHomunculusLastSpike", "KindDictator",
    "LightOfHope", "LightStepMB", "Lock", "LongSpike", "LongSpikeToBlockOut", "LongSpikeToLine",
    "LongWaitSpike", "LucasServeToss", "LunarFlask", "Meow", "MetalBlood", "MiddleVerticalServeToss",
    "MiraculousToss", "Noon", "Noon_Des", "Noon_SunSetDes", "OasisServeToss", "OffensiveDirectToss",
    "OnepointPlayer", "OutOfBoundsSpike", "OutOfShape", "Overdrive", "Overdrive_SkinGodFather",
    "Parry_SkinHomunculus", "Parry_SkinWedding", "RaulFirstImpact", "RedHoodRyuhyunFirstImpact",
    "RyuhyunRedhoodFurstImpact", "SkyServeLisia_SkinRudolph", "ThunderSpike_HighSchool",
    "ThunderSpike_Original", "ThunderSpike_SkinBlack", "VerticalSpike", "VerticalSpikeJenny",
    "WhiteSpike", "Yeonkoung FirstImpact", "Default"
}

local allNormalHex = {
    "41 62 73 6F 6C 75 74 65 42 6C 6F 63 6B 00", "41 62 79 73 73 54 6F 73 73 5F 53 6B 69 6E 53 74 61 72 4F 66 54 68 65 45 6E 63 6F 72 65 00",
    "41 6C 77 61 79 73 47 6F 74 6F 42 6C 6F 63 6B 00", "41 6C 77 61 79 73 4E 6F 6F 6E 00", "50 61 72 72 79 5F 41 6C 77 61 79 73 50 61 72 72 79 00",
    "41 73 73 69 73 74 4D 6F 64 65 42 61 6C 6C 50 61 75 73 65 00", "41 75 74 6F 43 6F 72 72 65 63 74 53 70 69 6B 65 00",
    "42 65 61 73 74 46 61 6E 67 00", "42 65 61 73 74 53 70 69 6B 65 00", "42 65 61 73 74 53 70 69 6B 65 46 6F 72 41 49 00",
    "42 6C 61 64 65 57 69 6E 64 00", "42 6C 69 6E 6B 42 61 6C 6C 5F 54 68 75 6E 64 65 72 5F 48 69 67 68 73 63 68 6F 6F 6C 00",
    "42 6C 69 6E 6B 42 61 6C 6C 5F 42 6C 61 63 6B 54 68 75 6E 64 65 72 00", "42 6C 69 6E 6B 42 61 6C 6C 5F 52 61 69 6E 62 6F 77 00",
    "42 6C 69 74 7A 53 70 69 6E 00", "42 6C 75 65 44 72 61 67 6F 6E 00", "42 6C 75 65 44 72 61 67 6F 6E 5F 53 6B 69 6E 44 6F 73 61 00",
    "42 6C 75 65 44 72 61 67 6F 6E 5F 53 6B 69 6E 52 65 64 48 6F 6F 64 00", "42 72 61 76 65 48 65 61 72 74 00", "42 72 61 76 65 54 69 67 65 72 00",
    "42 72 61 76 65 54 69 67 65 72 5F 53 6B 69 6E 4D 61 69 64 00", "42 75 6E 67 65 6F 50 70 61 6E 67 00", "43 61 6C 6D 42 65 66 6F 72 65 54 68 65 53 74 6F 72 6D 00",
    "43 61 6E 63 65 6C 42 6C 6F 63 6B 4F 6E 4F 75 74 00", "43 61 6E 6E 6F 74 53 6C 69 64 65 00", "43 65 6D 65 74 65 72 79 47 61 74 65 73 00",
    "43 68 61 72 67 65 00", "43 68 61 72 67 65 5F 4A 65 6E 6E 79 00", "43 68 61 72 67 65 5F 4A 65 6E 6E 79 5F 53 6B 69 6E 53 68 6F 6F 74 69 6E 67 53 74 61 72 00",
    "43 68 65 6D 69 63 61 6C 48 69 74 00", "43 68 65 6D 69 63 61 6C 48 69 74 5F 53 6B 69 6E 41 68 79 65 6F 6E 53 74 65 69 6E 00",
    "43 6F 72 65 48 69 74 00", "43 6F 75 72 74 43 6F 6D 70 61 73 73 00", "43 6F 77 61 72 64 4A 61 63 6F 62 48 6F 72 72 6F 72 00",
    "43 72 69 74 69 63 61 6C 54 6F 73 73 5F 53 6B 69 6E 57 61 74 65 72 53 70 6C 61 73 68 00", "43 72 6F 77 6E 50 61 73 73 00",
    "44 61 72 6B 43 72 6F 77 00", "44 65 61 74 68 46 6C 6F 77 65 72 5F 53 6B 69 6E 4D 69 64 6E 69 67 68 74 00",
    "44 65 65 70 53 70 69 6B 65 00", "44 65 65 70 53 70 69 6B 65 49 6E 73 74 65 61 64 46 65 69 6E 74 00",
    "44 65 74 65 72 6D 69 6E 61 74 69 6F 6E 00", "44 65 74 65 72 6D 69 6E 61 74 69 6F 6E 5F 54 72 61 69 6E 69 6E 67 00",
    "44 69 72 65 63 74 53 70 69 6B 65 72 00", "44 69 72 65 63 74 54 6F 73 73 00", "44 6F 75 62 6C 65 53 70 69 6B 65 00",
    "44 6F 75 62 6C 65 53 70 69 6B 65 5F 53 6B 69 6E 42 6C 61 63 6B 00", "44 72 65 61 6D 45 61 74 65 72 00",
    "45 61 73 79 41 74 74 61 63 6B 46 6F 72 42 65 67 69 6E 6E 65 72 54 6F 73 73 00", "45 76 65 72 79 41 63 74 69 6F 6E 53 70 69 6B 65 00",
    "45 78 63 65 6C 6C 65 6E 74 43 6F 6E 63 65 6E 74 72 61 74 69 6F 6E 00", "46 61 72 50 61 73 73 46 65 69 6E 74 00",
    "46 61 73 74 42 6C 6F 63 6B 43 68 61 72 67 65 00", "46 61 73 74 4E 6F 6F 6E 00", "46 65 69 6E 74 4E 65 61 72 54 68 65 4E 65 74 00",
    "46 65 69 6E 74 57 68 65 6E 4E 6F 74 54 6F 73 73 00", "46 65 69 6E 74 57 68 65 6E 4F 70 70 6F 6E 65 6E 74 48 50 4C 6F 77 00",
    "46 65 69 6E 74 57 68 65 6E 57 69 6E 6E 69 6E 67 00", "46 6C 61 72 65 00", "46 6C 61 72 65 5F 53 6B 69 6E 53 75 6D 6D 65 72 54 72 61 69 6E 69 6E 67 00",
    "46 6C 6F 77 65 72 52 65 63 65 69 76 65 00", "46 6C 79 69 6E 67 47 75 61 72 64 00", "46 6F 63 75 73 4F 6E 51 75 69 63 6B 57 68 65 6E 57 69 6E 6E 69 6E 67 00",
    "46 6F 72 63 65 53 70 69 6B 65 41 69 6D 43 65 6E 74 65 72 00", "46 6F 72 74 75 6E 65 73 54 75 72 6E 00", "46 72 61 6E 74 69 63 00",
    "47 65 61 72 55 70 00", "47 65 61 72 55 70 5F 53 6B 69 6E 48 6F 6D 75 6E 63 75 6C 75 73 00", "47 65 74 57 65 61 6B 65 72 00",
    "47 69 74 61 65 46 69 72 73 74 42 6C 6F 63 6B 00", "47 69 74 61 65 5F 41 49 00", "47 6C 61 64 69 75 73 57 61 6C 6C 00",
    "47 6C 61 64 69 75 73 57 61 6C 6C 5F 53 6B 69 6E 42 6F 75 6E 74 79 48 75 6E 74 65 72 00", "47 75 61 72 64 53 74 72 69 6B 65 00", "47 75 73 74 00",
    "48 65 61 64 54 6F 48 65 61 64 00", "48 65 61 6C 69 6E 67 54 6F 73 73 00", "48 65 61 6C 69 6E 67 54 6F 73 73 5F 53 6B 69 6E 53 75 6D 6D 65 72 54 72 61 69 6E 69 6E 67 00",
    "48 65 6C 69 6F 73 00", "48 65 6C 69 6F 73 5F 53 6B 69 6E 53 75 6D 6D 65 72 54 72 61 69 6E 69 6E 67 00", "48 69 64 64 65 6E 42 72 69 6C 6C 69 61 6E 63 65 00",
    "48 69 67 68 54 68 69 72 64 52 65 63 65 69 76 65 00", "48 69 67 68 56 65 72 74 69 63 61 6C 53 65 72 76 65 54 6F 73 73 00",
    "48 69 67 68 56 65 72 74 69 63 61 6C 53 65 72 76 65 54 6F 73 73 5F 42 6C 61 63 6B 54 68 75 6E 64 65 72 00",
    "48 69 67 68 6C 69 67 68 74 00", "48 75 6E 64 72 65 64 46 6F 72 67 65 64 53 74 65 65 6C 00",
    "48 79 62 72 69 64 46 6C 6F 61 74 65 72 53 65 72 76 65 00", "48 79 62 72 69 64 46 6C 6F 61 74 65 72 53 65 72 76 65 5F 53 6B 69 6E 53 74 61 72 4F 66 54 68 65 45 6E 63 6F 72 65 00",
    "49 63 61 72 75 73 00", "49 63 61 72 75 73 5F 53 6B 69 6E 53 68 6F 6F 74 69 6E 67 53 74 61 72 00", "49 63 61 72 75 73 5F 53 6B 69 6E 53 74 72 61 77 48 61 74 00",
    "49 6D 70 65 72 69 61 6C 4F 72 64 65 72 00", "49 6E 74 69 6D 69 64 61 74 69 6F 6E 00", "49 6E 74 69 6D 69 64 61 74 69 6F 6E 5F 32 00",
    "49 72 6F 6E 43 6C 61 77 00", "49 72 6F 6E 48 61 6C 62 65 72 64 00", "49 73 61 62 65 6C 48 6F 6D 75 6E 63 75 6C 75 73 4C 61 73 74 53 70 69 6B 65 00",
    "4B 69 6E 64 44 69 63 74 61 74 6F 72 00", "4C 69 67 68 74 4F 66 48 6F 70 65 00", "4C 69 67 68 74 53 74 65 70 4D 42 00",
    "4C 6F 63 6B 00", "4C 6F 6E 67 53 70 69 6B 65 00", "4C 6F 6E 67 53 70 69 6B 65 54 6F 42 6C 6F 63 6B 4F 75 74 00",
    "4C 6F 6E 67 53 70 69 6B 65 54 6F 4C 69 6E 65 00", "4C 6F 6E 67 57 61 69 74 53 70 69 6B 65 00", "4C 75 63 61 73 53 65 72 76 65 54 6F 73 73 00",
    "4C 75 6E 61 72 46 6C 61 73 6B 00", "4D 65 6F 77 00", "4D 65 74 61 6C 42 6C 6F 6F 64 00",
    "4D 69 64 64 6C 65 56 65 72 74 69 63 61 6C 53 65 72 76 65 54 6F 73 73 00", "4D 69 72 61 63 75 6C 6F 75 73 54 6F 73 73 00",
    "4E 6F 6F 6E 00", "4E 6F 6F 6E 5F 44 65 73 00", "4E 6F 6F 6E 5F 53 75 6E 53 65 74 44 65 73 00",
    "4F 61 73 69 73 53 65 72 76 65 54 6F 73 73 00", "4F 66 66 65 6E 73 69 76 65 44 69 72 65 63 74 54 6F 73 73 00",
    "4F 6E 65 70 6F 69 6E 74 50 6C 61 79 65 72 00", "4F 75 74 4F 66 42 6F 75 6E 64 73 53 70 69 6B 65 00", "4F 75 74 4F 66 53 68 61 70 65 00",
    "4F 76 65 72 64 72 69 76 65 00", "4F 76 65 72 64 72 69 76 65 5F 53 6B 69 6E 47 6F 64 46 61 74 68 65 72 00",
    "50 61 72 72 79 5F 53 6B 69 6E 48 6F 6D 75 6E 63 75 6C 75 73 00", "50 61 72 72 79 5F 53 6B 69 6E 57 65 64 64 69 6E 67 00",
    "52 61 75 6C 46 69 72 73 74 49 6D 70 61 63 74 00", "52 65 64 48 6F 6F 64 52 79 75 68 79 75 6E 46 69 72 73 74 49 6D 70 61 63 74 00",
    "52 79 75 68 79 75 6E 52 65 64 68 6F 6F 64 46 75 72 73 74 49 6D 70 61 63 74 00", "53 6B 79 53 65 72 76 65 4C 69 73 69 61 5F 53 6B 69 6E 52 75 64 6F 6C 70 68 00",
    "54 68 75 6E 64 65 72 53 70 69 6B 65 5F 48 69 67 68 53 63 68 6F 6F 6C 00", "54 68 75 6E 64 65 72 53 70 69 6B 65 00",
    "54 68 75 6E 64 65 72 53 70 69 6B 65 5F 53 6B 69 6E 42 6C 61 63 6B 00", "56 65 72 74 69 63 61 6C 53 70 69 6B 65 00",
    "56 65 72 74 69 63 61 6C 53 70 69 6B 65 4A 65 6E 6E 79 00", "57 68 69 74 65 53 70 69 6B 65 00", "59 65 6F 6E 6B 6F 75 6E 67 46 69 72 73 74 49 6D 70 61 63 74 00", "44 65 66 61 75 6C 74 00"
}

local characterList = {
    [1] = "Siwoo", [2] = "Jaeho", [3] = "Ohjun", [98] = "Nishikawa", [296] = "Siwo storm", 
    [295] = "Hari", [325] = "Siwo Highlight", [352] = "Raul Luca (Drak mode)", [164] = "Nishikawa?", 
    [99] = "Nishikawa old", [225] = "Ryuhyeon", [284] = "Lucas", [324] = "Raul Luca", 
    [351] = "Sara WS", [50] = "Oasis", [162] = "Oasis Old", [212] = "Hongshi", [228] = "Dave", 
    [159] = "Isabel", [30] = "Jaehyeon", [251] = "Jenny", [10] = "Young Sup", [336] = "Young sub", 
    [39] = "Yunseok", [65] = "Minjun", [158] = "Leon", [199] = "DUMMY", [79] = "Kwangin", 
    [198] = "Alexandro", [203] = "Hoyeon", [205] = "Saengwon", [207] = "Seonpung", [210] = "Haesu", 
    [242] = "Grace", [243] = "Evan", [289] = "Lucian", [301] = "Salvatore", [305] = "Lasagna", 
    [338] = "Panna Cotta", [341] = "Mont Blanc", [344] = "Prosciutto", [353] = "VOLKOV", 
    [355] = "SERGEI", [356] = "AIRA", [240] = "Calleb", [380] = "Vice Principal", [365] = "Wyat", 
    [362] = "Hyeonuk", [369] = "Logan", [377] = "Younghoon", [24] = "Benchpress", [27] = "Jihwang", 
    [49] = "Brokoli", [59] = "Cheolwon", [68] = "Jinwoo", [71] = "Boreum", [82] = "Seonggwang", 
    [104] = "Luminor", [235] = "Oliver", [257] = "Dima Orlo", [181] = "Benedetto", [187] = "Lazio", 
    [16] = "Kakek Misterius", [42] = "Arugur", [75] = "Hyeonuk", [85] = "Kakak Kecil", [91] = "Jae Seok", 
    [220] = "Hurim", [224] = "Jihwan", [263] = "Lars Grell", [278] = "Prosecco", [299] = "Massimo", 
    [327] = "Vescari", [45] = "Alex", [53] = "Choi Raksasa", [62] = "Mirae", [88] = "Han Beol", 
    [94] = "Amane", [101] = "Jun Ho", [109] = "Sota", [167] = "Seokgi", [174] = "Francesco", 
    [177] = "Giovanni", [190] = "Maximus", [193] = "Anselmo", [259] = "Kira", [291] = "Rian", 
    [306] = "Peppino", [33] = "3C", [56] = "Junseo", [107] = "Sae Sak", [184] = "Federico", 
    [217] = "Daram", [272] = "Pizzelle", [116] = "B0 Player", [35] = "Seokgyu", [281] = "Bazia", 
    [331] = "Aria", [13] = "Yeong Jae", [315] = "Duil", [5] = "Inryeok", [21] = "Barae", 
    [170] = "Giallo", [387] = "Han Gitae", [386] = "Kang Sejin", [388] = "Seo Yuna", [160] = "SangHyeon", 
    [44] = "Atis", [96] = "Yamadera", [19] = "Heesung", [163] = "Roberto", [229] = "Mike", 
    [218] = "Hanra", [282] = "Hari MB", [308] = "Seol Hwa", [350] = "Yuri", [322] = "Claire", 
    [334] = "Isebel MB", [283] = "Crow", [232] = "Clyde", [374] = "Saya", [202] = "Taeho", 
    [206] = "Jihwi", [213] = "Daewoong", [262] = "Oren Bel", [266] = "Theo", [288] = "Bruno", 
    [293] = "Enrico", [297] = "Eustachio", [310] = "Eustachio B", [326] = "Valerio", [340] = "Granita", 
    [343] = "Calzone", [346] = "Cacciatore", [23] = "Squat", [67] = "Yongbi", [171] = "Verde", 
    [178] = "Alessia", [269] = "Alessia B", [261] = "Elva", [270] = "Cappuccino", [274] = "Cappuccino B", 
    [271] = "Barolo", [277] = "Barolo B", [358] = "Mia", [366] = "Shane", [368] = "Walker", 
    [216] = "Dalji", [249] = "Kazuki", [26] = "Pureum", [38] = "Ilbong", [48] = "Kevin", 
    [74] = "Jiho", [103] = "Park Cheetah", [108] = "Taichi", [173] = "Marco", [233] = "Liam", 
    [253] = "Milo Zern", [258] = "Jure", [186] = "Piano", [29] = "Yeongseok", [52] = "Big Raksasa", 
    [55] = "Donggeon", [58] = "Min Gyu", [64] = "Hyukjin", [81] = "Seongjwa", [90] = "Seung Seon", 
    [93] = "Mizuho", [113] = "Jangmi", [169] = "Oslo", [183] = "Giacomo", [189] = "Lucius", 
    [192] = "Leopoldo", [239] = "Gavin", [41] = "Sivir", [61] = "Uiseong", [78] = "Heontae", 
    [166] = "Dupal", [176] = "Ricardo", [280] = "Cinnamiel", [32] = "2KNO3", [196] = "Alessia C", 
    [223] = "Donggwwan", [12] = "Eunsup", [15] = "KwonMin", [106] = "Nae Gi", [6] = "Hyunsoo", 
    [8] = "Hanadu", [316] = "Kim Jisam", [303] = "Kim Jisam B", [20] = "Isijak", [76] = "Dabin", 
    [200] = "Seolhwa", [381] = "Haeun", [349] = "Iris", [31] = "Ahyeon", [221] = "Muyeong", 
    [95] = "Sohee", [161] = "NN", [313] = "NN(Surfer)", [40] = "Lisia", [230] = "Sara SE", 
    [252] = "Ellio", [286] = "Zero", [323] = "Sif", [333] = "Oasis", [157] = "Viola", 
    [231] = "Tania", [215] = "Sodam", [375] = "Jihoon", [364] = "Dahee", [367] = "Rex", 
    [370] = "Daisy", [7] = "Jaehyun", [69] = "Hahyeon", [244] = "Hahyeon B", [97] = "Shimura", 
    [201] = "Kyle", [204] = "Mio", [208] = "Suri", [209] = "Suhan", [214] = "Kim Beom", 
    [219] = "Bidan", [241] = "Isla", [267] = "Sven", [273] = "Tartufo", [290] = "Miren", 
    [298] = "Tiziano", [300] = "Fedele", [304] = "Montepulciano", [330] = "Chris", [348] = "Chris B", 
    [339] = "Semufreddo", [342] = "Cornetto", [345] = "Milanese", [22] = "Proteo", [54] = "Choji", 
    [66] = "Hyoung Sup", [89] = "Seon Woo", [102] = "Shin Sok", [180] = "Leonardo", [191] = "Ignacio", 
    [197] = "Andrea", [256] = "Leo Haas", [260] = "Mika Dorn", [285] = "NIKOLAI", [185] = "Ranti", 
    [57] = "Dong Yeon", [80] = "Seonghun", [83] = "Jini", [86] = "Gwangun", [112] = "Nari", 
    [211] = "Nari B", [168] = "Falco", [182] = "Lorenzo", [188] = "Marcus", [234] = "Lucas", 
    [250] = "Canon", [255] = "Oskar", [292] = "Enzo", [329] = "Onyx", [354] = "IVAN", 
    [37] = "Cheolsu", [43] = "Robert", [47] = "Paul", [73] = "CaCO3", [100] = "Dae Hun", 
    [110] = "Jovan", [172] = "Mateo", [175] = "Giuseppe", [179] = "Valentino", [265] = "Kian", 
    [276] = "Chianti", [307] = "Pesto", [309] = "Fedele B", [60] = "Howon", [63] = "Hang Un", 
    [92] = "Sachika", [14] = "KimMin", [28] = "Jaewook", [34] = "Jongha", [77] = "Junhyung", 
    [165] = "Woo Seok", [25] = "Sin Bada", [105] = "Pramadara", [195] = "Valentina", [279] = "Saffira", 
    [11] = "Sehwan", [9] = "Jeongbin", [4] = "Victor", [287] = "Dahee", [314] = "Sunhang", [419] = "Yeonkoung Kim",
    [418] = "Chaerim Back", [417] = "Hyorim Ha", [416] = "Yedam Lee", [415] = "Yeonjoo Hwang", [414] = "Inkushi"
}

local skillDatabase = {
    ["Isabel"] = {
        ["Parry"] = {
            searchHex = "h67 6D 6C 5F 53 63 72 69 70 74 5F 53 6B 69 6C 6C 46 65 61 74 75 72 65 5F 50 61 72 72 79 00 00 00 1E 00 00 00",
            refineHex = "h50 61",
            offsetStart = 0
        },
        ["Serve_A"] = {
            searchHex = "h67 6D 6C 5F 53 63 72 69 70 74 5F 53 6B 69 6C 6C 46 65 61 74 75 72 65 5F 53 65 72 76 65 52 65 61 64 79 4D 6F 74 69 6F 6E 5F 41 00 00 1F 00 00 00",
            refineHex = "h53 65",
            offsetStart = 0
        },
        ["Blessing"] = {
            searchHex = "h67 6D 6C 5F 53 63 72 69 70 74 5F 53 6B 69 6C 6C 46 65 61 74 75 72 65 5F 42 6C 65 73 73 69 6E 67 00 00 00 00 23",
            refineHex = "h42 6C",
            offsetStart = 0
        }
    },
    ["Nishikawa Original"] = {
        ["ThunderSpike_Original"] = {
            searchHex = "h54 68 75 6E 64 65 72 53 70 69 6B 65 00 00 00 00 1F",
            refineHex = "h54 68 75",
            offsetStart = 0
        },
        ["Blink Ball Original"] = {
            searchHex = "h42 6C 69 6E 6B 42 61 6C 6C 5F 54 68 75 6E 64 65 72 00 00 00 16",
            refineHex = "h42 6C 69",
            offsetStart = 0
        },
        ["High Third Receive"] = {
            searchHex = "h67 6D 6C 5F 53 63 72 69 70 74 5F 53 6B 69 6C 6C 46 65 61 74 75 72 65 5F 48 69 67 68 54 68 69 72 64 52 65 63 65 69 76 65 00 00 00 00 2F 00 00 00",
            refineHex = "h48 69 67 68",
            offsetStart = 0
        },
        ["Double Spike"] = {
            searchHex = "h67 6D 6C 5F 53 63 72 69 70 74 5F 53 6B 69 6C 6C 46 65 61 74 75 72 65 5F 44 6F 75 62 6C 65 53 70 69 6B 65 00 17 00 00 00",
            refineHex = "h44 6F 75",
            offsetStart = 0
        },
        ["Charge"] = {
            searchHex = "h67 6D 6C 5F 53 63 72 69 70 74 5F 53 6B 69 6C 6C 46 65 61 74 75 72 65 5F 43 68 61 72 67 65 00 00 28",
            refineHex = "h43 68",
            offsetStart = 0
        },
        ["Top Spin Feint"] = {
            searchHex = "h67 6D 6C 5F 53 63 72 69 70 74 5F 53 6B 69 6C 6C 46 65 61 74 75 72 65 5F 54 6F 70 53 70 69 6E 46 65 69 6E 74 00 00 00 00 22",
            refineHex = "h54 6F 70",
            offsetStart = 0
        },
        ["Thunder Spark"] = {
            searchHex = "h67 6D 6C 5F 53 63 72 69 70 74 5F 53 6B 69 6C 6C 46 65 61 74 75 72 65 5F 54 68 75 6E 64 65 72 53 70 61 72 6B 00 00 00 00 24",
            refineHex = "h54 68",
            offsetStart = 0
        }
    },
    ["Nishikawa Black Thunder"] = {
        ["ThunderSpike_Skin Black"] = {
            searchHex = "h54 68 75 6E 64 65 72 53 70 69 6B 65 5F 53 6B 69 6E 42 6C 61 63 6B 00 00 19",
            refineHex = "h54 68 75",
            offsetStart = 0
        },
        ["Blink Ball Black Thunder"] = {
            searchHex = "h42 6C 69 6E 6B 42 61 6C 6C 5F 42 6C 61 63 6B 54 68 75 6E 64 65 72 00 00 1E",
            refineHex = "h42 6C 69",
            offsetStart = 0
        },
        ["High Third Receive"] = {
            searchHex = "h67 6D 6C 5F 53 63 72 69 70 74 5F 53 6B 69 6C 6C 46 65 61 74 75 72 65 5F 48 69 67 68 54 68 69 72 64 52 65 63 65 69 76 65 00 00 00 00 2F 00 00 00",
            refineHex = "h48 69 67 68",
            offsetStart = 0
        },
        ["Double Spike"] = {
            searchHex = "h67 6D 6C 5F 53 63 72 69 70 74 5F 53 6B 69 6C 6C 46 65 61 74 75 72 65 5F 44 6F 75 62 6C 65 53 70 69 6B 65 00 17 00 00 00",
            refineHex = "h44 6F 75",
            offsetStart = 0
        },
        ["Charge"] = {
            searchHex = "h67 6D 6C 5F 53 63 72 69 70 74 5F 53 6B 69 6C 6C 46 65 61 74 75 72 65 5F 43 68 61 72 67 65 00 00 28",
            refineHex = "h43 68",
            offsetStart = 0
        },
        ["Top Spin Feint"] = {
            searchHex = "h67 6D 6C 5F 53 63 72 69 70 74 5F 53 6B 69 6C 6C 46 65 61 74 75 72 65 5F 54 6F 70 53 70 69 6E 46 65 69 6E 74 00 00 00 00 22",
            refineHex = "h54 6F 70",
            offsetStart = 0
        },
        ["Thunder Spark"] = {
            searchHex = "h67 6D 6C 5F 53 63 72 69 70 74 5F 53 6B 69 6C 6C 46 65 61 74 75 72 65 5F 54 68 75 6E 64 65 72 53 70 61 72 6B 00 00 00 00 24",
            refineHex = "h54 68",
            offsetStart = 0
        }
    },
    ["Nishikawa Highschool"] = {
        ["ThunderSpike_Highschool"] = {
            searchHex = "h67 6D 6C 5F 53 63 72 69 70 74 5F 53 6B 69 6C 6C 46 65 61 74 75 72 65 5F 54 68 75 6E 64 65 72 53 70 69 6B 65 5F 48 69 67 68 73 63 68 6F 6F 6C 00 23 00 00 00 53 6B 69 6C 6C 46 65 61 74 75 72 65 5F",
            refineHex = "h54 68 75",
            offsetStart = 0
        },
        ["Blink Ball Hisghschool"] = {
            searchHex = "h42 6C 69 6E 6B 42 61 6C 6C 5F 54 68 75 6E 64 65 72 5F 48 69 67 68 73 63 68 6F 6F 6C 00 00 00 00 1E",
            refineHex = "h42 6C 69",
            offsetStart = 0
        },
        ["High Third Receive"] = {
            searchHex = "h67 6D 6C 5F 53 63 72 69 70 74 5F 53 6B 69 6C 6C 46 65 61 74 75 72 65 5F 48 69 67 68 54 68 69 72 64 52 65 63 65 69 76 65 00 00 00 00 2F 00 00 00",
            refineHex = "h48 69 67 68",
            offsetStart = 0
        },
        ["Double Spike"] = {
            searchHex = "h67 6D 6C 5F 53 63 72 69 70 74 5F 53 6B 69 6C 6C 46 65 61 74 75 72 65 5F 44 6F 75 62 6C 65 53 70 69 6B 65 00 17 00 00 00",
            refineHex = "h44 6F 75",
            offsetStart = 0
        },
        ["Charge"] = {
            searchHex = "h67 6D 6C 5F 53 63 72 69 70 74 5F 53 6B 69 6C 6C 46 65 61 74 75 72 65 5F 43 68 61 72 67 65 00 00 28",
            refineHex = "h43 68",
            offsetStart = 0
        },
        ["Top Spin Feint"] = {
            searchHex = "h67 6D 6C 5F 53 63 72 69 70 74 5F 53 6B 69 6C 6C 46 65 61 74 75 72 65 5F 54 6F 70 53 70 69 6E 46 65 69 6E 74 00 00 00 00 22",
            refineHex = "h54 6F 70",
            offsetStart = 0
        },
        ["Serve C"] = {
            searchHex = "h67 6D 6C 5F 53 63 72 69 70 74 5F 53 6B 69 6C 6C 46 65 61 74 75 72 65 5F 53 65 72 76 65 52 65 61 64 79 4D 6F 74 69 6F 6E 5F 43 00 00 1F",
            refineHex = "h53 65",
            offsetStart = 0
        },
        ["Thunder Spark"] = {
            searchHex = "h67 6D 6C 5F 53 63 72 69 70 74 5F 53 6B 69 6C 6C 46 65 61 74 75 72 65 5F 54 68 75 6E 64 65 72 53 70 61 72 6B 00 00 00 00 24",
            refineHex = "h54 68",
            offsetStart = 0
        }
    }
}

local function hexToDecimalTable(hexString)
    local decTable = {}
    hexString = hexString:gsub("%s+", " ")
    for hexByte in hexString:gmatch("%S+") do
        table.insert(decTable, tonumber(hexByte, 16))
    end
    return decTable
end

-- ========================================================
-- FUNGSI BYPASS & INISIALISASI AWAL
-- ========================================================
function bypass()
    gg.setRanges(gg.REGION_CODE_APP)
    gg.clearResults()

    gg.searchNumber("-46085144", gg.TYPE_DWORD)
    local hasil1 = gg.getResults(100000)

    if #hasil1 == 0 then
        gg.clearResults()
        return false
    end

    local offsetList = {}
    for _, v in ipairs(hasil1) do
        offsetList[#offsetList + 1] = {address = v.address - 0x668, flags = gg.TYPE_DWORD}
    end

    gg.loadResults(offsetList)
    gg.refineNumber("-788020225", gg.TYPE_DWORD)
    local hasil2 = gg.getResults(100000)

    if #hasil2 == 0 then
        gg.clearResults()
        return false
    end

    local alamatTarget = {}
    for _, v in ipairs(hasil2) do
        alamatTarget[#alamatTarget + 1] = v.address
    end

    local editList = {}
    for _, addr in ipairs(alamatTarget) do
        editList[#editList + 1] = {address = addr, flags = gg.TYPE_BYTE, value = 95}
    end
    gg.setValues(editList)

    local nilaiOffset = {
        [1]=0, [2]=0, [3]=-7, [4]=-88, [5]=1, [6]=-128, [7]=82, [8]=72, [9]=12, [10]=0,
        [11]=-71, [12]=-32, [13]=3, [14]=2, [15]=-86, [16]=-64, [17]=3, [18]=95, [19]=-42
    }

    local semuaEdit = {}
    for _, addr in ipairs(alamatTarget) do
        for i = 1, 19 do
            semuaEdit[#semuaEdit + 1] = {address = addr + i, flags = gg.TYPE_BYTE, value = nilaiOffset[i]}
        end
    end

    gg.setValues(semuaEdit)
    gg.clearResults()
    return true
end

function bypass2()
    gg.setRanges(gg.REGION_CODE_APP)
    gg.clearResults()

    gg.searchNumber("h53 E2 94 FF 43 05 D1 E9 23 0E 6D FD 7B 0F A9 FC 6F 10 A9 FA 67 11 A9", gg.TYPE_BYTE)
    gg.refineNumber("hFF 43 05 D1 E9 23 0E 6D FD 7B 0F A9 FC 6F 10 A9 FA 67 11 A9", gg.TYPE_BYTE)
    
    local res = gg.getResults(100)
    if #res == 0 then
        gg.clearResults()
        return false
    end

    gg.editAll("h5F 00 00 F9 A8 01 80 52 48 0C 00 B9 E0 03 02 AA C0 03 5F D6", gg.TYPE_BYTE)
    gg.clearResults()
    return true
end

function goodbye()
    gg.setVisible(false)
    gg.alert(
        "╔══════════════════════════════╗\n" ..
        "║   ANTRAXIA FULL ACCESS v1.1  ║\n" ..
        "╠══════════════════════════════╣\n" ..
        "║ Terima kasih telah           ║\n" ..
        "║ menggunakan script ini.      ║\n" ..
        "╚══════════════════════════════╝"
    )
    os.exit()
end

function pilihMemory()
    gg.setVisible(false)
    local mem = gg.choice({
        "  ▸  Ca (C++ alloc)",
        "  ▸  Other",
        "  ▸  Exit"
    }, nil, "PILIH MEMORY - ANTRAXIA")

    if mem == 1 then
        MEMORY_RANGE = gg.REGION_C_ALLOC
        gg.setRanges(gg.REGION_C_ALLOC)
        MEMORY_NAME = "Ca"
        gg.toast("[OK] Memory diatur ke Ca")
        menuUtama()
    elseif mem == 2 then
        MEMORY_RANGE = gg.REGION_OTHER
        gg.setRanges(gg.REGION_OTHER)
        MEMORY_NAME = "Other"
        gg.toast("[OK] Memory diatur ke Other")
        menuUtama()
    elseif mem == 3 then
        goodbye()
    else
        return
    end
end

-- ========================================================
-- FITUR GAMEPLAY
-- ========================================================
function autoWin()
    gg.setRanges(gg.REGION_CODE_APP)
    gg.clearResults()
    gg.searchNumber("hAA BF EE 0C 94 A0 1E 00 36", gg.TYPE_BYTE)
    gg.refineNumber("54", gg.TYPE_BYTE)

    local r = gg.getResults(1)
    if r ~= nil and #r > 0 then
        r[1].value = "53"
        r[1].freeze = false
        gg.setValues(r)
        gg.toast("[OK] Bypass Auto Win Aktif")
    else
        gg.toast("[!] Target Auto Win tidak ditemukan")
    end
    
    gg.clearResults()
    gg.sleep(500)
end

function dummyEnemy()
    gg.setVisible(false)
    if dummyActive then
        if not dummyAddresses or #dummyAddresses == 0 then
            dummyActive = false
            gg.toast("[!] Gagal restore: Data kosong")
            gameplayMenu()
            return false
        end
        local listRevert = {}
        for _, v in ipairs(dummyAddresses) do
            if v and v ~= 0 then
                listRevert[#listRevert + 1] = {address=v, flags=gg.TYPE_DWORD, value=905969920}
            end
        end
        local ok = pcall(function() gg.setValues(listRevert) end)
        gg.clearResults()
        
        dummyActive = false
        dummyAddresses = {}
        if ok then
            gg.alert("[OK] Dummy Enemy dimatikan (OFF)")
        else
            gg.toast("[X] Gagal mematikan Dummy")
        end
        gameplayMenu()
        return ok
    end

    gg.setRanges(gg.REGION_CODE_APP)
    gg.toast("Mencari Dummy Enemy...")
    gg.clearResults()
    
    gg.searchNumber("335544379", gg.TYPE_DWORD)
    local hasil1 = gg.getResults(100000)
    if #hasil1 == 0 then 
        gg.toast("[X] Dummy gagal: Search 1 kosong")
        gameplayMenu()
        return false 
    end

    local offset1 = {}
    for _, v in ipairs(hasil1) do 
        offset1[#offset1+1] = {address=v.address - 0x1C, flags=gg.TYPE_DWORD} 
    end
    gg.loadResults(offset1)
    
    gg.refineNumber("905969920", gg.TYPE_DWORD)
    local hasilFinal = gg.getResults(100000)
    if #hasilFinal == 0 then 
        gg.toast("[X] Dummy gagal: Refine kosong")
        gameplayMenu()
        return false 
    end

    dummyAddresses = {}
    local listEdit = {}
    for _, v in ipairs(hasilFinal) do
        if v.address and v.address ~= 0 then
            dummyAddresses[#dummyAddresses+1] = v.address
            listEdit[#listEdit+1] = {address=v.address, flags=gg.TYPE_DWORD, value=905969921}
        end
    end

    local ok = pcall(function() gg.setValues(listEdit) end)
    gg.clearResults()
    if not ok then
        dummyAddresses = {}
        gg.toast("[X] Dummy gagal: Gagal setValues")
        gameplayMenu()
        return false
    end
    
    dummyActive = true
    gg.alert("[OK] Dummy Enemy Aktif (ON)")
    gameplayMenu()
    return true
end

function fastWin()
    gg.setVisible(false)
    if fastWinActive then
        if not fastWinAddresses or #fastWinAddresses == 0 then
            fastWinActive = false
            gg.toast("[!] Gagal restore Fast Win: Data kosong")
            gameplayMenu()
            return false
        end
        
        local listRevert = {}
        for _, addr in ipairs(fastWinAddresses) do
            if addr and addr ~= 0 then
                listRevert[#listRevert + 1] = {address=addr, flags=gg.TYPE_DOUBLE, value=1573.12}
            end
        end
        
        local ok = pcall(function() gg.setValues(listRevert) end)
        gg.clearResults()
        
        fastWinActive = false
        fastWinAddresses = {}
        if ok then
            gg.alert("[OK] Fast Win dimatikan (OFF)")
        else
            gg.toast("[X] Gagal mematikan Fast Win")
        end
        gameplayMenu()
        return ok
    end

    gg.setRanges((MEMORY_RANGE or gg.REGION_C_ALLOC) | gg.REGION_ANONYMOUS)
    gg.clearResults()
    gg.toast("Mencari Fast Win...")
    gg.searchNumber("1573.12", gg.TYPE_DOUBLE)
    local hasil1573 = gg.getResults(100000)

    if #hasil1573 == 0 then
        gg.clearResults()
        gg.alert("[X] Fast Win value 1573.12 tidak ditemukan!\nAktifkan saat berada di dalam pertandingan.")
        gameplayMenu()
        return false
    end

    fastWinAddresses = {}
    local listEdit = {}
    for _, v in ipairs(hasil1573) do
        if v.address and v.address ~= 0 then
            fastWinAddresses[#fastWinAddresses + 1] = v.address
            listEdit[#listEdit + 1] = {
                address = v.address,
                flags = gg.TYPE_DOUBLE,
                value = 1500
            }
        end
    end

    local ok = pcall(function() gg.setValues(listEdit) end)
    gg.clearResults()
    if not ok then
        fastWinAddresses = {}
        gg.toast("[X] Fast Win gagal: Gagal setValues")
        gameplayMenu()
        return false
    end

    fastWinActive = true
    gg.alert("[OK] FAST WIN AKTIF (ON)")
    gameplayMenu()
    return true
end

-- ========================================================
-- UID MENU
-- ========================================================
local function uidToHexPattern(uid)
    local out = {}
    for i = 1, #uid do
        out[#out + 1] = string.format("%02X", string.byte(uid, i))
    end
    return "h " .. table.concat(out, " ")
end

local function writeAsciiAt(address, oldLen, newText)
    local writes = {}
    local n = math.min(oldLen, #newText)
    for i = 1, n do
        writes[#writes + 1] = {address = address + (i - 1), flags = gg.TYPE_BYTE, value = string.byte(newText, i)}
    end
    for i = n + 1, oldLen do
        writes[#writes + 1] = {address = address + (i - 1), flags = gg.TYPE_BYTE, value = 0}
    end
    if #writes > 0 then gg.setValues(writes) end
end

local function uidRequiresLeadingSpace(uid)
    if type(uid) ~= "string" then return false, "" end
    if uid:sub(1,1) ~= " " then return false, uid end
    local cleaned = uid:gsub("^%s+", "")
    return cleaned ~= "", cleaned
end

local function uidPasteWarning()
    gg.alert("[!] PERINGATAN:\nTekan SPASI dulu di kolom input sebelum menempelkan (paste) UID kamu!")
end

local function searchExactUID(uid)
    if not uid or uid == "" then return nil end
    gg.clearResults()
    gg.searchNumber(uidToHexPattern(uid), gg.TYPE_BYTE, false, gg.SIGN_EQUAL, 0, -1, 0)
    local count = gg.getResultCount()
    if count <= 0 then return nil end

    local r = gg.getResults(count)
    local bytes = {}
    for _, v in ipairs(r) do
        bytes[v.address] = true
    end

    local starts = {}
    local n = #uid
    for _, v in ipairs(r) do
        local start = v.address
        local ok = true
        for i = 0, n - 1 do
            if not bytes[start + i] then ok = false; break end
        end
        if ok then starts[#starts + 1] = start end
    end
    table.sort(starts)
    if #starts == 0 then return nil end
    return starts[1], #starts, starts
end

local function uidCustom()
    local copied = gg.prompt({"Salin UID kamu\n[!] Tekan SPASI dulu, lalu tempel:"}, {" "}, {"text"})
    if not copied or not copied[1] or copied[1] == "" then return end
    local rawUID = tostring(copied[1])
    local okSpace, oldUID = uidRequiresLeadingSpace(rawUID)
    if not okSpace then uidPasteWarning(); return end
    local addr, count, addresses = searchExactUID(oldUID)
    if not addr then
        gg.clearResults()
        showFeatureFailure("UID")
        return
    end
    gg.clearResults()
    local newUID = gg.prompt({"Masukkan UID baru (maksimal " .. #oldUID .. " karakter):"}, {"ANTRAXIA777"}, {"text"})
    if not newUID or not newUID[1] then return end
    newUID = tostring(newUID[1])
    if newUID == "" or #newUID > #oldUID then
        showFeatureFailure("UID")
        return
    end
    local writeOK = true
    for _, a in ipairs(addresses or {addr}) do
        local ok = pcall(function() writeAsciiAt(a, #oldUID, newUID) end)
        if not ok then writeOK = false; break end
    end
    gg.clearResults()
    if not writeOK then
        showFeatureFailure("UID")
        return
    end
    gg.alert("[OK] UID berhasil diubah!")
end

local function uidHide()
    local copied = gg.prompt({"Salin UID kamu\n[!] Tekan SPASI dulu, lalu tempel:"}, {" "}, {"text"})
    if not copied or not copied[1] or copied[1] == "" then return end
    local rawUID = tostring(copied[1])
    local okSpace, oldUID = uidRequiresLeadingSpace(rawUID)
    if not okSpace then uidPasteWarning(); return end
    local addr, count, addresses = searchExactUID(oldUID)
    if not addr then
        gg.clearResults()
        showFeatureFailure("UID")
        return
    end
    gg.clearResults()
    local writeOK = true
    for _, a in ipairs(addresses or {addr}) do
        local ok = pcall(function() writeAsciiAt(a, #oldUID, "") end)
        if not ok then writeOK = false; break end
    end
    gg.clearResults()
    if not writeOK then
        showFeatureFailure("UID")
        return
    end
    gg.alert("[OK] Hide UID selesai!")
end

function menuUID()
    while true do
        local m = gg.choice({
            "  ▸  Custom UID",
            "  ▸  Hide UID",
            "  ▸  Kembali"
        }, nil, "UID MENU - ANTRAXIA")
        if m == nil or m == 3 then return end
        if m == 1 then uidCustom() elseif m == 2 then uidHide() end
    end
end

function menuSkill()
    gg.clearResults()
    gg.setVisible(false)

    local menu = gg.choice({
        "  ▸  Sanghyeon (Safe Mode)",
        "  ▸  Kembali"
    }, nil, "UNLIMITED SKILL MENU")
    
    if menu == 1 then
        unlimitedSkillSangHyeon()
    elseif menu == 2 then
        gameplayMenu()
    end
end

-- ========================================================
-- MENU GAMEPLAY (SEMUA TOMBOL AKTIF & BEBAS BUG)
-- ========================================================
function gameplayMenu()
    gg.setVisible(false)
    
    local statusDummy = dummyActive and "ON" or "OFF"
    local labelDummy = "  ▸  Dummy Enemy [" .. statusDummy .. "]"
    
    local statusFastWin = fastWinActive and "ON" or "OFF"
    local labelFastWin = "  ▸  Fast Win [" .. statusFastWin .. "]"

    local menu = gg.choice({
        labelDummy,
        labelFastWin,
        "  ▸  Edit Score",
        "  ▸  Speed Hack",
        "  ▸  Backup / Restore Skill",
        "  ▸  Unlimited Skill Character",
        "  ▸  Kembali"
    }, nil, "GAMEPLAY MENU - FULL ACCESS")

    if menu == 1 then dummyEnemy()
    elseif menu == 2 then fastWin()
    elseif menu == 3 then EditScoreMenu()
    elseif menu == 4 then speedHack()
    elseif menu == 5 then menuBackupSkill()
    elseif menu == 6 then menuSkill()
    elseif menu == 7 then menuUtama()
    else return end
end

-- ========================================================
-- SISTEM EDIT SCORE
-- ========================================================
local savedTeamScoreAddress = nil
local savedOpponentScoreAddress = nil
local scoreSearchDone = { team = false, opponent = false }
local scoreEditInfoShown = false
local resumeScorePage = nil

local function searchNewCommonBase()
    gg.clearResults()
    local searchRange = (MEMORY_RANGE or gg.REGION_C_ALLOC) | gg.REGION_ANONYMOUS
    gg.setRanges(searchRange)
    gg.toast("Mencari base address skor...")
    gg.searchNumber("91", gg.TYPE_DOUBLE)

    local count = gg.getResultCount()
    if count == 0 then
        gg.clearResults()
        return nil
    end

    local results = gg.getResults(count)
    local savedFirstSearch = {}
    for i, r in ipairs(results) do
        savedFirstSearch[i] = { address = r.address, flags = gg.TYPE_DOUBLE, value = r.value }
    end

    local offsetResults = {}
    for i, r in ipairs(savedFirstSearch) do
        offsetResults[i] = { address = r.address - 0x10, flags = gg.TYPE_DOUBLE, value = r.value }
    end

    gg.loadResults(offsetResults)
    gg.refineNumber("115", gg.TYPE_DOUBLE)

    local refinedCount = gg.getResultCount()
    if refinedCount == 0 then
        gg.clearResults()
        return nil
    end

    local refinedResults = gg.getResults(refinedCount)
    local lastResult = refinedResults[refinedCount]
    return lastResult.address
end

local function verifyDoubleScore(address, expected)
    if not address then return false end
    local ok, values = pcall(function()
        return gg.getValues({{address=address, flags=gg.TYPE_DOUBLE}})
    end)
    if not ok or type(values) ~= "table" or not values[1] then return false end
    local actual = tonumber(values[1].value)
    local want = tonumber(expected)
    return actual ~= nil and want ~= nil and math.abs(actual - want) < 0.000001
end

function editScoreSearch(kind)
    if scoreSearchDone[kind] then
        gg.alert("[!] Kamu sudah melakukan pencarian skor untuk kategori ini!")
        return false
    end

    gg.clearResults()
    gg.toast("Searching score...")

    local baseAddress = searchNewCommonBase()
    if baseAddress == nil then
        gg.alert("[X] Gagal: Base address skor tidak ditemukan!")
        return false
    end

    local offset = (kind == "team") and -0x250 or -0x260
    local targetAddress = baseAddress + offset

    if kind == "team" then
        savedTeamScoreAddress = targetAddress
    else
        savedOpponentScoreAddress = targetAddress
    end

    scoreSearchDone[kind] = true
    gg.clearResults()
    gg.alert("[OK] Alamat skor ditemukan!")
    return true
end

function editScoreSet(kind, value)
    local address = (kind == "team") and savedTeamScoreAddress or savedOpponentScoreAddress
    if address == nil then
        gg.alert("[X] Lakukan Search skor terlebih dahulu!")
        return false
    end

    local n = tonumber(value)
    if n == nil then
        gg.toast("[X] Skor tidak valid.")
        return false
    end

    local ok = pcall(function() gg.setValues({{address = address, flags = gg.TYPE_DOUBLE, value = n}}) end)
    gg.clearResults()
    
    if not ok or not verifyDoubleScore(address, n) then
        gg.alert("[X] Gagal mengubah skor!")
        return false
    end
    
    gg.toast("[OK] Skor diubah ke " .. tostring(n))
    resumeScorePage = kind
    return true
end

function menuScoreTeam()
    while true do
        local c = gg.choice({
            "  ▸  Search for scores",
            "  ▸  Change to 4",
            "  ▸  Change to 7",
            "  ▸  Change to 11",
            "  ▸  Change to 14",
            "  ▸  Custom edit",
            "  ▸  Reset Search",
            "  ▸  Return"
        }, nil, "EDIT SCORE TEAM")

        if c == nil then return "cancel_team" end
        if c == 8 then return "return" end
        if c == 1 then editScoreSearch("team")
        elseif c == 2 then if editScoreSet("team", 4) then return "score_changed" end
        elseif c == 3 then if editScoreSet("team", 7) then return "score_changed" end
        elseif c == 4 then if editScoreSet("team", 11) then return "score_changed" end
        elseif c == 5 then if editScoreSet("team", 14) then return "score_changed" end
        elseif c == 6 then
            local p = gg.prompt({"Custom Score Team"}, {1}, {"number"})
            if p and editScoreSet("team", p[1]) then return "score_changed" end
        elseif c == 7 then
            savedTeamScoreAddress = nil
            scoreSearchDone.team = false
            gg.toast("[OK] Data pencarian skor tim direset.")
        end
    end
end

function menuScoreOpponent()
    while true do
        local c = gg.choice({
            "  ▸  Search for scores",
            "  ▸  Custom edit",
            "  ▸  Reset Search",
            "  ▸  Return"
        }, nil, "EDIT SCORE LAWAN")

        if c == nil then return "cancel_opponent" end
        if c == 4 then return "return" end
        if c == 1 then editScoreSearch("opponent")
        elseif c == 2 then
            local p = gg.prompt({"Custom Score Lawan"}, {1}, {"number"})
            if p and editScoreSet("opponent", p[1]) then return "score_changed" end
        elseif c == 3 then
            savedOpponentScoreAddress = nil
            scoreSearchDone.opponent = false
            gg.toast("[OK] Data pencarian skor lawan direset.")
        end
    end
end

function EditScoreMenu()
    if not scoreEditInfoShown then
        gg.alert("[i] Perhatian:\nGunakan Edit Score saat salah satu tim sudah mendapat minimal 1 poin, tekan TIME OUT, lalu lakukan Search.")
        scoreEditInfoShown = true
    end

    while true do
        local c = gg.choice({
            "  ▸  Skor Team",
            "  ▸  Skor Lawan / Against",
            "  ▸  Return"
        }, nil, "EDIT SCORE")

        if c == nil then return end
        if c == 3 then
            resumeScorePage = nil
            return
        end
        if c == 1 then
            local result = menuScoreTeam()
            if result == "score_changed" then resumeScorePage = nil return
            elseif result == "cancel_team" then resumeScorePage = "team" return end
        elseif c == 2 then
            local result = menuScoreOpponent()
            if result == "score_changed" then resumeScorePage = nil return
            elseif result == "cancel_opponent" then resumeScorePage = "opponent" return end
        end
    end
end

function showFpsMode()
    gg.clearResults()
    gg.setRanges(MEMORY_RANGE or gg.REGION_C_ALLOC)
    gg.toast("Mencari Show FPS...")

    gg.searchNumber("1199715669", gg.TYPE_DWORD)
    local hasilScan = gg.getResults(100000)

    if #hasilScan == 0 then
        gg.clearResults()
        gg.alert("[X] Game Maker Tools tidak ditemukan.")
        return false
    end

    local editList = {}
    for _, v in ipairs(hasilScan) do
        if v.address and v.address ~= 0 then
            editList[#editList + 1] = {
                address = v.address + 0x8,
                flags = gg.TYPE_DOUBLE,
                value = 2.00000047684
            }
        end
    end
    
    gg.setValues(editList)
    gg.clearResults()
    gg.alert("[OK] Game Maker Tools / Show FPS (ON)")
    return true
end

-- ========================================================
-- MENU EDIT SKILL & FAVORITE (48 BYTE BACKUP)
-- ========================================================
function menuPilihKarakter()
    gg.setVisible(false)
    local charListMenu = {}
    local charNameList = {}
    for charName, _ in pairs(skillDatabase) do
        charListMenu[#charListMenu + 1] = "  ▸  " .. charName
        charNameList[#charNameList + 1] = charName
    end
    charListMenu[#charListMenu + 1] = "  ▸  Kembali"

    local m = gg.choice(charListMenu, nil, "PILIH KARAKTER")
    if not m then return end
    
    if m == #charListMenu then
        menuUtama()
    else
        menuPilihSkill(charNameList[m])
    end
end

function menuPilihSkill(karakter)
    gg.setVisible(false)
    local skillListMenu = {}
    local skillNameList = {}
    for skillName, _ in pairs(skillDatabase[karakter]) do
        skillListMenu[#skillListMenu + 1] = skillName
        skillNameList[#skillNameList + 1] = skillName
    end

    local choices = gg.multiChoice(skillListMenu, nil, "Pilih Skill ASAL " .. karakter)
    if not choices then return menuPilihKarakter() end

    local selectedSkills = {}
    for i = 1, #skillListMenu do
        if choices[i] then
            table.insert(selectedSkills, skillNameList[i])
        end
    end

    if #selectedSkills == 0 then
        gg.alert("[!] Kamu tidak memilih skill apapun!")
        return menuPilihSkill(karakter)
    end

    eksekusiEditSkill(karakter, selectedSkills)
end

function eksekusiEditSkill(karakter, selectedSkills)
    gg.setVisible(false)
    local foundSkills = {} 
    local allFound = true

    gg.toast("Mencari skill asal...")
    for i, namaSkill in ipairs(selectedSkills) do
        local skillData = skillDatabase[karakter][namaSkill]
        if skillData then
            gg.clearResults()
            gg.setRanges(MEMORY_RANGE)
            gg.searchNumber(skillData.searchHex, gg.TYPE_BYTE)
            local res = gg.getResults(100000)
            
            if #res > 0 then
                gg.refineNumber(skillData.refineHex, gg.TYPE_BYTE)
                local targetRes = gg.getResults(100000)
                local finalAddress = (#targetRes > 0) and targetRes[1].address or (res[1].address + skillData.offsetStart)
                table.insert(foundSkills, { name = namaSkill, address = finalAddress })
                gg.toast("Ketemu: " .. namaSkill)
            else
                gg.alert("[X] Gagal: Kode Hex " .. namaSkill .. " tidak ditemukan!")
                allFound = false
                break
            end
        end
        gg.sleep(100)
    end

    if not allFound or #foundSkills == 0 then
        return menuPilihSkill(karakter)
    end

    local pilihanMode = gg.choice({
        "  ▸  Edit via List Normal",
        "  ▸  Edit via List Favorit",
        "  ▸  Batal"
    }, nil, "Skill ditemukan! Pilih sumber skill pengganti:")

    if not pilihanMode or pilihanMode == 3 then return menuPilihSkill(karakter) end

    local targetList = {}
    local hexList = {}

    if pilihanMode == 1 then
        targetList = allNormalSkills
        hexList = allNormalHex
    else
        if #favoriteSkills == 0 then
            gg.alert("[X] Daftar Favorit kosong!")
            return menuPilihSkill(karakter)
        end

        for _, favName in ipairs(favoriteSkills) do
            table.insert(targetList, favName)
            local hexFound = nil
            for idx, normalName in ipairs(allNormalSkills) do
                if normalName == favName then
                    hexFound = allNormalHex[idx]
                    break
                end
            end
            table.insert(hexList, hexFound or "44 65 66 61 75 6C 74 00")
        end
    end

    for i, skillInfo in ipairs(foundSkills) do
        local m = gg.choice(targetList, nil, "("..i.."/"..#foundSkills..") Ubah " .. skillInfo.name .. " Jadi:")
        if m == nil then return menuPilihSkill(karakter) end

        local hexBaru = hexList[m]
        local targetName = targetList[m]

        -- Backup 48 byte agar nama skill panjang bisa di-restore utuh
        local readList = {}
        for j = 0, 47 do
            readList[#readList + 1] = {address = skillInfo.address + j, flags = gg.TYPE_BYTE}
        end
        local originalBytes = gg.getValues(readList)

        table.insert(editHistory, {
            char = karakter,
            oldName = skillInfo.name,
            newName = targetName,
            address = skillInfo.address,
            originalBytes = originalBytes
        })

        local editList = {}
        local urutan = hexToDecimalTable(hexBaru)
        for j = 1, #urutan do
            editList[#editList + 1] = {
                address = skillInfo.address + (j - 1),
                flags = gg.TYPE_BYTE,
                value = urutan[j]
            }
        end
        
        pcall(function() gg.setValues(editList) end)
        gg.toast("[OK] " .. skillInfo.name .. " -> " .. targetName)
        gg.sleep(200)
    end

    gg.alert("[OK] Selesai memproses " .. #foundSkills .. " skill!")
    menuPilihSkill(karakter)
end

function menuFavoriteSkill()
    gg.setVisible(false)
    local m = gg.choice({
        "  ▸  Tambah Skill ke Favorit",
        "  ▸  Lihat Daftar Favorit",
        "  ▸  Hapus Semua Favorit",
        "  ▸  Kembali"
    }, nil, "FAVORITE SKILL MENU")

    if not m or m == 4 then return menuUtama() end

    if m == 1 then
        local pick = gg.multiChoice(allNormalSkills, nil, "Pilih Skill yang mau dijadikan Favorit:")
        if not pick then return menuFavoriteSkill() end

        local added = 0
        for i = 1, #allNormalSkills do
            if pick[i] then
                local isDuplicate = false
                for _, fav in ipairs(favoriteSkills) do
                    if fav == allNormalSkills[i] then isDuplicate = true break end
                end
                if not isDuplicate then
                    table.insert(favoriteSkills, allNormalSkills[i])
                    added = added + 1
                end
            end
        end
        
        if added > 0 then
            saveFavorite()
            loadFavorite()
            gg.alert("[OK] Berhasil menambahkan " .. added .. " skill ke Favorit!")
        else
            gg.alert("[!] Skill yang dipilih sudah ada di Favorit!")
        end
    elseif m == 2 then
        if #favoriteSkills == 0 then
            gg.alert("[!] Daftar Favorit kamu masih kosong.")
        else
            local textFav = "DAFTAR FAVORIT:\n──────────────────────────────\n"
            for i, skillName in ipairs(favoriteSkills) do
                textFav = textFav .. i .. ". " .. skillName .. "\n"
            end
            gg.alert(textFav)
        end
    elseif m == 3 then
        favoriteSkills = {}
        saveFavorite() 
        loadFavorite()
        gg.alert("[OK] Semua daftar favorit berhasil dihapus!")
    end
    menuFavoriteSkill()
end

function menuBackupSkill()
    gg.setVisible(false)
    local menu = gg.choice({
        "  ▸  Restore Skill Tertentu",
        "  ▸  Restore Semua ke Asli",
        "  ▸  Bersihkan Riwayat Edit",
        "  ▸  Kembali"
    }, nil, "RESTORE SKILL MENU")
    
    if not menu or menu == 4 then return gameplayMenu() end
    
    if menu == 1 then
        if #editHistory == 0 then
            gg.alert("[!] Belum ada riwayat edit skill di sesi ini.")
            return menuBackupSkill()
        end

        local historyMenu = {}
        for i, data in ipairs(editHistory) do
            historyMenu[#historyMenu + 1] = "["..data.char.."] "..data.oldName.." -> "..data.newName
        end

        local pick = gg.multiChoice(historyMenu, nil, "Pilih Skill yang mau di-Restore:")
        if not pick then return menuBackupSkill() end

        local restoreList = {}
        local count = 0
        for i = 1, #historyMenu do
            if pick[i] then
                for _, v in ipairs(editHistory[i].originalBytes) do
                    restoreList[#restoreList + 1] = {address = v.address, flags = gg.TYPE_BYTE, value = v.value}
                end
                count = count + 1
            end
        end

        if #restoreList > 0 then
            pcall(function() gg.setValues(restoreList) end)
            gg.clearResults()
            gg.alert("[OK] Berhasil me-restore " .. count .. " skill!")
        end
    elseif menu == 2 then
        if #editHistory == 0 then
            gg.alert("[!] Belum ada riwayat edit skill.")
            return menuBackupSkill()
        end
        local restoreList = {}
        for _, data in ipairs(editHistory) do
            for _, v in ipairs(data.originalBytes) do
                restoreList[#restoreList + 1] = {address = v.address, flags = gg.TYPE_BYTE, value = v.value}
            end
        end
        pcall(function() gg.setValues(restoreList) end)
        gg.clearResults()
        editHistory = {}
        gg.alert("[OK] Berhasil me-restore SEMUA skill!")
    elseif menu == 3 then
        editHistory = {}
        gg.alert("[OK] Riwayat edit berhasil dibersihkan!")
    end
    menuBackupSkill()
end

function speedHack()
    gg.setVisible(false)
    gg.toast("Mencari Speed Hack...")
    gg.clearResults()
    gg.setRanges(MEMORY_RANGE or gg.REGION_C_ALLOC)

    gg.searchNumber("116", gg.TYPE_DOUBLE)
    local res1 = gg.getResults(100000)
    if #res1 == 0 then gg.alert("[X] Gagal: Nilai 116 tidak ditemukan!") return end

    local offset1 = {}
    for _, v in ipairs(res1) do offset1[#offset1+1] = {address = v.address + 0x10, flags = gg.TYPE_DOUBLE} end
    gg.loadResults(offset1)
    gg.refineNumber("1", gg.TYPE_DOUBLE)
    local res2 = gg.getResults(100000)
    if #res2 == 0 then gg.alert("[X] Gagal: Refine 1 tidak ditemukan!") return end

    local offset2 = {}
    for _, v in ipairs(res2) do offset2[#offset2+1] = {address = v.address + 0x30, flags = gg.TYPE_DOUBLE} end
    gg.loadResults(offset2)
    gg.searchNumber("60", gg.TYPE_DOUBLE)
    local resFinal = gg.getResults(100000)
    if #resFinal == 0 then gg.alert("[X] Gagal: Nilai 60 tidak ditemukan!") return end

    local editList = {}
    for _, v in ipairs(resFinal) do
        if v.address and v.address ~= 0 then
            editList[#editList + 1] = {address = v.address, flags = gg.TYPE_DOUBLE, value = 20}
        end
    end
    
    local ok = pcall(function() gg.setValues(editList) end)
    gg.clearResults()
    if ok then gg.alert("[OK] Speed Hack Berhasil Diaktifkan!") else gg.alert("[X] Gagal mengedit nilai Speed Hack!") end
end

-- ========================================================
-- VOLLEYBALL SKIN & BACKGROUND MENU
-- ========================================================
local savedBallAddress = nil
local savedBgAddress = nil

local function searchSkinBase()
    gg.clearResults()
    local range = (MEMORY_RANGE or gg.REGION_C_ALLOC) | gg.REGION_ANONYMOUS
    gg.setRanges(range)
    gg.toast("Mencari base address...")
    gg.searchNumber("91", gg.TYPE_DOUBLE)
    local count = gg.getResultCount()
    if count == 0 then gg.clearResults() return nil end

    local raw = gg.getResults(count)
    local shifted = {}
    for i, r in ipairs(raw) do shifted[i] = { address = r.address - 0x10, flags = gg.TYPE_DOUBLE } end

    gg.loadResults(shifted)
    gg.refineNumber("115", gg.TYPE_DOUBLE)
    local refinedCount = gg.getResultCount()
    if refinedCount == 0 then gg.clearResults() return nil end

    local refined = gg.getResults(refinedCount)
    local base = refined[refinedCount].address
    gg.clearResults()
    return base
end

local function applySkinValue(offsetHex, value, category)
    local target = (category == "ball") and savedBallAddress or savedBgAddress
    if target == nil then
        local base = searchSkinBase()
        if base == nil then return false end
        local off = tonumber(offsetHex, 16)
        if not off then return false end
        target = base + off
        if category == "ball" then savedBallAddress = target else savedBgAddress = target end
    end

    local ok = pcall(function()
        gg.setValues({{ address = target, flags = gg.TYPE_DOUBLE, value = value, freeze = true }})
        gg.addListItems({{ address = target, flags = gg.TYPE_DOUBLE, value = value, freeze = true }})
    end)
    return ok
end

local BALL_THEMES = {
    { name = "Basic", items = {{"Beach Ball", 0}, {"Watermelon Beach Ball", 1}, {"Full Moon", 3}, {"High Noon", 4}}},
    { name = "Event", items = {
        {"Piggy Bank Ball", 5}, {"Crimson Valentia Ball", 6}, {"Trick Ball", 7},
        {"Pinata Ball", 8}, {"Bouquet Volleyball", 9}, {"Rise Volleyball", 10},
        {"Master Ball", 13}, {"2026 Lucky Pouch Ball", 26}, {"8th Anniversary Commemorative Ball", 30}
    }},
    { name = "Seasonal", items = {
        {"Christmas Ball", 11}, {"Winter Snow Ball", 12}, {"Star Snow Ball", 23},
        {"Jingle Bell Ball", 22}, {"Jack o lantern Ball", 19}, {"Mother of pearl Ball", 25}
    }},
    { name = "Prestige", items = {
        {"Nishikawa Ball", 2}, {"Ball Nishikawa Black", 24}, {"Seonrim High School Ball", 14},
        {"Seaweed Ball", 15}, {"Silver Balloon Ball", 16}, {"Blue Balloon Ball", 17},
        {"Black Spider Ball", 18}, {"Ball Neon", 20}, {"Ball Venom", 21},
        {"Graffiti King", 27}, {"Wind Spiral Ball", 28}, {"Prism Rainbow Ball", 29},
        {"Mystic Aurora Ball", 31}, {"Tumbleweed Ball", 32}, {"Cactus Ball", 33}
    }}
}

local BG_TYPES = {
    { name = "Tournament", items = {
        {"Regional Tournament Arena", 0}, {"National Tournament Arena", 2},
        {"Superstar Challenge", 6}, {"Volleyball Colosseum", 9},
        {"Valentia Spikes Court", 7}, {"Valentia Spikes Court 2", 8},
        {"Azure Dragon Festival", 15}
    }},
    { name = "School", items = {{"School Gym", 3}, {"Seonrim High", 10}, {"School Garden", 21}, {"Chromakey", 18}}},
    { name = "Seasonal", items = {{"Summer Splash", 4}, {"Rockwell Winter Camp", 11}, {"Rockwell Winter Camp Gym", 12}}},
    { name = "Special", items = {
        {"Unknown Arena 1", 1}, {"Unknown Arena 2", 5}, {"Dark City", 13},
        {"Phantom League", 14}, {"Phantom League (Old)", 16}, {"Nightmare Arena", 17},
        {"Phantom League Performance Hall", 19}, {"Outlaw Frontier", 20}
    }}
}

local function pickFromTheme(themes, title, offsetHex, category, label)
    local themeMenu = {}
    for i, t in ipairs(themes) do themeMenu[i] = "  ▸  " .. t.name end
    themeMenu[#themeMenu + 1] = "  ▸  Kembali"
    local tChoice = gg.choice(themeMenu, nil, title .. " - Pilih Kategori")
    if not tChoice or tChoice == #themeMenu then return false end

    local theme = themes[tChoice]
    local itemMenu = {}
    for i, it in ipairs(theme.items) do itemMenu[i] = "  ▸  " .. it[1] end
    itemMenu[#itemMenu + 1] = "  ▸  Kembali"
    local iChoice = gg.choice(itemMenu, nil, title .. " > " .. theme.name)
    if not iChoice or iChoice == #itemMenu then return false end

    local picked = theme.items[iChoice]
    local ok = applySkinValue(offsetHex, picked[2], category)
    if not ok then
        gg.alert("[X] Gagal menerapkan " .. label .. "! Base address tidak ditemukan.")
        return false
    end
    gg.alert("[OK] " .. label .. " diubah menjadi: " .. picked[1])
    return true
end

function menuVolleyballSkin()
    gg.setVisible(false)
    while true do
        if not pickFromTheme(BALL_THEMES, "VOLLEYBALL SKIN", "-610", "ball", "Volleyball Skin") then return end
    end
end

function menuBackgroundSkin()
    gg.setVisible(false)
    while true do
        if not pickFromTheme(BG_TYPES, "BACKGROUND IN GAME", "-230", "bg", "Background") then return end
    end
end

-- ========================================================
-- UNLIMITED SKILL SANGHYEON (SAFE MODE ANTI-FORCE CLOSE)
-- ========================================================
function unlimitedSkillSangHyeon()
    gg.setVisible(false)
    gg.clearResults()
    gg.toast("Mencari Unlimited Skill Sanghyeon (Safe Mode)...")
    gg.setRanges(gg.REGION_C_ALLOC | gg.REGION_OTHER)

    gg.searchNumber("300", gg.TYPE_DOUBLE)
    local res1 = gg.getResults(5000)
    if #res1 == 0 then
        gg.clearResults()
        gg.alert("[X] Nilai awal (300) tidak ditemukan!\nAktifkan saat berada di dalam pertandingan.")
        return false
    end

    local off1 = {}
    for _, v in ipairs(res1) do off1[#off1 + 1] = {address = v.address + 0x10, flags = gg.TYPE_DOUBLE} end
    gg.clearResults()
    gg.loadResults(off1)
    gg.refineNumber("2100", gg.TYPE_DOUBLE)
    local res2 = gg.getResults(1000)
    if #res2 == 0 then
        gg.clearResults()
        gg.alert("[X] Struktur Sanghyeon tidak cocok (2100 tidak ditemukan).")
        return false
    end

    local off2 = {}
    for _, v in ipairs(res2) do off2[#off2 + 1] = {address = v.address + 0x10, flags = gg.TYPE_DOUBLE} end
    gg.clearResults()
    gg.loadResults(off2)
    gg.refineNumber("1800", gg.TYPE_DOUBLE)
    local res3 = gg.getResults(500)
    if #res3 == 0 then
        gg.clearResults()
        gg.alert("[X] Struktur Sanghyeon tidak cocok (1800 tidak ditemukan).")
        return false
    end

    local off3 = {}
    for _, v in ipairs(res3) do off3[#off3 + 1] = {address = v.address + 0x10, flags = gg.TYPE_DOUBLE} end
    gg.clearResults()
    gg.loadResults(off3)
    gg.refineNumber("360", gg.TYPE_DOUBLE)
    local res4 = gg.getResults(100)
    if #res4 == 0 then
        gg.clearResults()
        gg.alert("[X] Struktur Sanghyeon tidak cocok (360 tidak ditemukan).")
        return false
    end

    local off4 = {}
    for _, v in ipairs(res4) do off4[#off4 + 1] = {address = v.address - 0x30, flags = gg.TYPE_DOUBLE} end
    gg.clearResults()
    gg.loadResults(off4)
    gg.refineNumber("300", gg.TYPE_DOUBLE)
    local resFinal = gg.getResults(20)

    if #resFinal == 0 or #resFinal > 10 then
        gg.clearResults()
        gg.alert("[X] Target memori tidak valid (" .. #resFinal .. " hasil).\nDibatalkan demi mencegah force close.")
        return false
    end

    local editList = {}
    for _, v in ipairs(resFinal) do
        if v.address and v.address ~= 0 then
            local base = v.address
            editList[#editList + 1] = {address = base, flags = gg.TYPE_DOUBLE, value = 99999}
            editList[#editList + 1] = {address = base + 0x10, flags = gg.TYPE_DOUBLE, value = 99999}
            editList[#editList + 1] = {address = base + 0x20, flags = gg.TYPE_DOUBLE, value = 99999}
            editList[#editList + 1] = {address = base + 0x30, flags = gg.TYPE_DOUBLE, value = 99999}
        end
    end

    local ok = pcall(function() gg.setValues(editList) end)
    gg.clearResults()
    if MEMORY_RANGE ~= nil then gg.setRanges(MEMORY_RANGE) end

    if ok then
        gg.alert("[OK] Unlimited Skill Sanghyeon Aktif (Safe Mode)!")
        return true
    else
        gg.alert("[X] Gagal mengedit memory!")
        return false
    end
end

-- ========================================================
-- MENU EDIT CHARACTER & MASTERY
-- ========================================================
function menuEditCharacter()
    gg.setVisible(false)
    local p = gg.prompt({
        "Masukkan ID Karakter Asal (Contoh: 31 untuk Ahyeon):",
        "Masukkan ID Karakter Tujuan (Contoh: 98 untuk Nishikawa):"
    }, {"", ""}, {"number", "number"})

    if not p or p[1] == "" or p[2] == "" then
        return charMenu()
    end

    local idAsal = tonumber(p[1])
    local idTujuan = tonumber(p[2])
    if not idAsal or not idTujuan then
        gg.alert("[X] ID karakter harus berupa angka!")
        return charMenu()
    end

    gg.clearResults()
    gg.setRanges(MEMORY_RANGE or gg.REGION_C_ALLOC)
    gg.toast("Mencari ID Karakter " .. idAsal .. "...")
    gg.searchNumber(tostring(idAsal), gg.TYPE_DOUBLE)
    local res = gg.getResults(100000)

    if #res == 0 then
        gg.clearResults()
        gg.alert("[X] Karakter ID " .. idAsal .. " tidak ditemukan!")
        return charMenu()
    end

    local editList = {}
    for _, v in ipairs(res) do
        if v.address and v.address ~= 0 then
            editList[#editList + 1] = {address = v.address, flags = gg.TYPE_DOUBLE, value = idTujuan}
        end
    end

    local ok = pcall(function() gg.setValues(editList) end)
    gg.clearResults()
    if ok then
        local namaTujuan = characterList[idTujuan] or ("ID " .. idTujuan)
        gg.alert("[OK] Berhasil mengubah " .. #editList .. " data menjadi " .. namaTujuan .. "!")
    else
        gg.alert("[X] Gagal mengubah data karakter!")
    end
    charMenu()
end

function prosesMastery(targetVal)
    gg.setVisible(false)
    local p = gg.prompt({"Masukkan ID Karakter yang akan diubah Mastery-nya:"}, {""}, {"number"})
    if not p or p[1] == "" then return masteryMenu() end

    local charId = tonumber(p[1])
    if not charId then
        gg.alert("[X] ID karakter harus berupa angka!")
        return masteryMenu()
    end

    gg.clearResults()
    gg.setRanges(MEMORY_RANGE or gg.REGION_C_ALLOC)
    gg.toast("Mencari struktur Mastery...")
    gg.searchNumber(tostring(charId), gg.TYPE_DOUBLE)
    local res = gg.getResults(50000)

    if #res == 0 then
        gg.clearResults()
        gg.alert("[X] ID Karakter tidak ditemukan di memory!")
        return masteryMenu()
    end

    local editList = {}
    for _, v in ipairs(res) do
        if v.address and v.address ~= 0 then
            editList[#editList + 1] = {address = v.address + 0x20, flags = gg.TYPE_DOUBLE, value = tonumber(targetVal)}
        end
    end

    local ok = pcall(function() gg.setValues(editList) end)
    gg.clearResults()
    if ok then
        gg.alert("[OK] Mastery diatur ke nilai: " .. tostring(targetVal))
    else
        gg.alert("[X] Gagal mengatur Mastery!")
    end
    masteryMenu()
end

function menuAddMastery()
    gg.setVisible(false)
    local p = gg.prompt({"Masukkan jumlah Mastery custom:"}, {"100"}, {"number"})
    if p and p[1] ~= "" then
        local val = tonumber(p[1])
        if val then prosesMastery(val) else gg.alert("[X] Nilai tidak valid!") end
    end
    masteryMenu()
end

function masteryMenu()
    gg.setVisible(false)
    local m = gg.choice({
        "  ▸  Max Mastery (9999)",
        "  ▸  Reset Mastery (0)",
        "  ▸  Custom Nilai Mastery",
        "  ▸  Kembali"
    }, nil, "MASTERY MENU - ANTRAXIA")

    if m == 1 then prosesMastery(9999)
    elseif m == 2 then prosesMastery(0)
    elseif m == 3 then menuAddMastery()
    elseif m == 4 then menuUtama()
    else return end
end

function quickScanChar()
    gg.setVisible(false)
    local sortedIds = {}
    for id, _ in pairs(characterList) do
        table.insert(sortedIds, id)
    end
    table.sort(sortedIds)

    local menuItems = {}
    for _, id in ipairs(sortedIds) do
        table.insert(menuItems, "[" .. id .. "] " .. characterList[id])
    end

    local pickAsal = gg.choice(menuItems, nil, "QUICK SCAN - Pilih Karakter ASAL:")
    if not pickAsal then return charMenu() end
    local idAsal = tonumber(sortedIds[pickAsal])

    local pickTujuan = gg.choice(menuItems, nil, "QUICK SCAN - Ubah Jadi Karakter:")
    if not pickTujuan then return charMenu() end
    local idTujuan = tonumber(sortedIds[pickTujuan])

    gg.clearResults()
    gg.setRanges(MEMORY_RANGE or gg.REGION_C_ALLOC)
    gg.toast("Scanning " .. characterList[idAsal] .. "...")
    gg.searchNumber(tostring(idAsal), gg.TYPE_DOUBLE)
    local res = gg.getResults(100000)

    if #res == 0 then
        gg.clearResults()
        gg.alert("[X] Karakter " .. characterList[idAsal] .. " tidak ditemukan!")
        return charMenu()
    end

    local editList = {}
    for _, v in ipairs(res) do
        if v.address and v.address ~= 0 then
            editList[#editList + 1] = {address = v.address, flags = gg.TYPE_DOUBLE, value = idTujuan}
        end
    end

    local ok = pcall(function() gg.setValues(editList) end)
    gg.clearResults()
    if ok then
        gg.alert("[OK] " .. characterList[idAsal] .. " diubah menjadi " .. characterList[idTujuan] .. "!")
    else
        gg.alert("[X] Gagal mengubah karakter!")
    end
    charMenu()
end

-- ========================================================
-- EDIT CHARACTER V2 (ANTI STRING OVERFLOW)
-- ========================================================
function menuEditCharV2()
    gg.setVisible(false)
    local p = gg.prompt({
        "Nama Internal Karakter ASAL (Contoh: Isabel):",
        "Nama Internal Karakter TUJUAN (Panjang <= nama asal):"
    }, {"", ""}, {"text", "text"})

    if not p or p[1] == "" or p[2] == "" then
        return menuUtama()
    end

    local oldStr = tostring(p[1]):gsub("^%s*(.-)%s*$", "%1")
    local newStr = tostring(p[2]):gsub("^%s*(.-)%s*$", "%1")

    if #newStr > #oldStr then
        gg.alert("[X] Dibatalkan demi mencegah crash!\nPanjang nama tujuan (" .. #newStr .. " huruf) melebihi kapasitas nama asal (" .. #oldStr .. " huruf).\n\nGunakan fitur Quick Scan atau 1x Inject All Character.")
        return menuUtama()
    end

    local hexBytes = {}
    for i = 1, #oldStr do
        hexBytes[#hexBytes + 1] = string.format("%02X", string.byte(oldStr, i))
    end
    hexBytes[#hexBytes + 1] = "00"
    local searchPattern = "h " .. table.concat(hexBytes, " ")

    gg.clearResults()
    gg.setRanges(MEMORY_RANGE or gg.REGION_C_ALLOC)
    gg.toast("Mencari string " .. oldStr .. "...")
    gg.searchNumber(searchPattern, gg.TYPE_BYTE)
    local count = gg.getResultCount()

    if count == 0 then
        gg.clearResults()
        gg.alert("[X] String karakter '" .. oldStr .. "' tidak ditemukan!")
        return menuUtama()
    end

    local res = gg.getResults(count)
    local byteMap = {}
    for _, v in ipairs(res) do byteMap[v.address] = true end

    local startAddrs = {}
    for _, v in ipairs(res) do
        local match = true
        for i = 0, #oldStr do
            if not byteMap[v.address + i] then match = false break end
        end
        if match then table.insert(startAddrs, v.address) end
    end

    local editList = {}
    for _, baseAddr in ipairs(startAddrs) do
        for i = 1, #newStr do
            editList[#editList + 1] = {
                address = baseAddr + (i - 1),
                flags = gg.TYPE_BYTE,
                value = string.byte(newStr, i)
            }
        end
        for i = #newStr + 1, #oldStr + 1 do
            editList[#editList + 1] = {
                address = baseAddr + (i - 1),
                flags = gg.TYPE_BYTE,
                value = 0
            }
        end
    end

    local ok = pcall(function() gg.setValues(editList) end)
    gg.clearResults()
    if ok then
        gg.alert("[OK] Berhasil mengubah " .. #startAddrs .. " entri '" .. oldStr .. "' menjadi '" .. newStr .. "'!")
    else
        gg.alert("[X] Gagal menulis string baru ke memory!")
    end
    menuUtama()
end

function menuCustomInjectSkill()
    gg.setVisible(false)
    local p = gg.prompt({"Masukkan Nama Skill Asal yang ingin dicari:"}, {""}, {"text"})
    if not p or p[1] == "" then return charMenu() end

    local targetSearch = tostring(p[1]):gsub("^%s*(.-)%s*$", "%1")
    local hexBytes = {}
    for i = 1, #targetSearch do
        hexBytes[#hexBytes + 1] = string.format("%02X", string.byte(targetSearch, i))
    end
    hexBytes[#hexBytes + 1] = "00"

    gg.clearResults()
    gg.setRanges(MEMORY_RANGE or gg.REGION_C_ALLOC)
    gg.searchNumber("h " .. table.concat(hexBytes, " "), gg.TYPE_BYTE)
    local count = gg.getResultCount()

    if count == 0 then
        gg.clearResults()
        gg.alert("[X] Skill '" .. targetSearch .. "' tidak ditemukan!")
        return charMenu()
    end

    local res = gg.getResults(count)
    local byteMap = {}
    for _, v in ipairs(res) do byteMap[v.address] = true end

    local startAddrs = {}
    for _, v in ipairs(res) do
        local match = true
        for i = 0, #targetSearch do
            if not byteMap[v.address + i] then match = false break end
        end
        if match then table.insert(startAddrs, v.address) end
    end

    local pick = gg.choice(allNormalSkills, nil, "Ganti '" .. targetSearch .. "' menjadi:")
    if not pick then gg.clearResults() return charMenu() end

    local hexBaru = allNormalHex[pick]
    local urutan = hexToDecimalTable(hexBaru)

    local editList = {}
    for _, baseAddr in ipairs(startAddrs) do
        for j = 1, #urutan do
            editList[#editList + 1] = {
                address = baseAddr + (j - 1),
                flags = gg.TYPE_BYTE,
                value = urutan[j]
            }
        end
    end

    local ok = pcall(function() gg.setValues(editList) end)
    gg.clearResults()
    if ok then
        gg.alert("[OK] Custom Inject Skill '" .. allNormalSkills[pick] .. "' selesai!")
    else
        gg.alert("[X] Gagal melakukan inject skill!")
    end
    charMenu()
end

function menuInjectAllRandom()
    gg.setVisible(false)
    local sortedIds = {}
    for id, _ in pairs(characterList) do
        table.insert(sortedIds, id)
    end
    table.sort(sortedIds)

    local menuItems = {}
    for _, id in ipairs(sortedIds) do
        table.insert(menuItems, "[" .. id .. "] " .. characterList[id])
    end

    local pick = gg.choice(menuItems, nil, "1x INJECT ALL - Pilih Karakter Target:")
    if not pick then return charMenu() end

    local targetCharId = tonumber(sortedIds[pick])
    local targetName = characterList[targetCharId]

    local baseTargets = {1, 2, 3, 10, 30, 31, 39, 40, 44, 50, 65, 95, 96, 158, 159, 160, 161}
    local totalModified = 0

    gg.toast("Menjalankan 1x Inject All ke " .. targetName .. "...")
    gg.setRanges(MEMORY_RANGE or gg.REGION_C_ALLOC)

    for _, oldId in ipairs(baseTargets) do
        if oldId ~= targetCharId then
            gg.clearResults()
            gg.searchNumber(tostring(oldId), gg.TYPE_DOUBLE)
            local res = gg.getResults(50000)
            if #res > 0 then
                local editList = {}
                for _, v in ipairs(res) do
                    if v.address and v.address ~= 0 then
                        editList[#editList + 1] = {address = v.address, flags = gg.TYPE_DOUBLE, value = targetCharId}
                    end
                end
                if pcall(function() gg.setValues(editList) end) then
                    totalModified = totalModified + #editList
                end
            end
        end
    end

    gg.clearResults()
    gg.alert("[OK] 1x Inject All Selesai!\nTarget: " .. targetName .. "\nTotal data diubah: " .. totalModified)
    charMenu()
end

function charMenu()
    gg.setVisible(false)
    local m = gg.choice({
        "  ▸  Edit Character (Manual ID)",
        "  ▸  Quick Scan Character (List)",
        "  ▸  1x Inject All Character",
        "  ▸  Custom Inject Skill",
        "  ▸  Kembali"
    }, nil, "CHARACTER MENU - ANTRAXIA")

    if m == 1 then menuEditCharacter()
    elseif m == 2 then quickScanChar()
    elseif m == 3 then menuInjectAllRandom()
    elseif m == 4 then menuCustomInjectSkill()
    elseif m == 5 then menuUtama()
    else return end
end

-- ========================================================
-- MENU UTAMA ANTRAXIA FULL ACCESS
-- ========================================================
function menuUtama()
    gg.setVisible(false)
    local header = "╔══ ANTRAXIA CORE [v1.1 FULL ACCESS] ══╗\n" ..
                   "  User   : " .. tostring(USER_NAME) .. "\n" ..
                   "  Memory : " .. tostring(MEMORY_NAME)

    local menu = gg.choice({
        "  ▸  Character Menu",
        "  ▸  Edit Character V2 (String)",
        "  ▸  Mastery Menu",
        "  ▸  Config Skill All Character",
        "  ▸  Favorite Skill Menu",
        "  ▸  Gameplay Menu",
        "  ▸  Volleyball Skin",
        "  ▸  Background In Game",
        "  ▸  UID Menu",
        "  ▸  Game Maker Tools (Show FPS)",
        "  ▸  Ganti Memory (" .. tostring(MEMORY_NAME) .. ")",
        "  ▸  Keluar Script"
    }, nil, header)

    if menu == 1 then charMenu()
    elseif menu == 2 then menuEditCharV2()
    elseif menu == 3 then masteryMenu()
    elseif menu == 4 then menuPilihKarakter()
    elseif menu == 5 then menuFavoriteSkill()
    elseif menu == 6 then gameplayMenu()
    elseif menu == 7 then menuVolleyballSkin()
    elseif menu == 8 then menuBackgroundSkin()
    elseif menu == 9 then menuUID()
    elseif menu == 10 then showFpsMode()
    elseif menu == 11 then pilihMemory()
    elseif menu == 12 then goodbye()
    else return end
end

-- ========================================================
-- EKSEKUSI AWAL SCRIPT
-- ========================================================
gg.clearResults()
loadFavorite()

gg.toast("Menjalankan Bypass Keamanan...")
local bp1 = bypass()
local bp2 = bypass2()

if bp1 or bp2 then
    gg.toast("[OK] Bypass Berhasil!")
else
    gg.toast("[!] Bypass dilewati / sudah aktif.")
end

pilihMemory()

while true do
    if gg.isVisible() then
        gg.setVisible(false)
        menuUtama()
    end
    gg.sleep(100)
end
