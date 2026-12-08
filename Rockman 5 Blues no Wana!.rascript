// Rockman 5: Blues no Wana!?
// #ID = 3784

// Game Serial

function Game_Serial() => dword(0x010012)

// Settings

function SET_Difficulty() => byte(0x05832C)
function SET_GameSpeed() => byte(0x05832E)
function SET_MaxLivesCount() => byte(0x058340)

// Game States

function CurrentStage() => byte(0x20025E)

stages = {
    "Gravity Man": 0,
    "Wave Man": 1,
    "Stone Man": 2,
    "Gyro Man": 3,
    "Star Man": 4,
    "Charge Man": 5,
    "Napalm Man": 6,
    "Crystal Man": 7,
    "Proto Man #1": 8,
    "Proto Man #2": 9,
    "Proto Man #3": 10,
    "Proto Man #4": 11,
    "Dr. Wily #1": 12,
    "Dr. Wily #2": 13,
    "Dr. Wily #3": 14,
    "Dr. Wily #4": 15,
    "Menus": 16
}


function CurrentStageAlt() => byte(0x0FB5CE)
function CurrentMission() => byte(0x057152)
function CurrentBgm() => byte(0x0FB60C)
function CurrentBgmAlt() => tbyte(0x0572E8)
function CurrentBoss() => byte(0x20025f)

function StageScreenId() => byte(0x056FC6)
function DemoModeCheckBit2() => bit2(0x05A1F6)
function DemoModeCheck() => byte(0x05A1F6)

// Timers

function GameTimerMinutes() => byte(0x057150)
function GameTimerSeconds() => byte(0x057156)
function GameTimerCentiseconds() => byte(0x057170)

function GameTimerFrames() {
    return (
        GameTimerCentiseconds() + (GameTimerSeconds()*60) + (GameTimerMinutes()*3600)
    )
}

function M1_BestTime() => tbyte(0x05831c)
function M2_BestTime() => tbyte(0x058320)
function M3_BestTime() => tbyte(0x058324)
function M4_BestTime() => tbyte(0x058328)

// Game Menus

function BossHp() => byte(0x05A640)
function ModeMenuIndicator() => byte(0x056FB8)
function MainMenuCompleteWorks() => byte(0x057084)

function EddieItemFlag() => byte(0x200295)
function BeatLettersObtainedFlags() => bitcount(0x2002A5)
function RobotMastersBeatenFlags() => bitcount(0x2002A6)
function FortressStagesBeatenFlags() => bitcount(0x2002A7)
function BossRushBeatenFlags() => bitcount(0x2002A3)

function SaveFileIndicator() => byte(0x0FC4BC)
function SaveFileNumber() => byte(0x0FDB18)

function SpriteTable() => byte(0x05A4F0)

// Player

function MM_InvincibilityTimer() => byte(0x05A7A0)
function MM_Hp() => byte(0x2002E8)
function MM_ETanksCount() => byte(0x2002F5)
function MM_MTanksCount() => byte(0x2002F6)
function MM_LivesCount() => byte(0x2002F7)
function MM_XPosition() => byte(0x05A518)
function MM_YPosition() => byte(0x05A560)
function MM_GravityFlag() => byte(0x2002E7)
function MM_ActiveFlag() => byte(0x0FD7FC)
function MM_StateAnimation() => byte(0x05A740)
function MM_ThirdShotOnScreen() => byte(0x05A789)
function MM_SecondShotOnScreen() => byte(0x05A78A)
function MM_FirstShotOnScreen() => byte(0x05A78B)
function MM_AirborneFlag() => byte(0x200268)
function MM_HelmetFlag() => byte(0x07B6D4)
function MM_RushIndicator() => byte(0x05A78C)
function MM_CurrentWeapon() => byte(0x20026A)
function MM_ShotType() => byte(0x200293)

function WA_WaterWave() => byte(0x2002E9)
function WA_GyroAttack() => byte(0x2002EA)
function WA_CrystalEye() => byte(0x2002EB)
function WA_NapalmBomb() => byte(0x2002EC)
function WA_SuperArrow() => bit7(0x2002ED)
function WA_PowerStone() => byte(0x2002EE)
function WA_GravityHold() => byte(0x2002EF)
function WA_ChargeKick() => byte(0x2002F0)
function WA_StarCrash() => byte(0x2002F1)
function WA_RushCoil() => byte(0x2002F2)
function WA_RushJet() => byte(0x2002F3)
function WA_Beat() => byte(0x2002F4)

function PlayerInputActionFlags() => byte(0x057030)
function PlayerInputFlags() => byte(0x0570E0)
function PlayerInputFlagsAlt() => byte(0x0570E1)
function DeathFlag() => byte(0x0FB60D)
function PauseFlag() => byte(0x0FC4B8)

// Unlocks

