-- ==========================================
-- INISIALISASI GLOBAL & VARIABEL STATE
-- ==========================================
MEMORY_RANGE = nil
MEMORY_NAME = nil
USER_NAME = "Antraxia"

local dummyActive = false
local dummyAddresses = {}
local fastWinActive = false
local fastWinAddresses = {}
local editSkillHistory = {}

-- State untuk Edit Score
local savedTeamScoreAddress = nil
local savedOpponentScoreAddress = nil
local scoreSearchDone = { team = false, opponent = false }
local scoreEditInfoShown = false

-- Fungsi pembantu pesan gagal untuk Menu UID
local function showFeatureFailure(featureName)
    gg.alert("❌ Gagal menjalankan fitur " .. tostring(featureName) .. "!\nPastikan nilai/UID sesuai dan berada di memory yang benar.")
end

-- Konversi string Hex menjadi tabel angka desimal
local function hexToDecimalTable(hexString)
    local decTable = {}
    hexString = hexString:gsub("%s+", " ")
    for hexByte in hexString:gmatch("%S+") do
        table.insert(decTable, tonumber(hexByte, 16))
    end
    return decTable
end

-- ==========================================
-- DATABASE LIST SKILL (GLOBAL)
-- ==========================================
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

-- ==========================================
-- FUNGSI BYPASS & STARTUP
-- ==========================================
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

function loadingAnimasi()
    gg.setVisible(false)
    local frames = {"[ ■      ]", "[ ■■     ]", "[ ■■■    ]", "[ ■■■■   ]", "[ ■■■■■  ]", "[ ■■■■■■ ]", "[ ■■■■■■■]"}
    local text = "Memuat Sistem Script..."
    for i = 1, #frames do
        gg.toast(text .. "\n" .. frames[i])
        gg.sleep(200)
    end
end

function welcome()
    gg.setVisible(false)
    bypass()
    bypass2()
    loadingAnimasi()
    
    local teks = "====================================\n" ..
                 "        ANTRAXIA SCRIPT v2.1\n" ..
                 "====================================\n" ..
                 " User   : " .. tostring(USER_NAME) .. "\n" ..
                 " Status : FULL ACCESS\n" ..
                 "------------------------------------\n" ..
                 " Selamat datang di Script By Antraxia!\n" ..
                 " Enjoy The Game.\n" ..
                 "===================================="
                 
    gg.alert(teks)
    pilihMemory()
end

function goodbye()
    gg.setVisible(false)
    gg.alert("====================================\n        ANTRAXIA SCRIPT v2.1\n====================================\n Terima kasih sudah menggunakan\n script ini. Sampai jumpa!")
    os.exit()
end

function pilihMemory()
    gg.setVisible(false)
    local mem = gg.choice({"Ca (C++ alloc)", "Other", "Exit"}, nil, "Pilih Memory - Antraxia Script")

    if mem == 1 then
        MEMORY_RANGE = gg.REGION_C_ALLOC
        gg.setRanges(gg.REGION_C_ALLOC)
        MEMORY_NAME = "Ca"
        gg.alert("Memory berhasil diubah ke Ca")
        menuUtama()
    elseif mem == 2 then
        MEMORY_RANGE = gg.REGION_OTHER
        gg.setRanges(gg.REGION_OTHER)
        MEMORY_NAME = "Other"
        gg.alert("Memory berhasil diubah ke Other")
        menuUtama()
    elseif mem == 3 then
        goodbye()
    else
        return
    end
end

-- ==========================================
-- FITUR GAMEPLAY (AUTO WIN, DUMMY, FAST WIN)
-- ==========================================
function autoWin()
    gg.setRanges(gg.REGION_CODE_APP)
    gg.clearResults()
    gg.searchNumber("hAA BF EE 0C 94 A0 1E 00 36", gg.TYPE_BYTE)
    gg.refineNumber("54", gg.TYPE_BYTE)

    local r = gg.getResults(10)
    if r ~= nil and #r > 0 then
        for i = 1, #r do
            r[i].value = "53"
            r[i].freeze = false
        end
        gg.setValues(r)
        gg.toast("✅ Auto Win Aktif!")
    else
        gg.alert("❌ Auto Win Gagal!\nPola Hex ARM64 tidak ditemukan di versi game ini.\n\nGunakan 'Fast Win' atau 'Edit Score' sebagai gantinya.")
    end
    
    gg.clearResults()
    if MEMORY_RANGE ~= nil then
        gg.setRanges(MEMORY_RANGE)
    end
    gameplayMenu()
