// Nightmare Creatures II
// #ID = 16992

// Player & Enemy Data

function general_pointer() => tbyte(0x0B16DC)
function ptr_player_data() => tbyte(0x0B9340)
    function player_hp() => word(tbyte(0x0B9340) + 0x148)
    function player_animations() => word(tbyte(0x0B9340) + 0x14c)
function ptr_enemy_data() => tbyte(0x0B934C)
    function enemy_type() => word(tbyte(0x0B934C) + 0x26)

enemies = {
    "Standard Zombie": 0x02,
    "Sickle Zombie": 0x03,
    "Chainsaw Zombie": 0x05,
    "Witch Zombie": 0x06,
    "Bulky Zombie": 0x08,
    "Hulk Zombie": 0x09,
    "Doggy Zombie": 0x0c,
    "Big Cerberus": 0x0d,
    "Bat Zombie": 0x10,
    "Octopus Zombie": 0x16,
    "Meat Cleaver Zombie": 0x19,
    "Spider Zombie": 0x1b,
    "Knife Zombie": 0x1c,
    "Long Haired Zombie": 0x1d,
}

    function enemy_hp() => word(tbyte(0x0B934C) + 0x148)   
function ptr_2nd_enemy_data() => tbyte(0x0B93A8)
    function enemy_type_alt() => word(tbyte(0x0B93A8) + 0x26)
    function enemy_type_alt_2() => word(prior(tbyte(0x0B93A8)) + 0x26)                  // This alt function is used to evaluate the prior value of the secondary enemy pointer
    function enemy_parts_alt() => byte(tbyte(tbyte(0x0B93A8) + 0x10c) + 0x78)
    function enemy_parts_alt_2() => byte(tbyte(prior(tbyte(0x0B93A8)) + 0x10c) + 0x78)  // This alt function is used to evaluate the prior value of the secondary enemy pointer
function ptr_models_and_scripts() => tbyte(0x0B93AC)
    

function current_stage() => byte(0x0B913B)
function screen_state() => byte(0x0B9294)
function total_continues() => byte(0x0B913C)
function debug_info() => byte(0x0B92F0)
function level_select_cheat() => byte(0x0B9300)
function current_streamzone() => byte(0x0B915C)
function main_menu_check() => bit0(0x0B9109)
function demo_flag() => bit6(0x0B9108)
function memory_card_load_check() => bit2(0x0B9109)
function difficulty_easy() => bit0(0xB9108)
function difficulty_normal() => bit1(0xB9108)
function difficulty_hard() => bit2(0xB9108)
function cutscene_flag() => byte(0x0B9214)


// Powerups

function powerup_regular_bullets() => byte(0x0AA83C)
function powerup_tracing_bullets() => byte(0x0AA83D)
function powerup_explosive_bullets() => byte(0x0AA83E)
function powerup_jar_of_flies() => byte(0x0AA83F)
function powerup_blazing_axe() => byte(0x0AA841)
function powerup_hell_fire() => byte(0x0AA842)
function powerup_earth_quake() => byte(0x0AA843)
function powerup_gory_spirit() => byte(0x0AA844)
function powerup_toxic() => byte(0x0AA845)
function powerup_crown_of_thorns() => byte(0x0AA846)
function powerup_gory_ultrasound() => byte(0x0AA847)


// Items

function item_flags_small_silver_key() => byte(0x0AA84A)
function item_flags_silver_key_1() => byte(0x0AA848)
function item_flags_silver_key_2() => byte(0x0AA849)
function item_flags_silver_key_3() => byte(0x0AA84E)
function item_flags_keys_on_a_ring() => byte(0x0AA84B)
function item_flags_bolt_cutter() => byte(0x0AA84D)
function item_flags_dynamite() => byte(0x0AA84C)


// Cheats

