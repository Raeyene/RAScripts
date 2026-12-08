// The OneeChanpon | Zombie Hunters 2
// #ID = 28925

// =========================================
//             MEMORY STUFF              
// =========================================

function JP_Serial() => dword(0x40A4C4)
function EU_Serial() => dword(0x411004)

//          [8-bit] Difficulty
//          
//          0x00 = Easy
//          0x01 = Normal
//          0x02 = Hard
//          0x03 = Violent
//          0x04 = Rampage

Set_Difficulty = {
    "EU": byte(0x2909BC),
    "JP": byte(0x28A09C)
}

//          [8-bit] StageID
//          
//          Starts at 0x00 for Stage 1, goes up incrementally by 0x1 for each stage

Stg_Easy = {
    "EU": byte(0x290858),
    "JP": byte(0x289F38)
}

Stg_Medium = {
    "EU": byte(0x29085C),
    "JP": byte(0x289f3C)
}

Stg_Hard = {
    "EU": byte(0x290860),
    "JP": byte(0x289F40)

}

Stg_Violent = {
    "EU": byte(0x290864),
    "JP": byte(0x289F44)

}

Stg_Rampage = {
    "EU": byte(0x290868),
    "JP": byte(0x289F48)

}

//          [16-bit] Stage Clear Timer

Stg_Clear = {
    "EU": word(0x495A7C),
    "JP": word(0x48C2E8)
}

//          [8-bit] Mode/Menu Check
//          
//          0x01 = Story
//          0x02 = Survival
//          0x03 = Practice
//          0x04 = Quest
//          0x05 = Option
//          0x07 = Continue story from save

Mode_Check = {
    "EU": byte(0x499850),
    "JP": byte(0x48FDD0)
}

//          [8-bit] Screen ID
//          0x0 = In-game
//          0x1 = Title screen
//          0x2 = Main Menu
//          0x3 = Story stage select
//          0x4 = Character select
//          0x5 = Single/Co-op select
//          0x6 = Quest
//          0x7 = Options
//          0x9 = Save screen

Screen_Id = {
    "EU": byte(0x499824),
    "JP": byte(0x48FDA4)
}

//          [32-bit] Damage Taken on Stage

Dmg_Taken = {
    "EU": [dword(0x2E1190), dword(0x306AE0)],
    "JP": [dword(0x2DA870), dword(0x3001C0)] 
}

// KEY ITEMS

KeyItem1 = {
    "EU": bit0(0x3AC8B8),
    "JP": bit0(0x3A5F98)
}

KeyItem2 = {
    "EU": bit1(0x3AC8B8),
    "JP": bit1(0x3A5F98)
}

KeyItem3 = {
    "EU": bit2(0x3AC8B8),
    "JP": bit2(0x3A5F98)
}

KeyItem4 = {
    "EU": bit3(0x3AC8B8),
    "JP": bit3(0x3A5F98)
}

KeyItem5 = {
    "EU": bit0(0x3AC8BC),
    "JP": bit0(0x3A5F9C)
}

// QUESTS

BloodSword1 = {
    "EU": bit2(0x29092C),
    "JP": bit2(0x28A00C)
}

BloodSword2 = {
    "EU": bit3(0x29092C),
    "JP": bit3(0x28A00C)
}

BloodSword3 = {
    "EU": bit0(0x290930),
    "JP": bit0(0x28A010)
}

BloodSword4 = {
    "EU": bit1(0x290930),
    "JP": bit1(0x28A010)
}

BloodSword5 = {
    "EU": bit2(0x290930),
    "JP": bit2(0x28A010)
}

BloodSword6 = {
    "EU": bit3(0x290930),
    "JP": bit3(0x28A010)
}

DancerOfDeath = {
    "EU": bit0(0x290934),
    "JP": bit0(0x28A014)
}

DanceEmpress1 = {
    "EU": bit1(0x290934),
    "JP": bit1(0x28A014)
}

DanceEmpress2 = {
    "EU": bit2(0x290934),
    "JP": bit2(0x28A014)
}

DanceEmpress3 = {
    "EU": bit3(0x290934),
    "JP": bit3(0x28A014)
}

RenzetsuQueen1 = {
    "EU": bit0(0x290938),
    "JP": bit0(0x28A018)
}