end

function dummyEnemy()
    gg.setVisible(false)
    
    if dummyActive then
        if not dummyAddresses or #dummyAddresses == 0 then
            dummyActive = false
            gg.toast("Gagal restore: Data kosong")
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
            gg.alert("Dummy dimatikan, klik lagi untuk mengaktifkan")
        else
            gg.toast("Gagal mematikan Dummy")
        end
        if MEMORY_RANGE ~= nil then gg.setRanges(MEMORY_RANGE) end
        gameplayMenu()
        return ok
    end

    gg.setRanges(gg.REGION_CODE_APP)
    gg.toast("Search Dummy Enemy...")
    gg.clearResults()
    
    gg.searchNumber("335544379", gg.TYPE_DWORD)
    local hasil1 = gg.getResults(100000)
    
    if #hasil1 == 0 then 
        gg.toast("Dummy gagal: Search 1 kosong")
        if MEMORY_RANGE ~= nil then gg.setRanges(MEMORY_RANGE) end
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
        gg.toast("Dummy gagal: Refine kosong")
        if MEMORY_RANGE ~= nil then gg.setRanges(MEMORY_RANGE) end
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
    
    if #listEdit == 0 then 
        gg.toast("Dummy gagal: Tidak ada address valid")
        if MEMORY_RANGE ~= nil then gg.setRanges(MEMORY_RANGE) end
        gameplayMenu()
        return false 
    end

    local ok = pcall(function() gg.setValues(listEdit) end)
    gg.clearResults()
    if MEMORY_RANGE ~= nil then gg.setRanges(MEMORY_RANGE) end
    
    if not ok then
        dummyAddresses = {}
        gg.toast("Dummy gagal: Gagal setValues")
        gameplayMenu()
        return false
    end
    
    dummyActive = true
    gg.alert("Dummy Aktif ✅")
    gameplayMenu()
    return true
end

function fastWin()
    gg.setVisible(false)
    
    if fastWinActive then
        if not fastWinAddresses or #fastWinAddresses == 0 then
            fastWinActive = false
            gg.toast("Gagal restore Fast Win: Data kosong")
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
            gg.alert("Fast Win dimatikan (OFF)")
        else
            gg.toast("Gagal mematikan Fast Win")
        end
        gameplayMenu()
        return ok
    end

    gg.clearResults()
    local targetRange = (MEMORY_RANGE or gg.REGION_C_ALLOC) | gg.REGION_ANONYMOUS
    gg.setRanges(targetRange)
    
    gg.toast("Search Fast Win...")
    gg.searchNumber("1573.12", gg.TYPE_DOUBLE)
    local hasil1573 = gg.getResults(100000)

    if #hasil1573 == 0 then
        gg.clearResults()
        gg.alert("📄 not found ❎\n─────────────────\nFast Win value 1573.12 tidak ditemukan!!\nPastikan sudah di dalam Match atau ganti Memory (Ca / Other).\n─────────────────")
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
        gg.toast("Fast Win gagal: Gagal setValues")
        gameplayMenu()
        return false
    end

    fastWinActive = true
    gg.alert("✅ FAST WIN ON")
    gameplayMenu()
    return true
end

-- ==========================================
-- FITUR EDIT SCORE (MENANG INSTAN VIA POIN)
-- ==========================================
local function searchScoreCommonBase()
    gg.clearResults()
    local searchRange = (MEMORY_RANGE or gg.REGION_C_ALLOC) | gg.REGION_ANONYMOUS
    gg.setRanges(searchRange)
    gg.toast("Mencari base skor...")
    gg.searchNumber("91", gg.TYPE_DOUBLE)

    local count = gg.getResultCount()
    if count == 0 then
        gg.clearResults()
        return nil
    end

    local results = gg.getResults(count)
    local offsetResults = {}
    for i, r in ipairs(results) do
        offsetResults[i] = { address = r.address - 0x10, flags = gg.TYPE_DOUBLE }
    end

    gg.loadResults(offsetResults)
    gg.refineNumber("115", gg.TYPE_DOUBLE)

    local refinedCount = gg.getResultCount()
    if refinedCount == 0 then
        gg.clearResults()
        return nil
    end

    local refinedResults = gg.getResults(refinedCount)
    return refinedResults[refinedCount].address