function cheat_1() => bit7(0x0B9109) // Hero Unlimited Live
function cheat_2() => bit0(0x0B910A) // Enemy Unlimited Live
function cheat_3() => bit1(0x0B910A) // Unlimited Power Up
function cheat_4() => bit2(0x0B910A) // Display Hero Live
function cheat_5() => bit3(0x0B910A) // Unlimited Continue
function cheat_6() => bit6(0x0B910B) // Kill Enemy
function bitflags_flags_1() => byte(0x0B9108)
function bitflags_flags_2() => byte(0x0B9109)
function bitflags_flags_3() => byte(0x0B910A)
function bitflags_flags_4() => byte(0x0B910B)
function player_flags_1() => byte(0x0B9140)
function bitflag_player_flags_2() => byte(0x0B9144)


// Utility Functions

function cheat_sum() => cheat_2() + cheat_3() + cheat_4() + cheat_5() + cheat_6()

function cheat_protection() {
    return(
            disable_when(
                        main_menu_check() == 0x00 &&
                        cheat_sum() >= 0x01 && prev(cheat_sum()) == 0x00
            ) &&
            disable_when(
                        main_menu_check() == 0x00 &&
                        current_stage() != 0x09 &&
                        cheat_1() == 0x01 && prev(cheat_1()) == 0x00
            )
    )
}

function level_select_protection() {
    return(
            disable_when(
                            (
                            level_select_cheat() == 0x01 &&
                            memory_card_load_check() == 0x00 &&
                            current_streamzone() != 0xff &&
                            main_menu_check() == 0x00 && prev(main_menu_check()) == 0x01
                            ), 
                        main_menu_check() == 0x01 ||
                        prev(memory_card_load_check()) == 0x01 ||
                        current_streamzone() == 0xff
            )
    )
}

function demo_and_level_reset() {
    return(
            demo_flag() == 1 ||
            main_menu_check() == 1 ||
            current_streamzone() == 0xff
    )
}

function item_sum() {
    return(
            powerup_toxic() > prev(powerup_toxic()) ||
            powerup_gory_spirit() > prev(powerup_gory_spirit()) ||
            powerup_crown_of_thorns() > prev(powerup_crown_of_thorns()) ||
            powerup_hell_fire() > prev(powerup_hell_fire()) ||
            powerup_regular_bullets() > prev(powerup_regular_bullets()) ||
            powerup_jar_of_flies() > prev(powerup_jar_of_flies()) ||
            powerup_tracing_bullets() > prev(powerup_tracing_bullets()) ||
            powerup_earth_quake() > prev(powerup_earth_quake()) ||
            powerup_gory_ultrasound() > prev(powerup_gory_ultrasound()) ||
            powerup_blazing_axe() > prev(powerup_blazing_axe()) ||
            powerup_explosive_bullets() > prev(powerup_explosive_bullets())
    )
} 

function fatality_check() => player_animations() == 0x133b && player_animations() != prev(player_animations())

function stage_complete() => screen_state() == 0x0b && screen_state() != prev(screen_state())


// =========================================
//              Progression              
// =========================================

function achiev_progression_any(title, number, points) {
    achievement(title, format("Finish Stage {0} on any difficulty.", number + 1), points, type = "progression",
                trigger =   cheat_protection() && 
                            level_select_protection() &&
                            current_stage() == number &&
                            stage_complete()
    )
}

achiev_progression_any("Stepping Out of Your Lair", 0, 10)
achiev_progression_any("Your Time Has Come", 1, 10)
achiev_progression_any("A Century Long Burden", 2, 10)
achiev_progression_any("It's About Time You Showed Up", 3, 10)
achiev_progression_any("Date at the Cinema", 4, 10)
achiev_progression_any("Conquering the Temple of Knowledge", 5, 10)
achiev_progression_any("Shouldn't Have Crossed My Path", 6, 10)
achiev_progression_any("Hot on Crowley's Tracks", 7, 10)

achievement("Savoring the Brief Taste of Victory", "Finish Stage 9 on any difficulty.", 25, type = "win_condition",
            trigger =   cheat_protection() && 
                        level_select_protection() &&
                        current_stage() == 0x09 &&
                        cutscene_flag() == 0x00 && prev(cutscene_flag()) == 0x01
)


function achiev_progression_hard(title, number, points) {
    achievement(title, format("Finish Stage {0} on Hard difficulty.", number + 1), points,
                trigger =   cheat_protection() && 
                            level_select_protection() &&
                            difficulty_hard() == 1 &&
                            current_stage() == number &&
                            stage_complete()
    )
}