function MainMenuUnlockFlags() => byte(0x058336)
function Chip_HyperJump() => bit0(0x057174)
function Chip_AutoCharge() => bit1(0x057174)
function Chip_EnergySaver() => bit2(0x057174)
function Chip_HyperShot() => bit3(0x057174)
function Chip_HyperChargeShot() => bit4(0x057174)
function Chip_PowerShot() => bit5(0x057174)
function Chip_HyperCharge() => bit6(0x057174)
function Chip_SpeedUp() => bit7(0x057174)
function MissionUnlockFlags() => byte(0x05833A)

// Arrays

DatabaseEntries = [
  0x58448, 0x58449, 0x5844a, 0x5844b, 0x5844c, 0x5844d, 0x5844e, 0x5844f,
  0x58450, 0x58451, 0x58453, 0x58454, 0x58455, 0x58456, 0x58457, 0x58458,
  0x5845a, 0x5845c, 0x5845d, 0x5845e, 0x5845f, 0x58460, 0x58461, 0x58462,
  0x58463, 0x58464, 0x58465, 0x58466, 0x58467, 0x58468, 0x58469, 0x5846a,
  0x5846b, 0x5846e, 0x5846f, 0x58470, 0x58472, 0x58473, 0x58474, 0x58475,
  0x58476, 0x58477, 0x58478, 0x58479, 0x5847a, 0x5847b, 0x5847c, 0x5847d,
  0x5847e, 0x5847f, 0x58480, 0x58481, 0x58482, 0x58483, 0x58484, 0x58485,
  0x58486, 0x58487, 0x58494, 0x58498, 0x584a1, 0x584a4, 0x584a5, 0x584a6,
  0x584a7, 0x584a8, 0x584a9, 0x584aa, 0x584ab, 0x584ac, 0x584ad, 0x584ae,
  0x584af, 0x584b0, 0x584b1, 0x584b2, 0x584b3, 0x584b4, 0x584c7, 0x58508,
  0x58518
]

GravityItems = [
    bit3(0x5a2e9), // 1-Up
]

WaveItems = [
    bit1(0x5a2e9), // 1-Up
]

StoneItems = [
    bit2(0x5a2f0), // 1-Up
    bit3(0x5a2f1), // E-Tank
]

GyroItems = [
    bit3(0x5a2ea), // 1-Up
]

NapalmItems = [
    bit7(0x5a2ec), // 1-Up
    bit6(0x5a2e9), // E-Tank
]

CrystalItems = [
    bit3(0x5a2ec), // E-Tank
]

ProtoTwoItems = [
    bit7(0x5a2ec), // E-Tank
    bit1(0x5a2ed), // 1-Up
]

ProtoThreeItems = [
    bit6(0x5a2ec), // 1-Up
    bit5(0x5a2ec), // E-Tank #1
    bit4(0x5a2ee), // E-Tank #2
]

WilyOneItems = [
    bit0(0x5a2e8), // E-Tank
]

WilyTwoItems = [
    bit7(0x5a2e8), // E-Tank
]

WilyThreeItems = [
    bit0(0x5a2e8), // E-Tank
]

// =========================================
//              Base Progression              
// =========================================

function Boss_Stage_Victory() {
    return (
            __ornext(CurrentBgmAlt() == 0x00bb53 || CurrentBgmAlt() == 0x0305a0) &&
            CurrentBgmAlt() != prev(CurrentBgmAlt())
    )
}


achievement("Gravity Man", "Defeat Gravity Man and complete his stage.", 4, type = "progression",
            trigger =   CurrentStage() == stages["Gravity Man"] &&
                        CurrentMission() == 0xff &&
                        Boss_Stage_Victory()
)

achievement("Wave Man", "Defeat Wave Man and complete his stage.", 4, type = "progression",
            trigger =   CurrentStage() == stages["Wave Man"] &&
                        CurrentMission() == 0xff &&
                        Boss_Stage_Victory()
)

achievement("Stone Man", "Defeat Stone Man and complete his stage.", 4, type = "progression",
            trigger =   CurrentStage() == stages["Stone Man"] &&
                        CurrentMission() == 0xff &&
                        Boss_Stage_Victory()
)

achievement("Gyro Man", "Defeat Gyro Man and complete his stage.", 4, type = "progression",
            trigger =   CurrentStage() == stages["Gyro Man"] &&
                        CurrentMission() == 0xff &&
                        Boss_Stage_Victory()
)

achievement("Star Man", "Defeat Star Man and complete his stage.", 4, type = "progression",
            trigger =   CurrentStage() == stages["Star Man"] &&
                        CurrentMission() == 0xff &&
                        Boss_Stage_Victory()
)

achievement("Charge Man", "Defeat Charge Man and complete his stage.", 4, type = "progression",
            trigger =   CurrentStage() == stages["Charge Man"] &&
                        CurrentMission() == 0xff &&
                        Boss_Stage_Victory()
)

achievement("Napalm Man", "Defeat Napalm Man and complete his stage.", 4, type = "progression",
            trigger =   CurrentStage() == stages["Napalm Man"] &&
                        CurrentMission() == 0xff &&
                        Boss_Stage_Victory()
)

achievement("Crystal Man", "Defeat Crystal Man and complete his stage.", 4, type = "progression",
            trigger =   CurrentStage() == stages["Crystal Man"] &&
                        CurrentMission() == 0xff &&
                        Boss_Stage_Victory()
)