RenzetsuQueen2 = {
    "EU": bit1(0x290938),
    "JP": bit1(0x28A018)
}

RenzetsuQueen3 = {
    "EU": bit2(0x290938),
    "JP": bit2(0x28A018)
}

FlawlessQueen1 = {
    "EU": bit3(0x290938),
    "JP": bit3(0x28A018)
}

FlawlessQueen2 = {
    "EU": bit0(0x29093C),
    "JP": bit0(0x28A01C)
}

FlawlessQueen3 = {
    "EU": bit1(0x29093C),
    "JP": bit1(0x28A01C)
}

FlawlessQueen4 = {
    "EU": bit2(0x29093C),
    "JP": bit2(0x28A01C)
}

FlawlessQueen5 = {
    "EU": bit3(0x29093C),
    "JP": bit3(0x28A01C)
}

FlawlessQueen6 = {
    "EU": bit0(0x290940),
    "JP": bit0(0x28A020)
}

MasterCool = {
    "EU": bit1(0x290940),
    "JP": bit1(0x28A020)
}

ZombiePiercer1 = {
    "EU": bit2(0x290940),
    "JP": bit2(0x28A020)
}

ZombiePiercer2 = {
    "EU": bit3(0x290940),
    "JP": bit3(0x28A020)
}

ZombiePiercer3 = {
    "EU": bit0(0x290944),
    "JP": bit0(0x28A024)
}

// =========================================
//            UTILITY FUNCTIONS              
// =========================================


function Region_Check(region) {
    if region == "EU" return EU_Serial() == 0x5345422f
    else if region == "JP" return JP_Serial() == 0x5349422f
}


// =========================================
//        KEY ITEMS AND PROGRESSION              
// =========================================


achievement("No Turning Back", "Obtain the Park Key in Stage 1 on EASY or NORMAL.", 3, type = "progression",
            trigger =       any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x00 && 
                                Stg_Easy[region] == 0x00 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                KeyItem1[region] == 0x01 && prev(KeyItem1[region]) == 0x00
                                ) 
                                || 
                                (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x01 && 
                                Stg_Medium[region] == 0x00 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07)  &&
                                KeyItem1[region] == 0x01 && prev(KeyItem1[region]) == 0x00
                                )           
            )
)

achievement("Committed to the Cause", "Obtain the Symbol of the Saints in Stage 1 on EASY or NORMAL.", 3, type = "progression",
            trigger =       any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x00 && 
                                Stg_Easy[region] == 0x00 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                KeyItem2[region] == 0x01 && prev(KeyItem2[region]) == 0x00
                                ) 
                                || 
                                (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x01 && 
                                Stg_Medium[region] == 0x00 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07)  &&
                                KeyItem2[region] == 0x01 && prev(KeyItem2[region]) == 0x00
                                )           
            )
)

achievement("Return of the Zombies", "Clear Stage 1 on EASY or NORMAL.", 5, type = "progression",
            trigger =       any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x00 && 
                                Stg_Easy[region] == 0x00 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                prev(Stg_Clear[region]) == 0x00 && 
                                Stg_Clear[region] > 0x00
                                ) 
                                || 
                                (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x01 && 
                                Stg_Medium[region] == 0x00 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07)  &&
                                prev(Stg_Clear[region]) == 0x00 && 
                                Stg_Clear[region] > 0x00
                                )           
            )
)

achievement("Now That's a Look!", "Obtain the Security Card in Stage 2 on EASY or NORMAL.", 2, type = "progression",
            trigger =       any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x00 && 
                                Stg_Easy[region] == 0x01 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                KeyItem1[region] == 0x01 && prev(KeyItem1[region]) == 0x00
                                ) 
                                || 
                                (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x01 && 
                                Stg_Medium[region] == 0x01 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07)  &&
                                KeyItem1[region] == 0x01 && prev(KeyItem1[region]) == 0x00
                                )           
            )
)