achiev_progression_hard("Your Nightmare Is Just About to Begin", 0, 25)
achiev_progression_hard("Time for Revenge", 1, 25)
achiev_progression_hard("Crowley Will Not Escape His Fate", 2, 25)
achiev_progression_hard("It's About Time I Take My Leave", 3, 25)
achiev_progression_hard("Worst Date Ever", 4, 25)
achiev_progression_hard("The True Face of Crowley's Destructive Madness", 5, 25)
achiev_progression_hard("Cross My Heart and Hope You Die", 6, 25)
achiev_progression_hard("Should Have Just Taken a Bus", 7, 25)

achievement("Till the Bitter End", "Finish Stage 9 on Hard difficulty.", 25,
            trigger =   cheat_protection() && 
                        level_select_protection() &&
                        difficulty_hard() == 0x01 &&
                        current_stage() == 0x09 &&
                        cutscene_flag() == 0x00 && prev(cutscene_flag()) == 0x01
)


// =========================================
//               Challenges              
// =========================================

function achiev_collectibles(title, amount, stage_num, points) {
    achievement(title, format("Collect {0} items on Stage {1} in a single run.", amount, stage_num + 1), points,
                trigger =   cheat_protection() && 
                            level_select_protection() &&
                            measured(tally(amount, 
                                                never(current_stage() != stage_num) && 
                                                never(main_menu_check() == 0x01) && 
                                                never(current_streamzone() == 0xff) && 
                                                item_sum()
                                          )
                            )
    )
}

achiev_collectibles("Hospital Heist", 11, 0, 5)
achiev_collectibles("London Looting", 16, 1, 10)
achiev_collectibles("Sewer Swiping", 7, 2, 5)
achiev_collectibles("Clock Tower Thieving", 15, 3, 10)
achiev_collectibles("Pilfering Paris", 15, 4, 10)
achiev_collectibles("Curating from the Museum", 7, 5, 5)
achiev_collectibles("Grave Robber", 8, 6, 5)
achiev_collectibles("Collecting from the Catacombs", 16, 7, 10)
achiev_collectibles("Eiffel Tower Embezzling", 13, 8, 10)