achievement("Dark Man I", "Defeat Dark Man I and complete the stage.", 5, type = "progression",
            trigger =   CurrentStage() == stages["Proto Man #1"] &&
                        CurrentMission() == 0xff &&
                        Boss_Stage_Victory()
)

achievement("Dark Man II", "Defeat Dark Man II and complete the stage.", 5, type = "progression",
            trigger =   CurrentStage() == stages["Proto Man #2"] &&
                        CurrentMission() == 0xff &&
                        Boss_Stage_Victory()
)

achievement("Dark Man III", "Defeat Dark Man III and complete the stage.", 5, type = "progression",
            trigger =   CurrentStage() == stages["Proto Man #3"] &&
                        CurrentMission() == 0xff &&
                        Boss_Stage_Victory()
)

achievement("Dark Man IV", "Defeat Dark Man IV and complete the stage.", 5, type = "progression",
            trigger =   CurrentStage() == stages["Proto Man #4"] &&
                        CurrentMission() == 0xff &&
                        Boss_Stage_Victory()
)

achievement("Big Pets", "Defeat Big Pets and complete the stage.", 5, type = "progression",
            trigger =   CurrentStage() == stages["Dr. Wily #1"] &&
                        CurrentMission() == 0xff &&
                        Boss_Stage_Victory()
)

achievement("Circring Q9", "Defeat Circring Q9 and complete the stage.", 5, type = "progression",
            trigger =   CurrentStage() == stages["Dr. Wily #2"] &&
                        CurrentMission() == 0xff &&
                        Boss_Stage_Victory()
)

achievement("The Wily Press", "Defeat The Wily Press and complete the stage.", 10, type = "progression",
            trigger =   CurrentStage() == stages["Dr. Wily #3"] &&
                        CurrentMission() == 0xff &&
                        Boss_Stage_Victory()
)

achievement("Wily Capsule II", "Defeat Wily Capsule II and beat the game!", 10, type = "win_condition",
            trigger =   CurrentStage() == stages["Dr. Wily #4"] &&
                        CurrentBgm() == 0x18 && prev(CurrentBgm()) == 0xff &&
                        CurrentMission() == 0xff
)


// =========================================
//             Hard Difficulty              
// =========================================

achievement("Defying Gravity", "Defeat Gravity Man and complete his stage on hard difficulty.", 5,
            trigger =   CurrentStage() == stages["Gravity Man"] &&
                        CurrentMission() == 0xff &&
                        Boss_Stage_Victory() &&
                        SET_Difficulty() == 0x02
)

achievement("Making Waves", "Defeat Wave Man and complete his stage on hard difficulty.", 5,
            trigger =   CurrentStage() == stages["Wave Man"] &&
                        CurrentMission() == 0xff &&
                        Boss_Stage_Victory() &&
                        SET_Difficulty() == 0x02
)

achievement("Dust to Dust", "Defeat Stone Man and complete his stage on hard difficulty.", 5,
            trigger =   CurrentStage() == stages["Stone Man"] &&
                        CurrentMission() == 0xff &&
                        Boss_Stage_Victory() &&
                        SET_Difficulty() == 0x02
)

achievement("Completely Blown Away", "Defeat Gyro Man and complete his stage on hard difficulty.", 5,
            trigger =   CurrentStage() == stages["Gyro Man"] &&
                        CurrentMission() == 0xff &&
                        Boss_Stage_Victory() &&
                        SET_Difficulty() == 0x02
)

achievement("Took the Star Outta Star Man", "Defeat Star Man and complete his stage on hard difficulty.", 5,
            trigger =   CurrentStage() == stages["Star Man"] &&
                        CurrentMission() == 0xff &&
                        Boss_Stage_Victory() &&
                        SET_Difficulty() == 0x02
)

achievement("What a Train Wreck", "Defeat Charge Man and complete his stage on hard difficulty.", 5,
            trigger =   CurrentStage() == stages["Charge Man"] &&
                        CurrentMission() == 0xff &&
                        Boss_Stage_Victory() &&
                        SET_Difficulty() == 0x02
)

achievement("Explosive Exit", "Defeat Napalm Man and complete his stage on hard difficulty.", 5,
            trigger =   CurrentStage() == stages["Napalm Man"] &&
                        CurrentMission() == 0xff &&
                        Boss_Stage_Victory() &&
                        SET_Difficulty() == 0x02
)

achievement("Clear Cut Victory", "Defeat Crystal Man and complete his stage on hard difficulty.", 5,
            trigger =   CurrentStage() == stages["Crystal Man"] &&
                        CurrentMission() == 0xff &&
                        Boss_Stage_Victory() &&
                        SET_Difficulty() == 0x02
)

achievement("Experimental Prototype", "Defeat Dark Man I and complete the stage on hard difficulty.", 10,
            trigger =   CurrentStage() == stages["Proto Man #1"] &&
                        CurrentMission() == 0xff &&
                        Boss_Stage_Victory() &&
                        SET_Difficulty() == 0x02
)