end

local function editScoreSearch(kind)
    if scoreSearchDone[kind] then
        gg.alert("⚠️ Pencarian skor " .. kind .. " sudah dilakukan di match ini!")
        return false
    end

    gg.clearResults()
    local baseAddress = searchScoreCommonBase()
    if baseAddress == nil then
        gg.alert("❌ Base address skor tidak ditemukan!\nPastikan minimal salah satu tim sudah cetak 1 poin.")
        return false
    end

    local offset = (kind == "team") and -0x250 or -0x260
    if kind == "team" then
        savedTeamScoreAddress = baseAddress + offset
    else
        savedOpponentScoreAddress = baseAddress + offset
    end

    scoreSearchDone[kind] = true
    gg.clearResults()
    gg.alert("✅ Alamat Skor ditemukan! Silakan pilih skor tujuan.")
    return true
end

local function editScoreSet(kind, value)
    local address = (kind == "team") and savedTeamScoreAddress or savedOpponentScoreAddress
    if address == nil then
        gg.alert("❌ Pilih 'Search Skor' terlebih dahulu!")
        return false
    end

    local n = tonumber(value)
    if n == nil then return false end

    local ok = pcall(function() gg.setValues({{address = address, flags = gg.TYPE_DOUBLE, value = n}}) end)
    gg.clearResults()
    if ok then
        gg.toast("✅ Skor diubah ke " .. tostring(n))
        return true
    else
        gg.alert("❌ Gagal mengubah skor!")
        return false
    end
end

function EditScoreMenu()
    if not scoreEditInfoShown then
        gg.alert("ℹ️ Cara Pakai Edit Score:\n1. Mainkan match sampai salah satu tim mencetak minimal 1 poin.\n2. Tekan tombol TIMEOUT di pojok kanan atas.\n3. Klik 'Search Skor', lalu ubah ke 11 / 14 / Custom.")
        scoreEditInfoShown = true
    end

    while true do
        local c = gg.choice({
            "    ▸  Skor Team (Kita)",
            "    ▸  Skor Lawan (Opponent)",
            "    ▸  Reset Pencarian Skor (Match Baru)",
            "    ▸  Kembali"
        }, nil, "📊 EDIT SCORE")

        if not c or c == 4 then return gameplayMenu() end
        if c == 3 then
            savedTeamScoreAddress = nil
            savedOpponentScoreAddress = nil
            scoreSearchDone = { team = false, opponent = false }
            gg.toast("🔄 Cache alamat skor di-reset!")
        elseif c == 1 then
            local m = gg.choice({"Search Skor Team", "Set ke 4", "Set ke 7", "Set ke 11", "Set ke 14", "Custom Skor", "Kembali"}, nil, "SKOR TEAM")
            if m == 1 then editScoreSearch("team")
            elseif m == 2 then editScoreSet("team", 4)
            elseif m == 3 then editScoreSet("team", 7)
            elseif m == 4 then editScoreSet("team", 11)
            elseif m == 5 then editScoreSet("team", 14)
            elseif m == 6 then
                local p = gg.prompt({"Masukkan Skor Team:"}, {14}, {"number"})
                if p then editScoreSet("team", p[1]) end
            end
        elseif c == 2 then
            local m = gg.choice({"Search Skor Lawan", "Set ke 0", "Custom Skor", "Kembali"}, nil, "SKOR LAWAN")
            if m == 1 then editScoreSearch("opponent")
            elseif m == 2 then editScoreSet("opponent", 0)
            elseif m == 3 then
                local p = gg.prompt({"Masukkan Skor Lawan:"}, {0}, {"number"})
                if p then editScoreSet("opponent", p[1]) end
            end
        end
    end
end