achievement("The Morgue Is Full", "Perform a fatality on every unique enemy that can be found on Stage 1 in a single run.", 5,
            trigger =   cheat_protection() && 
                        level_select_protection() &&
                        measured(tally(4, 
                                        once(never(demo_and_level_reset()) && never(current_stage() != 0) && enemy_type() == enemies["Standard Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 0) && enemy_type() == enemies["Witch Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 0) && enemy_type() == enemies["Bulky Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 0) && enemy_type() == enemies["Doggy Zombie"] && fatality_check())
                                      )
                        )
)

achievement("Call Me Jack the Ripper", "Perform a fatality on every unique enemy that can be found on Stage 2 in a single run.", 5,
            trigger =   cheat_protection() && 
                        level_select_protection() &&
                        measured(tally(6, 
                                        once(never(demo_and_level_reset()) && never(current_stage() != 1) && enemy_type() == enemies["Standard Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 1) && enemy_type() == enemies["Chainsaw Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 1) && enemy_type() == enemies["Witch Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 1) && enemy_type() == enemies["Bulky Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 1) && enemy_type() == enemies["Doggy Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 1) && enemy_type() == enemies["Knife Zombie"] && fatality_check())
                                      )
                        )
)

achievement("Sewer Slaughter", "Perform a fatality on every unique enemy that can be found on Stage 3 in a single run.", 5,
            trigger =   cheat_protection() && 
                        level_select_protection() &&
                        measured(tally(5, 
                                        once(never(demo_and_level_reset()) && never(current_stage() != 2) && enemy_type() == enemies["Standard Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 2) && enemy_type() == enemies["Chainsaw Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 2) && enemy_type() == enemies["Witch Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 2) && enemy_type() == enemies["Doggy Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 2) && enemy_type() == enemies["Knife Zombie"] && fatality_check())
                                      )
                        )
)

achievement("Their Time Was Up", "Perform a fatality on every unique enemy that can be found on Stage 4 in a single run.", 4,
            trigger =   cheat_protection() && 
                        level_select_protection() &&
                        measured(tally(4, 
                                        once(never(demo_and_level_reset()) && never(current_stage() != 3) && enemy_type() == enemies["Standard Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 3) && enemy_type() == enemies["Witch Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 3) && enemy_type() == enemies["Octopus Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 3) && enemy_type() == enemies["Bulky Zombie"] && fatality_check())
                                      )
                        )
)

achievement("Paris Perishes", "Perform a fatality on every unique enemy that can be found on Stage 5 in a single run.", 10,
            trigger =   cheat_protection() && 
                        level_select_protection() &&
                        measured(tally(7, 
                                        once(never(demo_and_level_reset()) && never(current_stage() != 4) && enemy_type() == enemies["Knife Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 4) && enemy_type() == enemies["Doggy Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 4) && enemy_type() == enemies["Bulky Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 4) && enemy_type() == enemies["Chainsaw Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 4) && enemy_type() == enemies["Hulk Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 4) && enemy_type() == enemies["Standard Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 4) && enemy_type() == enemies["Meat Cleaver Zombie"] && fatality_check())
                                      )
                        )
)

achievement("Gallery of the Fallen", "Perform a fatality on every unique enemy that can be found on Stage 6 in a single run.", 5,
            trigger =   cheat_protection() && 
                        level_select_protection() &&
                        measured(tally(5, 
                                        once(never(demo_and_level_reset()) && never(current_stage() != 5) && enemy_type() == enemies["Standard Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 5) && enemy_type() == enemies["Witch Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 5) && enemy_type() == enemies["Chainsaw Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 5) && enemy_type() == enemies["Spider Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 5) && enemy_type() == enemies["Knife Zombie"] && fatality_check())
                                      )
                        )
)

achievement("Fighting Me Was a Grave Mistake", "Perform a fatality on every unique enemy that can be found on Stage 7 in a single run.", 5,
            trigger =   cheat_protection() && 
                        level_select_protection() &&
                        measured(tally(4, 
                                        once(never(demo_and_level_reset()) && never(current_stage() != 6) && enemy_type() == enemies["Standard Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 6) && enemy_type() == enemies["Witch Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 6) && enemy_type() == enemies["Knife Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 6) && enemy_type() == enemies["Long Haired Zombie"] && fatality_check())
                                      )
                        )
)

achievement("Crushing the Catacombs", "Perform a fatality on every unique enemy that can be found on Stage 8 in a single run.", 5,
            trigger =   cheat_protection() && 
                        level_select_protection() &&
                        measured(tally(5, 
                                        once(never(demo_and_level_reset()) && never(current_stage() != 7) && enemy_type() == enemies["Standard Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 7) && enemy_type() == enemies["Bulky Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 7) && enemy_type() == enemies["Chainsaw Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 7) && enemy_type() == enemies["Hulk Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 7) && enemy_type() == enemies["Long Haired Zombie"] && fatality_check())
                                      )
                        )
)

achievement("Emptying the Eiffel Tower", "Perform a fatality on every unique enemy that can be found on Stage 9 in a single run.", 5,
            trigger =   cheat_protection() && 
                        level_select_protection() &&
                        measured(tally(6, 
                                        once(never(demo_and_level_reset()) && never(current_stage() != 8) && enemy_type() == enemies["Chainsaw Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 8) && enemy_type() == enemies["Standard Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 8) && enemy_type() == enemies["Octopus Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 8) && enemy_type() == enemies["Bulky Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 8) && enemy_type() == enemies["Hulk Zombie"] && fatality_check()),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 8) && enemy_type() == enemies["Spider Zombie"] && fatality_check())
                                      )
                        )
)

// =========================================
//                  Misc              
// =========================================

achievement("Therapeutical Training", "While in Therapy, perform every move available in order to prepare yourself for this journey. Usage of cheats will block all achievements, and level select is only allowed if you use it to spawn at the start of a level!", 2,
            trigger =   cheat_protection() && 
                        level_select_protection() &&
                        measured(tally(5,
                                        once(never(demo_and_level_reset()) && never(current_stage() != 9) && player_animations() == 0x070f && enemy_hp() < prev(enemy_hp())),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 9) && player_animations() == 0x0713 && enemy_hp() < prev(enemy_hp())),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 9) && player_animations() == 0x081c && enemy_hp() < prev(enemy_hp())),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 9) && player_animations() == 0x0a25 && enemy_hp() < prev(enemy_hp())),
                                        once(never(demo_and_level_reset()) && never(current_stage() != 9) && fatality_check())
                                      )
                        )
)