achievement("Alpha Prototype", "Defeat Dark Man II and complete the stage on hard difficulty.", 10,
            trigger =   CurrentStage() == stages["Proto Man #2"] &&
                        CurrentMission() == 0xff &&
                        Boss_Stage_Victory() &&
                        SET_Difficulty() == 0x02
)

achievement("Beta Prototype", "Defeat Dark Man III and complete the stage on hard difficulty.", 10,
            trigger =   CurrentStage() == stages["Proto Man #3"] &&
                        CurrentMission() == 0xff &&
                        Boss_Stage_Victory() &&
                        SET_Difficulty() == 0x02
)

achievement("The Final Build", "Defeat Dark Man IV and complete the stage on hard difficulty.", 10,
            trigger =   CurrentStage() == stages["Proto Man #4"] &&
                        CurrentMission() == 0xff &&
                        Boss_Stage_Victory() &&
                        SET_Difficulty() == 0x02
)

achievement("Towering Tin Can", "Defeat Big Pets and complete the stage on hard difficulty.", 10,
            trigger =   CurrentStage() == stages["Dr. Wily #1"] &&
                        CurrentMission() == 0xff &&
                        Boss_Stage_Victory() &&
                        SET_Difficulty() == 0x02
)

achievement("The Weird Ring Thing", "Defeat Circring Q9 and complete the stage on hard difficulty.", 10,
            trigger =   CurrentStage() == stages["Dr. Wily #2"] &&
                        CurrentMission() == 0xff &&
                        Boss_Stage_Victory() &&
                        SET_Difficulty() == 0x02
)

achievement("Pressing Matters", "Defeat The Wily Press and complete the stage on hard difficulty.", 10,
            trigger =   CurrentStage() == stages["Dr. Wily #3"] &&
                        CurrentMission() == 0xff &&
                        Boss_Stage_Victory() &&
                        SET_Difficulty() == 0x02
)

achievement("The End of Dr. Wily, Once Again", "Defeat Wily Capsule II and beat the game on hard difficulty.", 25,
            trigger =   CurrentStage() == stages["Dr. Wily #4"] &&
                        CurrentBgm() == 0x18 && prev(CurrentBgm()) == 0xff &&
                        CurrentMission() == 0xff &&
                        SET_Difficulty() == 0x02
)

// =========================================
//               Collectibles              
// =========================================

achievement("Backup Plan: Gravity Man", "Obtain the 1-up in Gravity Man's stage.", 1,
            trigger =   unless(Game_Serial() != 0x53504c53) &&
                        never(CurrentStage() != stages["Gravity Man"] && CurrentStage() != stages["Menus"]) &&
                        measured(tally_of(GravityItems, length(GravityItems),item => once(item > prev(item))), 
                                 when=always_true())
)

achievement("Backup Plan: Wave Man", "Obtain the 1-up in Wave Man's stage.", 3,
            trigger =   unless(Game_Serial() != 0x53504c53) &&
                        never(CurrentStage() != stages["Wave Man"] && CurrentStage() != stages["Menus"]) &&
                        measured(tally_of(WaveItems, length(WaveItems),item => once(item > prev(item))), 
                                 when=always_true())
)

achievement("Backup Plan: Stone Man", "Obtain the E-Tank and 1-up in Stone Man's stage.", 3,
            trigger =   unless(Game_Serial() != 0x53504c53) &&
                        never(CurrentStage() != stages["Stone Man"] && CurrentStage() != stages["Menus"]) &&
                        measured(tally_of(StoneItems, length(StoneItems),item => once(item > prev(item))), 
                                 when=always_true())
)

achievement("Backup Plan: Gyro Man", "Obtain the 1-up in Gyro Man's stage.", 1,
            trigger =   unless(Game_Serial() != 0x53504c53) &&
                        never(CurrentStage() != stages["Gyro Man"] && CurrentStage() != stages["Menus"]) &&
                        measured(tally_of(GyroItems, length(GyroItems),item => once(item > prev(item))), 
                                 when=always_true())
)

achievement("Backup Plan: Napalm Man", "Obtain the 1-up and E-Tank in Napalm Man's stage.", 3,
            trigger =   unless(Game_Serial() != 0x53504c53) &&
                        never(CurrentStage() != stages["Napalm Man"] && CurrentStage() != stages["Menus"]) &&
                        measured(tally_of(NapalmItems, length(NapalmItems),item => once(item > prev(item))), 
                                 when=always_true())
)

achievement("Backup Plan: Crystal Man", "Obtain the E-Tank in Crystal Man's stage.", 1,
            trigger =   unless(Game_Serial() != 0x53504c53) &&
                        never(CurrentStage() != stages["Crystal Man"] && CurrentStage() != stages["Menus"]) &&
                        measured(tally_of(CrystalItems, length(CrystalItems),item => once(item > prev(item))), 
                                 when=always_true())
)