achievement("Rock Till You Drop", "Obtain the Accessway A Pass in Stage 2 on EASY or NORMAL.", 2, type = "progression",
            trigger =       any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x00 && 
                                Stg_Easy[region] == 0x01 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                KeyItem2[region] == 0x01 && prev(KeyItem2[region]) == 0x00
                                ) 
                                || 
                                (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x01 && 
                                Stg_Medium[region] == 0x01 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07)  &&
                                KeyItem2[region] == 0x01 && prev(KeyItem2[region]) == 0x00
                                )           
            )
)
achievement("Care for a Drink?", "Obtain the Basement Bar Key in Stage 2 on EASY or NORMAL.", 2, type = "progression",
            trigger =       any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x00 && 
                                Stg_Easy[region] == 0x01 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                KeyItem3[region] == 0x01 && prev(KeyItem3[region]) == 0x00
                                ) 
                                || 
                                (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x01 && 
                                Stg_Medium[region] == 0x01 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07)  &&
                                KeyItem3[region] == 0x01 && prev(KeyItem3[region]) == 0x00
                                )           
            )
)

achievement("The Mysterious Beauty", "Clear Stage 2 on EASY or NORMAL.", 5, type = "progression",
            trigger =       any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x00 && 
                                Stg_Easy[region] == 0x01 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                prev(Stg_Clear[region]) == 0x00 && 
                                Stg_Clear[region] > 0x00
                                ) 
                                || 
                                (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x01 && 
                                Stg_Medium[region] == 0x01 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07)  &&
                                prev(Stg_Clear[region]) == 0x00 && 
                                Stg_Clear[region] > 0x00
                                )           
            )
)

achievement("Table for Two, Please", "Obtain the Accessway B Pass in Stage 3 on EASY or NORMAL.", 2, type = "progression",
            trigger =       any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x00 && 
                                Stg_Easy[region] == 0x02 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                KeyItem1[region] == 0x01 && prev(KeyItem1[region]) == 0x00
                                ) 
                                || 
                                (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x01 && 
                                Stg_Medium[region] == 0x02 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07)  &&
                                KeyItem1[region] == 0x01 && prev(KeyItem1[region]) == 0x00
                                )           
            )
)

achievement("Hella Crooked", "Obtain the West Wing Supervisor Key in Stage 3 on EASY or NORMAL.", 2, type = "progression",
            trigger =       any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x00 && 
                                Stg_Easy[region] == 0x02 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                KeyItem2[region] == 0x01 && prev(KeyItem2[region]) == 0x00
                                ) 
                                || 
                                (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x01 && 
                                Stg_Medium[region] == 0x02 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07)  &&
                                KeyItem2[region] == 0x01 && prev(KeyItem2[region]) == 0x00
                                )           
            )
)

achievement("Strike a Pose", "Obtain the 2nd Floor Accessway Pass in Stage 3 on EASY or NORMAL.", 2, type = "progression",
            trigger =       any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x00 && 
                                Stg_Easy[region] == 0x02 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                KeyItem3[region] == 0x01 && prev(KeyItem3[region]) == 0x00
                                ) 
                                || 
                                (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x01 && 
                                Stg_Medium[region] == 0x02 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07)  &&
                                KeyItem3[region] == 0x01 && prev(KeyItem3[region]) == 0x00
                                )           
            )
)

achievement("Packed a Punch", "Obtain the Basement Accessway ID Card in Stage 3 on EASY or NORMAL.", 2, type = "progression",
            trigger =       any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x00 && 
                                Stg_Easy[region] == 0x02 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                KeyItem4[region] == 0x01 && prev(KeyItem4[region]) == 0x00
                                ) 
                                || 
                                (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x01 && 
                                Stg_Medium[region] == 0x02 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07)  &&
                                KeyItem4[region] == 0x01 && prev(KeyItem4[region]) == 0x00
                                )           
            )
)

achievement("The Madness of Vengeance", "Clear Stage 3 on EASY or NORMAL.", 5, type = "progression",
            trigger =       any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x00 && 
                                Stg_Easy[region] == 0x02 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                prev(Stg_Clear[region]) == 0x00 && 
                                Stg_Clear[region] > 0x00
                                ) 
                                || 
                                (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x01 && 
                                Stg_Medium[region] == 0x02 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07)  &&
                                prev(Stg_Clear[region]) == 0x00 && 
                                Stg_Clear[region] > 0x00
                                )           
            )
)