achievement("Might Want to Call a Doctor for That", "Perform a Fatality on the final enemy of Stage 1.", 3,
            trigger =   cheat_protection() && 
                        level_select_protection() &&
                        current_stage() == 0 &&
                        enemy_type() == enemies["Big Cerberus"] &&
                        fatality_check()
)

achievement("Not Quite Cerberus", "Kill a Zombie Hound by chopping off its head.", 2,
            trigger =   cheat_protection() && 
                        level_select_protection() &&
                        (
                            once(never(ptr_enemy_data() == 0x00 && player_animations() == 0x00) && ptr_enemy_data() != 0x00 && enemy_type_alt() == enemies["Doggy Zombie"]) &&
                            enemy_parts_alt() == 0x01 &&
                            enemy_parts_alt() != prev(enemy_parts_alt())
                            ||
                            once(never(ptr_enemy_data() == 0x00 && player_animations() == 0x00) && ptr_enemy_data() != 0x00 && enemy_type_alt_2() == enemies["Doggy Zombie"]) &&
                            enemy_parts_alt_2() == 0x01 &&
                            enemy_parts_alt_2() != prev(enemy_parts_alt_2())
                        )
                        
)

achievement("Guess You Won't Need That Anymore", "Kill a Sickle Zombie by removing all of its limbs, head and chopping them in half.", 2,
            trigger =   cheat_protection() && 
                        level_select_protection() &&
                        (
                            once(never(ptr_enemy_data() == 0x00 && player_animations() == 0x00) && ptr_enemy_data() != 0x00 && enemy_type_alt() == enemies["Sickle Zombie"]) &&
                            enemy_parts_alt() == 0x0f &&
                            enemy_parts_alt() != prev(enemy_parts_alt())
                            ||
                            once(never(ptr_enemy_data() == 0x00 && player_animations() == 0x00) && ptr_enemy_data() != 0x00 && enemy_type_alt_2() == enemies["Sickle Zombie"]) &&
                            enemy_parts_alt_2() == 0x0f &&
                            enemy_parts_alt_2() != prev(enemy_parts_alt_2())
                        )
)


// =========================================
//                Extra Rooms              
// =========================================

achievement("Electroconvulsive Therapy", "Find a secret room on Stage 1 and hit the switch for the electric chair. No rest for the wicked.", 2,
            trigger =   cheat_protection() && 
                        level_select_protection() &&
                        current_stage() == 0 &&
                        current_streamzone() == 0x7a &&
                        player_animations() == 0x184d &&
                        player_animations() != prev(player_animations())
)

achievement("Well, It's Not Going to Move Itself", "Find a secret room on Stage 2 by pushing a bookshelf out of the way. I wonder what was the purpose of this room...", 2,
            trigger =   cheat_protection() && 
                        level_select_protection() &&
                        current_stage() == 1 &&
                        __ornext(current_streamzone() == 0x2d || current_streamzone() == 0x2e) &&
                        player_animations() == 0x184c &&
                        player_animations() != prev(player_animations())
)

achievement("Wonder What's Inside?", "Open an extra room with a singular crate on Stage 3. Did you get lucky when breaking it?", 2,
            trigger =   cheat_protection() && 
                        level_select_protection() &&
                        current_stage() == 2 &&
                        current_streamzone() == 0x26 &&
                        player_animations() == 0x184c &&
                        player_animations() != prev(player_animations())
)

achievement("No Room Left Behind", "Open an extra storage room on Stage 4. Was the backtrack worth it?", 3,
            trigger =   cheat_protection() && 
                        level_select_protection() &&
                        current_stage() == 3 &&
                        current_streamzone() == 0x54 &&
                        player_animations() == 0x184c &&
                        player_animations() != prev(player_animations())
)