achievement("Backup Plan: Proto Castle II", "Obtain the E-Tank and 1-up in the second Proto Man Base stage.", 4,
            trigger =   unless(Game_Serial() != 0x53504c53) &&
                        never(CurrentStage() != stages["Proto Man #2"] && CurrentStage() != stages["Menus"]) &&
                        measured(tally_of(ProtoTwoItems, length(ProtoTwoItems),item => once(item > prev(item))), 
                                 when=always_true())
)

achievement("Backup Plan: Proto Castle III", "Obtain both E-Tanks and the 1-up in the third Proto Man Base stage.", 4,
            trigger =   unless(Game_Serial() != 0x53504c53) &&
                        never(CurrentStage() != stages["Proto Man #3"] && CurrentStage() != stages["Menus"]) &&
                        measured(tally_of(ProtoThreeItems, length(ProtoThreeItems),item => once(item > prev(item))), 
                                 when=always_true())
)

achievement("Backup Plan: Wily Castle I", "Obtain the E-Tank in the first Wily Castle stage.", 1,
            trigger =   unless(Game_Serial() != 0x53504c53) &&
                        never(CurrentStage() != stages["Dr. Wily #1"] && CurrentStage() != stages["Menus"]) &&
                        measured(tally_of(WilyOneItems, length(WilyOneItems),item => once(item > prev(item))), 
                                 when=always_true())
)

achievement("Backup Plan: Wily Castle II", "Obtain the E-Tank in the second Wily Castle stage.", 1,
            trigger =   unless(Game_Serial() != 0x53504c53) &&
                        never(CurrentStage() != stages["Dr. Wily #2"] && CurrentStage() != stages["Menus"]) &&
                        measured(tally_of(WilyTwoItems, length(WilyTwoItems),item => once(item > prev(item))), 
                                 when=always_true())
)

achievement("Backup Plan: Wily Castle III", "Obtain the E-Tank in the third Wily Castle stage.", 1,
            trigger =   unless(Game_Serial() != 0x53504c53) &&
                        never(CurrentStage() != stages["Dr. Wily #3"] && CurrentStage() != stages["Menus"]) &&
                        measured(tally_of(WilyThreeItems, length(WilyThreeItems),item => once(item > prev(item))), 
                                 when=always_true())
)

achievement("High-Flyin' Buddy", "Collect all ROCKMAN V letters and find a new trustworthy friend!", 10,
            trigger =   unless(Game_Serial() != 0x53504c53) &&
                        BeatLettersObtainedFlags() == 0x8 && 
                        prev(BeatLettersObtainedFlags()) == 0x7
)


// =========================================
//         Damageless & Arrow Shot              
// =========================================

achievement("This Challenge Had Weight", "Defeat Gravity Man without taking damage.", 5,
            trigger =   CurrentBoss() == stages["Gravity Man"] &&
                        once(BossHp() == 0x01 && prev(BossHp()) == 0x00) &&
                        trigger_when(BossHp() == 0x00 && prev(BossHp()) >= 0x01) &&
                        never(MM_Hp() < prev(MM_Hp())) &&
                        never(CurrentBgm() != 0x0a)
)

achievement("Sea You Later", "Defeat Wave Man without taking damage.", 5,
            trigger =   CurrentBoss() == stages["Wave Man"] &&
                        once(BossHp() == 0x01 && prev(BossHp()) == 0x00) &&
                        trigger_when(BossHp() == 0x00 && prev(BossHp()) >= 0x01) &&
                        never(MM_Hp() < prev(MM_Hp())) &&
                        never(CurrentBgm() != 0x0a)
)

achievement("You Took It For Granite", "Defeat Stone Man without taking damage.", 5,
            trigger =   CurrentBoss() == stages["Stone Man"] &&
                        once(BossHp() == 0x01 && prev(BossHp()) == 0x00) &&
                        trigger_when(BossHp() == 0x00 && prev(BossHp()) >= 0x01) &&
                        never(MM_Hp() < prev(MM_Hp())) &&
                        never(CurrentBgm() != 0x0a)
)

achievement("Heli Yeah!", "Defeat Gyro Man without taking damage.", 5,
            trigger =   CurrentBoss() == stages["Gyro Man"] &&
                        once(BossHp() == 0x01 && prev(BossHp()) == 0x00) &&
                        trigger_when(BossHp() == 0x00 && prev(BossHp()) >= 0x01) &&
                        never(MM_Hp() < prev(MM_Hp())) &&
                        never(CurrentBgm() != 0x0a)
)

achievement("He's Seeing Stars... Literally!", "Defeat Star Man without taking damage.", 5,
            trigger =   CurrentBoss() == stages["Star Man"] &&
                        once(BossHp() == 0x01 && prev(BossHp()) == 0x00) &&
                        trigger_when(BossHp() == 0x00 && prev(BossHp()) >= 0x01) &&
                        never(MM_Hp() < prev(MM_Hp())) &&
                        never(CurrentBgm() != 0x0a)
)