achievement("Deja Park", "Obtain the Basement Parking Lot Pass in Stage 4 on EASY or NORMAL.", 2, type = "progression",
            trigger =       any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x00 && 
                                Stg_Easy[region] == 0x03 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                KeyItem1[region] == 0x01 && prev(KeyItem1[region]) == 0x00
                                ) 
                                || 
                                (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x01 && 
                                Stg_Medium[region] == 0x03 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07)  &&
                                KeyItem1[region] == 0x01 && prev(KeyItem1[region]) == 0x00
                                )           
            )
)


achievement("Lot to Unpack Here", "Obtain the Symbol of the Saints in Stage 4 on EASY or NORMAL.", 2, type = "progression",
            trigger =       any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x00 && 
                                Stg_Easy[region] == 0x03 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                KeyItem2[region] == 0x01 && prev(KeyItem2[region]) == 0x00
                                ) 
                                || 
                                (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x01 && 
                                Stg_Medium[region] == 0x03 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07)  &&
                                KeyItem2[region] == 0x01 && prev(KeyItem2[region]) == 0x00
                                )           
            )
)

achievement("Bless This Mess", "Obtain the Construction Site Key in Stage 4 on EASY or NORMAL.", 2, type = "progression",
            trigger =       any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x00 && 
                                Stg_Easy[region] == 0x03 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                KeyItem3[region] == 0x01 && prev(KeyItem3[region]) == 0x00
                                ) 
                                || 
                                (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x01 && 
                                Stg_Medium[region] == 0x03 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07)  &&
                                KeyItem3[region] == 0x01 && prev(KeyItem3[region]) == 0x00
                                )           
            )
)

achievement("The Wandering Beast Zombie", "Clear Stage 4 on EASY or NORMAL.", 10, type = "progression",
            trigger =       any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x00 && 
                                Stg_Easy[region] == 0x03 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                prev(Stg_Clear[region]) == 0x00 && 
                                Stg_Clear[region] > 0x00
                                ) 
                                || 
                                (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x01 && 
                                Stg_Medium[region] == 0x03 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07)  &&
                                prev(Stg_Clear[region]) == 0x00 && 
                                Stg_Clear[region] > 0x00
                                )           
            )
)

achievement("Blood-Stained Sanctum", "Obtain the Ashes of the Saints in Stage 5 on EASY or NORMAL.", 2, type = "progression",
            trigger =       any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x00 && 
                                Stg_Easy[region] == 0x04 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                KeyItem1[region] == 0x01 && prev(KeyItem1[region]) == 0x00
                                ) 
                                || 
                                (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x01 && 
                                Stg_Medium[region] == 0x04 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07)  &&
                                KeyItem1[region] == 0x01 && prev(KeyItem1[region]) == 0x00
                                )           
            )
)

achievement("Where's Your Little Sis?", "Obtain the Tattered Robe in Stage 5 on EASY or NORMAL.", 2, type = "progression",
            trigger =       any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x00 && 
                                Stg_Easy[region] == 0x04 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                KeyItem2[region] == 0x01 && prev(KeyItem2[region]) == 0x00
                                ) 
                                || 
                                (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x01 && 
                                Stg_Medium[region] == 0x04 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07)  &&
                                KeyItem2[region] == 0x01 && prev(KeyItem2[region]) == 0x00
                                )           
            )
)

achievement("...Ah! There You Are!", "Obtain the Bloody Rosary in Stage 5 on EASY or NORMAL.", 2, type = "progression",
            trigger =       any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x00 && 
                                Stg_Easy[region] == 0x04 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                KeyItem3[region] == 0x01 && prev(KeyItem3[region]) == 0x00
                                ) 
                                || 
                                (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x01 && 
                                Stg_Medium[region] == 0x04 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07)  &&
                                KeyItem3[region] == 0x01 && prev(KeyItem3[region]) == 0x00
                                )           
            )
)

achievement("Temple or Maze?", "Obtain the Soul of Resurrection in Stage 5 on EASY or NORMAL.", 2, type = "progression",
            trigger =       any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x00 && 
                                Stg_Easy[region] == 0x04 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                KeyItem4[region] == 0x01 && prev(KeyItem4[region]) == 0x00
                                ) 
                                || 
                                (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x01 && 
                                Stg_Medium[region] == 0x04 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07)  &&
                                KeyItem4[region] == 0x01 && prev(KeyItem4[region]) == 0x00
                                )           
            )
)