-- ==========================================
-- FITUR EDIT SKILL (REPLACE & RESTORE)
-- ==========================================
function menuEditSkill()
    gg.setVisible(false)
    local m = gg.choice({
        "🔄 Ganti Skill (Skill Replacer)",
        "🛠️ Restore Skill ke Asli",
        "Kembali"
    }, nil, "⚡ SKILL MODIFIER - " .. tostring(MEMORY_NAME))

    if not m or m == 3 then return menuUtama() end

    if m == 1 then
        local srcIdx = gg.choice(allNormalSkills, nil, "1. Pilih Skill ASAL yang terpasang:")
        if not srcIdx then return menuEditSkill() end

        local dstIdx = gg.choice(allNormalSkills, nil, "2. Ubah " .. allNormalSkills[srcIdx] .. " menjadi:")
        if not dstIdx then return menuEditSkill() end

        local srcHex = "h" .. allNormalHex[srcIdx]
        local dstBytes = hexToDecimalTable(allNormalHex[dstIdx])

        gg.clearResults()
        gg.setRanges(MEMORY_RANGE)
        gg.toast("Mencari skill " .. allNormalSkills[srcIdx] .. "...")
        gg.searchNumber(srcHex, gg.TYPE_BYTE)
        local res = gg.getResults(100)

        if #res == 0 then
            gg.alert("❌ Skill " .. allNormalSkills[srcIdx] .. " tidak ditemukan di memory " .. tostring(MEMORY_NAME) .. "!")
            return menuEditSkill()
        end

        local startAddrs = {}
        local firstByte = tonumber(allNormalHex[srcIdx]:sub(1, 2), 16)
        for _, v in ipairs(res) do
            if (v.value & 0xFF) == firstByte then
                table.insert(startAddrs, v.address)
            end
        end

        local backupList = {}
        for _, addr in ipairs(startAddrs) do
            local readReq = {}
            for j = 0, 39 do
                readReq[#readReq + 1] = {address = addr + j, flags = gg.TYPE_BYTE}
            end
            local orig = gg.getValues(readReq)
            table.insert(backupList, orig)
        end

        table.insert(editSkillHistory, {
            oldName = allNormalSkills[srcIdx],
            newName = allNormalSkills[dstIdx],
            backups = backupList
        })

        local editList = {}
        for _, addr in ipairs(startAddrs) do
            for j = 1, #dstBytes do
                editList[#editList + 1] = {
                    address = addr + (j - 1),
                    flags = gg.TYPE_BYTE,
                    value = dstBytes[j]
                }
            end
        end

        local ok = pcall(function() gg.setValues(editList) end)
        gg.clearResults()

        if ok then
            gg.alert("✅ Berhasil mengubah:\n" .. allNormalSkills[srcIdx] .. " ➔ " .. allNormalSkills[dstIdx])
        else
            gg.alert("❌ Gagal menimpa memory skill!")
        end
        menuEditSkill()

    elseif m == 2 then
        if #editSkillHistory == 0 then
            gg.alert("❌ Belum ada riwayat edit skill.")
            return menuEditSkill()
        end

        local histMenu = {}
        for i, item in ipairs(editSkillHistory) do
            histMenu[i] = item.oldName .. " ➔ " .. item.newName
        end
        histMenu[#histMenu + 1] = "Restore Semua"

        local pick = gg.choice(histMenu, nil, "Pilih Skill yang mau dikembalikan:")
        if not pick then return menuEditSkill() end

        local restoreList = {}
        if pick == #histMenu then
            for _, item in ipairs(editSkillHistory) do
                for _, grp in ipairs(item.backups) do
                    for _, b in ipairs(grp) do
                        restoreList[#restoreList + 1] = {address = b.address, flags = gg.TYPE_BYTE, value = b.value}
                    end
                end
            end
            editSkillHistory = {}
        else
            local item = editSkillHistory[pick]
            for _, grp in ipairs(item.backups) do
                for _, b in ipairs(grp) do
                    restoreList[#restoreList + 1] = {address = b.address, flags = gg.TYPE_BYTE, value = b.value}
                end
            end
            table.remove(editSkillHistory, pick)
        end

        pcall(function() gg.setValues(restoreList) end)
        gg.alert("✅ Skill berhasil dikembalikan ke semula!")
        menuEditSkill()
    end
end

-- ==========================================
-- FITUR CHARACTER SCANNER & STATS EDITOR
-- ==========================================
function menuEditCharacter()
    gg.setVisible(false)
    local inputCount = gg.prompt({"Masukkan jumlah slot karakter yang dicek:"}, {"69"}, {"number"})
    if not inputCount or not inputCount[1] then return menuUtama() end
    
    local charCount = tonumber(inputCount[1])
    if not charCount or charCount <= 0 then
        gg.alert("Jumlah tidak valid!")
        return menuUtama()
    end

    gg.clearResults()
    gg.setRanges(MEMORY_RANGE)
    gg.toast("Mencari base address karakter...")

    gg.searchNumber("206398", gg.TYPE_DOUBLE)
    local res1 = gg.getResults(100000)
    if #res1 == 0 then
        gg.alert("❌ Gagal: Base address karakter tidak ditemukan!")
        return menuUtama()
    end

    local shiftedResults = {}
    for _, v in ipairs(res1) do
        shiftedResults[#shiftedResults + 1] = {address = v.address - 0x10, flags = gg.TYPE_DOUBLE}
    end
    
    gg.clearResults()
    gg.loadResults(shiftedResults)
    gg.refineNumber("226618", gg.TYPE_DOUBLE)
    local res2 = gg.getResults(100000)
    if #res2 == 0 then
        gg.alert("❌ Gagal: Refine karakter gagal!")
        return menuUtama()
    end

    local finalBase = res2[1].address - 0x1B0
    local scanList = {}
    for i = 0, charCount - 1 do
        scanList[#scanList + 1] = {address = finalBase - (i * 0x150), flags = gg.TYPE_DOUBLE}
    end

    gg.loadResults(scanList)
    local values = gg.getValues(scanList)
    
    local charMenuList = {}
    local charAddrMap = {}

    for _, v in ipairs(values) do
        local id = tonumber(v.value)
        local name = characterList[id] or ("Unknown ID: " .. tostring(id))
        charMenuList[#charMenuList + 1] = "[" .. tostring(id) .. "] " .. name
        charAddrMap[#charAddrMap + 1] = v.address
    end

    local choices = gg.multiChoice(charMenuList, nil, "Pilih Karakter yang mau diedit:")
    if not choices then return menuUtama() end

    local selectedIndices = {}
    for i = 1, #charMenuList do
        if choices[i] then table.insert(selectedIndices, i) end
    end

    if #selectedIndices == 0 then
        gg.alert("Tidak ada karakter yang dipilih!")
        return menuEditCharacter()
    end

    local editMode = gg.choice({"Edit Stats Saja", "Ganti ID Karakter + Stats", "Kembali"}, nil, "Pilih Mode Edit:")
    if not editMode or editMode == 3 then return menuEditCharacter() end

    local newCharId = nil
    if editMode == 2 then
        local sortedIds = {}
        for id, _ in pairs(characterList) do table.insert(sortedIds, id) end
        table.sort(sortedIds)

        local targetNames = {}
        for _, id in ipairs(sortedIds) do
            table.insert(targetNames, "[" .. id .. "] " .. characterList[id])
        end

        local pickTarget = gg.choice(targetNames, nil, "Ubah Karakter Terpilih Menjadi:")
        if not pickTarget then return menuEditCharacter() end
        newCharId = sortedIds[pickTarget]
    end

    local pStats = gg.prompt(
        {"Attack:", "Defense:", "Speed:", "Jump:", "Ascension:"},
        {"200", "300", "50", "200", "5"},
        {"number", "number", "number", "number", "number"}
    )
    if not pStats then return menuEditCharacter() end

    local editList = {}
    for _, idx in ipairs(selectedIndices) do
        local addr = charAddrMap[idx]
        if newCharId then
            editList[#editList + 1] = {address = addr, flags = gg.TYPE_DOUBLE, value = newCharId}
        end
        editList[#editList + 1] = {address = addr + 0x80, flags = gg.TYPE_DOUBLE, value = tonumber(pStats[1]) or 200}
        editList[#editList + 1] = {address = addr + 0x70, flags = gg.TYPE_DOUBLE, value = tonumber(pStats[2]) or 300}
        editList[#editList + 1] = {address = addr + 0x30, flags = gg.TYPE_DOUBLE, value = tonumber(pStats[3]) or 50}
        editList[#editList + 1] = {address = addr + 0xB0, flags = gg.TYPE_DOUBLE, value = tonumber(pStats[4]) or 200}
        editList[#editList + 1] = {address = addr - 0x20, flags = gg.TYPE_DOUBLE, value = tonumber(pStats[5]) or 5}
    end

    local ok = pcall(function() gg.setValues(editList) end)
    gg.clearResults()

    if ok then
        gg.alert("✅ Berhasil mengedit " .. #selectedIndices .. " karakter!")
    else
        gg.alert("❌ Gagal menerapkan perubahan karakter!")
    end
    menuUtama()
end

-- ==========================================
-- UID MENU
-- ==========================================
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
  gg.alert("⚠️ peringatan\n─────────────────\nharus pencet spasi dulu saat tempel uid nya\njadi pencet spasi terus baru tempel uid nya\n─────────────────\n\n⚠️warning\n─────────────────\nYou have to press the space bar first when pasting the UID\nSo press the space bar and then enter the UID.\n─────────────────")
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
  local copied = gg.prompt({"📋 Salin UID kamu / Copy your UID\n⚠️ Tekan SPASI dulu, lalu tempel / Press SPACE first, then paste"}, {" "}, {"text"})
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
  local newUID = gg.prompt({"Masukkan UID baru / Enter new UID"}, {"ANTRAXIA"}, {"text"})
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
  gg.toast("📄 success/done ✅")
  gg.alert(" UID berhasil di ubah ✅ ")
end

local function uidHide()
  local copied = gg.prompt({"📋 Salin UID kamu / Copy your UID\n⚠️ Tekan SPASI dulu, lalu tempel / Press SPACE first, then paste"}, {" "}, {"text"})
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
  gg.toast("success/done ✅")
  gg.alert(" Hide UID Done ✅")
end

function menuUID()
  while true do
    local m = gg.choice({
      " Custom UID ",
      " Hide UID ",
      " Kembali "
    }, nil, "🆔 UID MENU")
    if m == nil or m == 3 then return menuUtama() end
    if m == 1 then uidCustom() elseif m == 2 then uidHide() end
  end
end

-- ==========================================
-- GAMEPLAY MENU & MENU UTAMA (UI NAVIGATION)
-- ==========================================
function gameplayMenu()
    gg.setVisible(false)
    local labelDummy = "Dummy Enemy [" .. (dummyActive and "ON" or "OFF") .. "]"
    local labelFastWin = "Fast Win [" .. (fastWinActive and "ON" or "OFF") .. "]"

    local menu = gg.choice({
        "    ▸  " .. labelDummy,
        "    ▸  " .. labelFastWin,
        "    ▸  📊 Edit Score (Menang Instan via Poin)",
        "    ▸  ⚡ Auto Win (Hex Patch)",
        "    ▸  Kembali"
    }, nil, "🎮 GAMEPLAY MENU - " .. tostring(MEMORY_NAME))

    if menu == 1 then dummyEnemy()
    elseif menu == 2 then fastWin()
    elseif menu == 3 then EditScoreMenu()
    elseif menu == 4 then autoWin()
    elseif menu == 5 then menuUtama()
    else return end
end

function menuUtama()
    gg.setVisible(false)
    local menuTitle = "Antraxia Script [" .. tostring(USER_NAME) .. "] - Mem: " .. tostring(MEMORY_NAME)

    local menu = gg.choice({
        "    ▸  🎮 Gameplay Menu (Dummy / Fast Win / Edit Score)",
        "    ▸  👤 Edit Character & Stats",
        "    ▸  ⚡ Edit Skill (Ganti & Restore Skill)",
        "    ▸  🆔 Menu UID (Custom & Hide UID)",
        "    ▸  ⚙️ Ganti Memory (" .. tostring(MEMORY_NAME) .. ")",
        "    ▸  ❌ Exit"
    }, nil, menuTitle)

    if menu == nil then
        return
    elseif menu == 1 then
        gameplayMenu()
    elseif menu == 2 then
        menuEditCharacter()
    elseif menu == 3 then
        menuEditSkill()
    elseif menu == 4 then
        menuUID()
    elseif menu == 5 then
        pilihMemory()
    elseif menu == 6 then
        gg.clearResults()
        goodbye()
    end
end

-- ==========================================
-- EKSEKUSI AWAL & LOOP FLOATING ICON GG
-- ==========================================
welcome()

while true do
    if gg.isVisible() then
        gg.setVisible(false)
        if MEMORY_NAME == nil then
            pilihMemory()
        else
            menuUtama()
        end
    end
    gg.sleep(100)
end