achievement("Off the Rails", "Defeat Charge Man without taking damage.", 5,
            trigger =   CurrentBoss() == stages["Charge Man"] &&
                        once(BossHp() == 0x01 && prev(BossHp()) == 0x00) &&
                        trigger_when(BossHp() == 0x00 && prev(BossHp()) >= 0x01) &&
                        never(MM_Hp() < prev(MM_Hp())) &&
                        never(CurrentBgm() != 0x0a)
)

achievement("Napalm? Nah, Calm", "Defeat Napalm Man without taking damage.", 5,
            trigger =   CurrentBoss() == stages["Napalm Man"] &&
                        once(BossHp() == 0x01 && prev(BossHp()) == 0x00) &&
                        trigger_when(BossHp() == 0x00 && prev(BossHp()) >= 0x01) &&
                        never(MM_Hp() < prev(MM_Hp())) &&
                        never(CurrentBgm() != 0x0a)
)

achievement("Rock, Paper, CRYSTAL!", "Defeat Crystal Man without taking damage.", 5,
            trigger =   CurrentBoss() == stages["Crystal Man"] &&
                        once(BossHp() == 0x01 && prev(BossHp()) == 0x00) &&
                        trigger_when(BossHp() == 0x00 && prev(BossHp()) >= 0x01) &&
                        never(MM_Hp() < prev(MM_Hp())) &&
                        never(CurrentBgm() != 0x0a)
)

achievement("Totally the Sharpest Choice", "Defeat any boss using only your Arrow Shot, besides Wily Machine 5.", 5,
            trigger =   WA_SuperArrow() == 0x01 &&
                        CurrentBgm() == 0x0a &&
                        once(BossHp() == 0x01 && prev(BossHp()) == 0x00) &&
                        trigger_when(BossHp() == 0x00 && prev(BossHp()) >= 0x01) &&
                        never(CurrentStage() == 0x0f) &&
                        never(MM_CurrentWeapon() != 0x05 && tbyte(0x05a789) != 0x00) &&
                        never(WA_ChargeKick() < prev(WA_ChargeKick())) &&
                        never(CurrentBgm() != 0x0a)
)


// =========================================
//               Mission Mode              
// =========================================


achievement("The Water Race", "Complete the 1st mission from Mission Mode.", 5,
            trigger =   CurrentMission() == 0x00 &&
                        ModeMenuIndicator() == 8 &&
                        M1_BestTime() < 0x20000 && M1_BestTime() != prev(M1_BestTime()) &&
                        GameTimerFrames() < 7200
)

achievement("Scrap 'Em Big, Scrap 'Em Fast", "Complete the 2nd mission from Mission Mode.", 5,
            trigger =   CurrentMission() == 0x01 &&
                        ModeMenuIndicator() == 8 && 
                        M2_BestTime() < 0x30000 && M2_BestTime() != prev(M2_BestTime()) &&
                        GameTimerFrames() < 10800
)

achievement("Light vs. Dark", "Complete the 3rd mission from Mission Mode.", 5,
            trigger =   CurrentMission() == 0x02 &&
                        ModeMenuIndicator() == 8 && 
                        M3_BestTime() < 0x80000 && M3_BestTime() != prev(M3_BestTime()) &&
                        GameTimerFrames() < 28800
)

achievement("Boss Rush Hour", "Complete the 4th mission from Mission Mode.", 5,
            trigger =   CurrentMission() == 0x03 &&
                        ModeMenuIndicator() == 8 && 
                        M4_BestTime() < 0x80000 && M4_BestTime() != prev(M4_BestTime()) &&
                        GameTimerFrames() < 28800
)


// =========================================
//         Extra Parts Challenges              
// =========================================

function MM_HasSpawned() {
    return (
            __ornext(ModeMenuIndicator() == 0x00 || ModeMenuIndicator() == 0x01) &&
            CurrentStage() != 0x10 &&
            StageScreenId() == 0x00 &&
            MM_StateAnimation() == 0x01 && prev(MM_StateAnimation()) == 0x13
    )
}


achievement("Charge-a-holic", "Using the Auto Charge part, on normal difficulty or higher, complete any stage firing only charged shots.", 5,
            trigger =   Chip_AutoCharge() == 0x01 &&
                        SET_Difficulty() >= 0x01 &&
                        once(MM_HasSpawned()) &&
                        trigger_when(Boss_Stage_Victory()) &&
                        never(Chip_AutoCharge() == 0x00) &&
                        never(CurrentStage() != stages["Wave Man"] && (MM_SecondShotOnScreen() != 0x00 || MM_ThirdShotOnScreen() != 0x00)) &&
                        never(CurrentStage() == stages["Wave Man"] && (StageScreenId() <= 0x0c || StageScreenId() >= 0x40) && MM_SecondShotOnScreen() != 0x00) && //Exception for Wave Man's stage autoscroller part
                        never(CurrentStage() == stages["Wave Man"] && (StageScreenId() <= 0x0c || StageScreenId() >= 0x40) && MM_ThirdShotOnScreen() != 0x00) && //Exception for Wave Man's stage autoscroller part
                        never(WA_ChargeKick() < prev(WA_ChargeKick())) &&
                        never(CurrentStage() == 0x10) &&
                        never(CurrentBgmAlt() == 0x23dd0)
)