achievement("Just One More Room...", "Obtain the Soul of Sacrifice in Stage 5 on EASY or NORMAL.", 2, type = "progression",
            trigger =       any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x00 && 
                                Stg_Easy[region] == 0x04 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                KeyItem5[region] == 0x01 && prev(KeyItem5[region]) == 0x00
                                ) 
                                || 
                                (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x01 && 
                                Stg_Medium[region] == 0x04 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07)  &&
                                KeyItem5[region] == 0x01 && prev(KeyItem5[region]) == 0x00
                                )           
            )
)

achievement("The Abandoned Temple ~Orgy of Death~", "Clear Stage 5 on EASY or NORMAL.", 10, type = "progression",
            trigger =       any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x00 && 
                                Stg_Easy[region] == 0x04 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                prev(Stg_Clear[region]) == 0x00 && 
                                Stg_Clear[region] > 0x00
                                ) 
                                || 
                                (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x01 && 
                                Stg_Medium[region] == 0x04 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07)  &&
                                prev(Stg_Clear[region]) == 0x00 && 
                                Stg_Clear[region] > 0x00
                                )           
            )
)

achievement("Neverending Corridors", "Obtain the Amethyst Gem in Stage 6 on EASY or NORMAL", 2, type = "progression",
            trigger =       any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x00 && 
                                Stg_Easy[region] == 0x05 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                KeyItem1[region] == 0x01 && prev(KeyItem1[region]) == 0x00
                                ) 
                                || 
                                (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x01 && 
                                Stg_Medium[region] == 0x05 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07)  &&
                                KeyItem1[region] == 0x01 && prev(KeyItem1[region]) == 0x00
                                )           
            )
)

achievement("Who Was the Architect for This?", "Obtain the Platinum Crest in Stage 6 on EASY or NORMAL", 2, type = "progression",
            trigger =       any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x00 && 
                                Stg_Easy[region] == 0x05 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                KeyItem2[region] == 0x01 && prev(KeyItem2[region]) == 0x00
                                ) 
                                || 
                                (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x01 && 
                                Stg_Medium[region] == 0x05 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07)  &&
                                KeyItem2[region] == 0x01 && prev(KeyItem2[region]) == 0x00
                                )           
            )
)

achievement("Altered Beast", "Obtain the Garnet Grail in Stage 6 on EASY or NORMAL.", 2, type = "progression",
            trigger =       any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x00 && 
                                Stg_Easy[region] == 0x05 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                KeyItem3[region] == 0x01 && prev(KeyItem3[region]) == 0x00
                                ) 
                                || 
                                (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x01 && 
                                Stg_Medium[region] == 0x05 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07)  &&
                                KeyItem3[region] == 0x01 && prev(KeyItem3[region]) == 0x00
                                )           
            )
)

achievement("The Abandoned Temple ~Cycle of Blood~", "Clear Stage 6 on EASY or NORMAL.", 10, type = "progression",
            trigger =       any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x00 && 
                                Stg_Easy[region] == 0x05 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                prev(Stg_Clear[region]) == 0x00 && 
                                Stg_Clear[region] > 0x00
                                ) 
                                || 
                                (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x01 && 
                                Stg_Medium[region] == 0x05 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07)  &&
                                prev(Stg_Clear[region]) == 0x00 && 
                                Stg_Clear[region] > 0x00
                                )           
            )
)

achievement("Destruction ~The Broken Taboo~", "Clear the final stage on EASY or NORMAL.", 25, type = "win_condition",
            trigger =       any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x00 && 
                                Stg_Easy[region] == 0x06 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                prev(Stg_Clear[region]) == 0x00 && 
                                Stg_Clear[region] > 0x00
                                ) 
                                || 
                                (
                                Region_Check(region) &&
                                Set_Difficulty[region] == 0x01 && 
                                Stg_Medium[region] == 0x06 && 
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07)  &&
                                prev(Stg_Clear[region]) == 0x00 && 
                                Stg_Clear[region] > 0x00
                                )           
            )
)

// =========================================
//                  QUESTS              
// =========================================