achievement("Just like Zelda", "Find a secret room on Stage 8 by exploding a wall. Now THAT was well hidden!", 3,
            trigger =   cheat_protection() && 
                        level_select_protection() &&
                        current_stage() == 7 &&
                        __ornext(current_streamzone() == 0x5a || current_streamzone() == 0x5b) &&
                        player_animations() == 0x184c &&
                        player_animations() != prev(player_animations())
)

// =========================================
//              Leaderboard              
// =========================================

leaderboard("CHEATS ACTIVE - ACHIEVEMENTS DISABLED", "Restart your game in order to be eligible for achievements!",
           start =  (
                        main_menu_check() == 0x00 && 
                        cheat_sum() >= 0x01 && 
                        prev(cheat_sum()) == 0x00 &&
                        disable_when(
                                    (
                                    once(
                                        main_menu_check() == 0x00 &&
                                        cheat_sum() >= 0x01 && prev(cheat_sum()) == 0x00
                                        ) && 
                                    tally(3, always_true()) 
                                    )
                        )
                    ) 
                    || 
                    (
                        main_menu_check() == 0x00 && 
                        current_stage() != 0x09 && 
                        cheat_1() == 0x01 && prev(cheat_1()) == 0x00 &&
                        disable_when(
                                    (
                                    once(
                                        main_menu_check() == 0x00 &&
                                        current_stage() != 0x09 &&
                                        cheat_1() == 0x01 && prev(cheat_1()) == 0x00
                                        ) && 
                                    tally(3, always_true()) 
                                    )
                        )
                    ),
           cancel = always_false(),
           submit = always_true(),
           value = 1,
           format = "VALUE", lower_is_better=false
)

// =========================================
//             Rich Presence              
// =========================================

StgLookup = {
    0x00: "escaping the Hospital",
    0x01: "exploring London",
    0x02: "navigating the Sewers",
    0x03: "near the Clock Tower",
    0x04: "exploring Paris",
    0x05: "exploring the Museum",
    0x06: "lurking in a Cemetery",
    0x07: "lost in the Catacombs",
    0x08: "ascending the Eiffel Tower",
    0x09: "practicing in Therapy",
}

DiffLookup = {
    0x01: "Easy",
    0x02: "Normal",
    0x04: "Hard",
}

// Cheat Protection Warning
rich_presence_conditional_display(
    once(
        main_menu_check() == 0x00 &&
        cheat_sum() >= 0x01 && prev(cheat_sum()) == 0x00
    ) 
    ||
    once(
        main_menu_check() == 0x00 &&
        current_stage() != 0x09 &&
        cheat_1() == 0x01 && prev(cheat_1()) == 0x00
    ),
    "CHEATS ACTIVATED - RESTART YOUR GAME TO EARN ACHIEVEMENTS"
)

// Menus and Demos
rich_presence_conditional_display(
    main_menu_check() == 1, 
    "Main menu"
)
rich_presence_conditional_display(
    demo_flag() == 1 ||
    current_stage() == 0 &&
    current_streamzone() == 0 &&
    cutscene_flag() == 0, 
    "Watching the intro or demo gameplay"
)

// Therapy Gameplay
rich_presence_conditional_display(
    main_menu_check() == 0 &&
    current_streamzone() != 0xff &&
    current_stage() == 0x09,
    "Wallace is {0}",
    rich_presence_lookup("Stage", current_stage(), StgLookup)
)

// Main Gameplay
rich_presence_conditional_display(
    main_menu_check() == 0 &&
    current_streamzone() != 0xff,
    "Wallace is {0} (Stage {1}) on {2} difficulty",
    rich_presence_lookup("Stage", current_stage(), StgLookup),
    rich_presence_macro("Number", current_stage() + 1),
    rich_presence_lookup("Difficulty", bitflags_flags_1() & 0x07, DiffLookup)
)

// Ending
rich_presence_conditional_display(
    cutscene_flag() == 0 &&
    current_stage() == 9, 
    "Watching the ending sequence and credits"
)

// Generic Cutscene
rich_presence_conditional_display(
    cutscene_flag() == 0, 
    "Watching a cutscene"
)

// Default
rich_presence_display("Loading...")


