// Tama & Friends: Sanchoume Daibouken
// #ID = 14082

function stage_progression() => word(0x002C)
function current_stage() => byte(0x003E)
function friendly_cats_flags() => bit2(0x00A7)
function hearts() => byte(0x00A9)
function coins() => byte(0x00AB)
function fish() => byte(0x00AC)
function continues() => byte(0x00AD)
function pause_flag() => byte(0x0100)


// =========================================
//               Progression              
// =========================================

function cheevo_progression(title, num, points, type_set) {
    achievement(title, format("Complete Stage {0}.", num), points, type = type_set,
                trigger =   continues() != 0x00 &&
                            hearts() != 0x00 &&
                            current_stage() == num + 1 && prev(current_stage()) == num
    )
}

cheevo_progression("Pawtrolling the Streets", 1, 5, "Progression")
cheevo_progression("Knit-Picking the Neighborhood", 2, 5, "Progression")
cheevo_progression("Litter-ally at the Park", 3, 5, "Progression")
cheevo_progression("Under-Mew-Ground", 4, 5, "Progression")
cheevo_progression("Meow Meow, Choco Chow!", 5, 10, "Win_Condition")


// =========================================
//                Challenges              
// =========================================

function cheevo_coins(title, num, points, start_range, final_range, coin_total) {
    achievement(title, format("Collect all the coins in the bonus section of Stage {0}.", num), points,
                trigger =   measured(tally(coin_total,
                                                        current_stage() == num &&
                                                        stage_progression() >= start_range &&
                                                        stage_progression() <= final_range &&
                                                        coins() != prev(coins())
                                            )
                                    ) &&
                            never(current_stage() != num) &&
                            never(hearts() == 0x00)
    )
}

cheevo_coins("Paws in the Clouds", 1, 5, 0x1600, 0x1800, 12)
cheevo_coins("Coin Catcher, Cloud Scratcher", 2, 4, 0x1b00, 0x1d00, 10)
cheevo_coins("Fur Above the Rest", 3, 3, 0x2000, 0x2200, 10)
cheevo_coins("Purrsuit of Coins", 5, 3, 0x2400, 0x2600, 11)


function cheevo_friends(title, num, points, screen_id) {
    achievement(title, format("Find one of Tama's Friends by taking a secret route on Stage {0}.", num), points,
                trigger =   once(current_stage() == num && friendly_cats_flags() == 0x01 && prev(friendly_cats_flags()) == 0x00) &&
                            trigger_when(
                                        stage_progression() == screen_id &&
                                        stage_progression() != prev(stage_progression())
                            ) &&
                            never(friendly_cats_flags() == 0x00) &&
                            never(current_stage() != num) &&
                            never(hearts() == 0x00)          
    )
}

cheevo_friends("Let's Get Mewnited", 3, 3, 0x1f00)
cheevo_friends("Friendly Mewnion", 4, 3, 0x2000)
cheevo_friends("We Stand Mewnited", 5, 3, 0x2000)


achievement("Purr-fect Battle", "Defeat any boss without taking damage.", 5,
            trigger =   (
                            once(current_stage() == 0x01 && stage_progression() == 0x1300 && stage_progression() != prev(stage_progression())) ||
                            once(current_stage() == 0x02 && stage_progression() == 0x1700 && stage_progression() != prev(stage_progression())) ||
                            once(current_stage() == 0x03 && stage_progression() == 0x1a00 && stage_progression() != prev(stage_progression())) ||
                            once(current_stage() == 0x04 && stage_progression() == 0x1b00 && stage_progression() != prev(stage_progression())) ||
                            once(current_stage() == 0x05 && stage_progression() == 0x1d00 && stage_progression() != prev(stage_progression()))
                        ) &&
                        trigger_when(current_stage() > prev(current_stage())) &&
                        never(hearts() < prev(hearts()))
)


// =========================================
//                Misc Stuff              
// =========================================

achievement("Fur-Ever Young", "Obtain an extra life.", 5,
            trigger =   current_stage() >= 0x01 &&
                        current_stage() < 0x06 &&
                        (   
                            prev(hearts() != 0x00) && 
                            continues() > prev(continues())
                        )
)

achievement("Sound the Meow-Larm", "Bring one of your friends to help you while fighting a boss.", 1,
            trigger =   (
                            current_stage() == 0x01 && stage_progression() == 0x1300 ||
                            current_stage() == 0x02 && stage_progression() == 0x1700 ||
                            current_stage() == 0x03 && stage_progression() == 0x1a00 ||
                            current_stage() == 0x04 && stage_progression() == 0x1b00 ||
                            current_stage() == 0x05 && stage_progression() == 0x1d00
                        ) &&
                        hearts() != 0x00 &&
                        fish() < prev(fish())
)