achievement("Can I Lick It?", "Complete the Quest \"Bloody Sword\" in Stage 1.", 5,
            trigger = any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                prev(BloodSword1[region]) == 0x00 && 
                                BloodSword1[region] == 0x01
                                ) 
            )
)

achievement("Paint It Red", "Complete the Quest \"Bloody Sword\" in Stage 2.", 5,
            trigger = any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                prev(BloodSword2[region]) == 0x00 && 
                                BloodSword2[region] == 0x01
                                ) 
            )
)

achievement("Blood Is the New Black", "Complete the Quest \"Bloody Sword\" in Stage 3.", 5,
            trigger = any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                prev(BloodSword3[region]) == 0x00 && 
                                BloodSword3[region] == 0x01
                                ) 
            )
)

achievement("Splatter Chic", "Complete the Quest \"Bloody Sword\" in Stage 4.", 5,
            trigger = any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                prev(BloodSword4[region]) == 0x00 && 
                                BloodSword4[region] == 0x01
                                ) 
            )
)

achievement("Crimson Elegy", "Complete the Quest \"Bloody Sword\" in Stage 5.", 5,
            trigger = any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                prev(BloodSword5[region]) == 0x00 && 
                                BloodSword5[region] == 0x01
                                ) 
            )
)

achievement("Final Brushstroke", "Complete the Quest \"Bloody Sword\" in Stage 6.", 5,
            trigger = any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                prev(BloodSword6[region]) == 0x00 && 
                                BloodSword6[region] == 0x01
                                ) 
            )
)

achievement("Timed to Perfection", "Complete the Quest \"The Beautiful Dancer of Death\".", 10,
            trigger = any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                prev(DancerOfDeath[region]) == 0x00 && 
                                DancerOfDeath[region] == 0x01
                                ) 
            )
)

achievement("One After Another", "Complete the 1st tier of the Quest \"The Dance of the Empress\".", 10,
            trigger = any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                prev(DanceEmpress1[region]) == 0x00 && 
                                DanceEmpress1[region] == 0x01
                                ) 
            )
)

achievement("Chain Reaction", "Complete the 2nd tier of the Quest \"The Dance of the Empress\".", 10,
            trigger = any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                prev(DanceEmpress2[region]) == 0x00 && 
                                DanceEmpress2[region] == 0x01
                                ) 
            )
)

achievement("Slay 'Em All", "Complete the 3rd tier of the Quest \"The Dance of the Empress\".", 10,
            trigger = any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                prev(DanceEmpress3[region]) == 0x00 && 
                                DanceEmpress3[region] == 0x01
                                ) 
            )
)

achievement("At Least Try and Hit Me", "Complete the 1st tier of the Quest \"Renzetsu Queen\".", 10,
            trigger = any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                Set_Difficulty[region] >= 0x01 &&
                                unless(Set_Difficulty[region] == 0x01 && Stg_Medium[region] == 0x06) &&
                                unless(Set_Difficulty[region] == 0x02 && Stg_Hard[region] == 0x06) &&
                                unless(Set_Difficulty[region] == 0x03 && Stg_Violent[region] == 0x06) &&
                                unless(Set_Difficulty[region] == 0x04 && Stg_Rampage[region] == 0x06) &&
                                Screen_Id[region] == 0x00 &&
                                Dmg_Taken[region][0] == 0x00 &&
                                Dmg_Taken[region][1] == 0x00 &&
                                trigger_when(prev(RenzetsuQueen1[region]) == 0x00 && 
                                RenzetsuQueen1[region] == 0x01)
                                )
            )
)

achievement("Untouched", "Complete the 2nd tier of the Quest \"Renzetsu Queen\".", 10,
            trigger = any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                Set_Difficulty[region] >= 0x01 &&
                                unless(Set_Difficulty[region] == 0x01 && Stg_Medium[region] == 0x06) &&
                                unless(Set_Difficulty[region] == 0x02 && Stg_Hard[region] == 0x06) &&
                                unless(Set_Difficulty[region] == 0x03 && Stg_Violent[region] == 0x06) &&
                                unless(Set_Difficulty[region] == 0x04 && Stg_Rampage[region] == 0x06) &&
                                Screen_Id[region] == 0x00 &&
                                Dmg_Taken[region][0] == 0x00 &&
                                Dmg_Taken[region][1] == 0x00 &&
                                RenzetsuQueen1[region] == 0x01 &&
                                trigger_when(prev(RenzetsuQueen2[region]) == 0x00 && 
                                RenzetsuQueen2[region] == 0x01)
                                )
            )
)