achievement("Just Tap It", "Using the Hyper Shot and Power Shot parts, on normal difficulty or higher, complete any stage firing only non-charged shots.", 5,
            trigger =   Chip_HyperShot() == 0x01 && Chip_PowerShot() == 0x01 &&
                        SET_Difficulty() >= 0x01 &&
                        once(MM_HasSpawned()) &&
                        trigger_when(Boss_Stage_Victory()) &&
                        never(Chip_HyperShot() == 0x00) &&
                        never(Chip_PowerShot() == 0x00) &&
                        never(MM_ShotType() != 0x00) &&
                        never(CurrentStage() == 0x10) &&
                        never(CurrentBgmAlt() == 0x23dd0)
)

achievement("Feeling OP!", "Using the Hyper Charge and Hyper Charge Shot parts, on normal difficulty or higher, complete the 4th mission from Mission Mode using only your buster in under 02:45.", 10,
            trigger =   Chip_HyperCharge() == 0x01 &&
                        Chip_HyperChargeShot() == 0x01 &&
                        SET_Difficulty() >= 0x01 &&
                        CurrentMission() == 0x03 &&
                        once(ModeMenuIndicator() == 5 && StageScreenId() == 0x03 && MM_StateAnimation() == 0x01 && prev(MM_StateAnimation()) == 0x13) &&
                        trigger_when(ModeMenuIndicator() == 5 && BossRushBeatenFlags() == 7 && BossHp() == 0x00 && prev(BossHp()) >= 0x01) &&
                        GameTimerFrames() < 9900 &&
                        never(Chip_HyperCharge() == 0x00) &&
                        never(Chip_HyperChargeShot() == 0x00) &&
                        never(MM_CurrentWeapon() != 0x00 && tbyte(0x05a789) != 0x00) &&
                        never(CurrentBgmAlt() == 0x02e646) &&
                        never(CurrentBgmAlt() == 0x23dd0)
)

achievement("Speeding Through Robot Masters", "Using the Hyper Jump and Speed Up parts, on normal difficulty or higher, complete the 8 initial robot masters under 16:00.", 25,
            trigger =   Chip_HyperJump() == 0x01 &&
                        Chip_SpeedUp() == 0x01 &&
                        SET_Difficulty() >= 0x01 &&
                        once(RobotMastersBeatenFlags() == 0x00 && MM_HasSpawned()) &&
                        GameTimerFrames() < 57600 &&
                        trigger_when(RobotMastersBeatenFlags() == 0x08 && prev(RobotMastersBeatenFlags()) == 0x07) &&
                        never(GameTimerFrames() == 359940) &&
                        never(Chip_HyperJump() == 0x00) &&
                        never(Chip_SpeedUp() == 0x00) &&
                        never(CurrentBgmAlt() == 0x023812) &&
                        never(CurrentBgmAlt() == 0x23dd0)
)

achievement("Speeding Through Castles", "Using the Hyper Jump and Speed Up parts, on normal difficulty or higher, complete the 8 castle stages under 17:00.", 25,
            trigger =   Chip_HyperJump() == 0x01 &&
                        Chip_SpeedUp() == 0x01 &&
                        SET_Difficulty() >= 0x01 &&
                        once(RobotMastersBeatenFlags() == 0x08 && CurrentBoss() == stages["Proto Man #1"] && MM_HasSpawned()) &&
                        never(tally(61200,  once(RobotMastersBeatenFlags() == 0x08 && CurrentBoss() == stages["Proto Man #1"] && MM_HasSpawned()) && GameTimerCentiseconds() != prev(GameTimerCentiseconds()))) &&
                        trigger_when(FortressStagesBeatenFlags() == 0x07 && CurrentBgm() == 0x18 && prev(CurrentBgm()) == 0xff) &&
                        never(GameTimerFrames() == 359940) &&
                        never(Chip_HyperJump() == 0x00) &&
                        never(Chip_SpeedUp() == 0x00) &&
                        never(CurrentBgmAlt() == 0x023812) &&
                        never(CurrentBgmAlt() == 0x23dd0)
)

achievement("The Weapon Master", "Using the Energy Saver part, on normal difficulty or higher, defeat your first robot master, then finish the remaining 7 using only special weapons.", 25,
            trigger =   Chip_EnergySaver() == 0x01 &&
                        SET_Difficulty() >= 0x01 &&
                        once(RobotMastersBeatenFlags() == 0x01 && MM_HasSpawned()) &&
                        trigger_when(RobotMastersBeatenFlags() == 0x08 && prev(RobotMastersBeatenFlags()) == 0x07) &&
                        never(CurrentStage() != stages["Wave Man"] && MM_CurrentWeapon() == 0x00 && tbyte(0x05a789) != 0x00) &&
                        never(CurrentStage() == stages["Wave Man"] && (StageScreenId() <= 0x0c || StageScreenId() >= 0x40) && MM_CurrentWeapon() == 0x00 && tbyte(0x05a789) != 0x00) && //Exception for Wave Man's stage autoscroller part
                        never(Chip_EnergySaver() == 0x00) &&
                        never(CurrentBgmAlt() == 0x023812) &&
                        never(CurrentBgmAlt() == 0x23dd0)
)