achievement("Are You Even Trying...?", "Complete the 3rd tier of the Quest \"Renzetsu Queen\".", 10,
            trigger = any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                Set_Difficulty[region] >= 0x01 &&
                                unless(Set_Difficulty[region] == 0x01 && Stg_Medium[region] == 0x06) &&
                                unless(Set_Difficulty[region] == 0x02 && Stg_Hard[region] == 0x06) &&
                                unless(Set_Difficulty[region] == 0x03 && Stg_Violent[region] == 0x06) &&
                                unless(Set_Difficulty[region] == 0x04 && Stg_Rampage[region] == 0x06) &&
                                Screen_Id[region] == 0x00 &&
                                Dmg_Taken[region][0] == 0x00 &&
                                Dmg_Taken[region][1] == 0x00 &&
                                RenzetsuQueen2[region] == 0x01 &&
                                trigger_when(prev(RenzetsuQueen3[region]) == 0x00 && 
                                RenzetsuQueen3[region] == 0x01)
                                )
            )
)

achievement("One and Done", "Complete the Quest \"The Flawless Queen\" in Stage 1.", 10,
            trigger = any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                prev(FlawlessQueen1[region]) == 0x00 && 
                                FlawlessQueen1[region] == 0x01
                                ) 
            )
)

achievement("Is That All?", "Complete the Quest \"The Flawless Queen\" in Stage 2.", 10,
            trigger = any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                prev(FlawlessQueen2[region]) == 0x00 && 
                                FlawlessQueen2[region] == 0x01
                                ) 
            )
)

achievement("Just Die Already", "Complete the Quest \"The Flawless Queen\" in Stage 3.", 10,
            trigger = any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                prev(FlawlessQueen3[region]) == 0x00 && 
                                FlawlessQueen3[region] == 0x01
                                ) 
            )
)

achievement("Don't Waste My Time", "Complete the Quest \"The Flawless Queen\" in Stage 4.", 10,
            trigger = any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                prev(FlawlessQueen4[region]) == 0x00 && 
                                FlawlessQueen4[region] == 0x01
                                ) 
            )
)

achievement("Nice Knowing You", "Complete the Quest \"The Flawless Queen\" in Stage 5.", 10,
            trigger = any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                prev(FlawlessQueen5[region]) == 0x00 && 
                                FlawlessQueen5[region] == 0x01
                                ) 
            )
)

achievement("Say Goodnight", "Complete the Quest \"The Flawless Queen\" in Stage 6.", 10,
            trigger = any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                prev(FlawlessQueen6[region]) == 0x00 && 
                                FlawlessQueen6[region] == 0x01
                                ) 
            )
)

achievement("Keepin' It Stylish", "Complete the Quest \"Master of Cool\".", 25,
            trigger = any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                prev(MasterCool[region]) == 0x00 && 
                                MasterCool[region] == 0x01
                                ) 
            )
)

achievement("Heartbreaker", "Complete the 1st tier of the Quest \"Zombie Piercer\".", 5,
            trigger = any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                prev(ZombiePiercer1[region]) == 0x00 && 
                                ZombiePiercer1[region] == 0x01
                                ) 
            )
)

achievement("Lovestruck", "Complete the 2nd tier of the Quest \"Zombie Piercer\".", 5,
            trigger = any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                prev(ZombiePiercer2[region]) == 0x00 && 
                                ZombiePiercer2[region] == 0x01
                                ) 
            )
)

achievement("A Hundred Heartbeats", "Complete the 3rd tier of the Quest \"Zombie Piercer\".", 5,
            trigger = any_of(["EU", "JP"], region => 
                            Region_Check(region) &&
                            (
                                Region_Check(region) &&
                                __ornext(Mode_Check[region] == 0x01 || Mode_Check[region] == 0x07) &&
                                prev(ZombiePiercer3[region]) == 0x00 && 
                                ZombiePiercer3[region] == 0x01
                                ) 
            )
)