// =========================================
//               Leaderboards              
// =========================================

leaderboard("Robot Masters - Time Attack", "Fastest clear time for the first 8 robot masters.",
           start =  RobotMastersBeatenFlags() == 0x00 && MM_HasSpawned(),
           cancel = CurrentBgmAlt() == 0x023812 || CurrentBgmAlt() == 0x000021 || CurrentBgmAlt() == 0x23dd0 || GameTimerFrames() == 359940,
           submit = RobotMastersBeatenFlags() == 0x08 && prev(RobotMastersBeatenFlags()) == 0x07,
           value = GameTimerFrames(),
           format = "FRAMES", lower_is_better=true
)

leaderboard("Castle Stages - Time Attack", "Fastest clear time for the 8 castle levels.",
           start =  RobotMastersBeatenFlags() == 0x08 && CurrentBoss() == stages["Proto Man #1"] && MM_HasSpawned() && GameTimerFrames() <= 359940,
           cancel = CurrentBgmAlt() == 0x023812 || CurrentBgmAlt() == 0x000021 || CurrentBgmAlt() == 0x23dd0 || GameTimerFrames() == 359940,
           submit = FortressStagesBeatenFlags() == 0x07 &&
                    CurrentBgm() == 0x18 && prev(CurrentBgm()) == 0xff,
           value =  GameTimerCentiseconds() != prev(GameTimerCentiseconds()),
           format = "FRAMES", lower_is_better=true
)

leaderboard("Full Game Run (IGT)", "Fastest clear time for a full game run, in one session. Submits once you beat Wily 4.",
           start =  CurrentStage() == stages["Dr. Wily #4"] &&
                    CurrentBgm() == 0x18 && prev(CurrentBgm()) == 0xff &&
                    once(RobotMastersBeatenFlags() == 0x00 && MM_HasSpawned()) &&
                    never(CurrentBgmAlt() == 0x023812) &&
                    never(CurrentBgmAlt() == 0x000021) &&
                    never(CurrentBgmAlt() == 0x23dd0),
           cancel = always_false(),
           submit = always_true(),
           value = GameTimerFrames(),
           format = "FRAMES", lower_is_better=true
)

leaderboard("Mission #1 - Time Attack", "Fastest clear time on mission 1.",
           start =  CurrentMission() == 0x00 &&
                    ModeMenuIndicator() == 8 &&
                    M1_BestTime() < 0x20000 && M1_BestTime() != prev(M1_BestTime()) &&
                    GameTimerFrames() < 7200,
           cancel = always_false(),
           submit = always_true(),
           value = GameTimerFrames(),
           format = "FRAMES", lower_is_better=true
)

leaderboard("Mission #2 - Time Attack", "Fastest clear time on mission 2.",
           start =  CurrentMission() == 0x01 &&
                    ModeMenuIndicator() == 8 && 
                    M2_BestTime() < 0x30000 && M2_BestTime() != prev(M2_BestTime()) &&
                    GameTimerFrames() < 10800,
           cancel = always_false(),
           submit = always_true(),
           value = GameTimerFrames(),
           format = "FRAMES", lower_is_better=true
)

leaderboard("Mission #3 - Time Attack", "Fastest clear time on mission 3.",
           start =  CurrentMission() == 0x02 &&
                    ModeMenuIndicator() == 8 && 
                    M3_BestTime() < 0x80000 && M3_BestTime() != prev(M3_BestTime()) &&
                    GameTimerFrames() < 28800,
           cancel = always_false(),
           submit = always_true(),
           value = GameTimerFrames(),
           format = "FRAMES", lower_is_better=true
)
           
leaderboard("Mission #4 - Time Attack", "Fastest clear time on mission 4.",
           start =  CurrentMission() == 0x03 &&
                    ModeMenuIndicator() == 8 && 
                    M4_BestTime() < 0x80000 && M4_BestTime() != prev(M4_BestTime()) &&
                    GameTimerFrames() < 28800,
           cancel = always_false(),
           submit = always_true(),
           value = GameTimerFrames(),
           format = "FRAMES", lower_is_better=true
)

// =========================================
//                Unlockables              
// =========================================

// achievement("Hyper Jump", "Acquire 20 battle data and unlock the Hyper Jump ability.", 2,
//             trigger =   MM_Hp() >= 0x01 &&
//                         sum_of(DatabaseEntries, database => byte(database)) >= 20 &&
//                         sum_of(DatabaseEntries, database => byte(database)) <= 30 &&
//                         any_of(DatabaseEntries, database => byte(database) > prev(byte(database)))
// )
                                    // I'm so sad this doesn't work because the database array is the most cursed thing I've ever seen in my life. Don't ask me why, just believe me when I say that it is!
                                    // If Rcheevos supports more complex calculations in the future I'd consider revisiting this! c: