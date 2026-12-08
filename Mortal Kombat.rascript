// Mortal Kombat
// #ID = 15402

// Game States / System

function system_sega_cd_loading() => byte(0x0160C7)
function music_id() => byte(word(0x10404) + 0x100c6)
function current_arcade_fight() => byte(0x018E88)
function character_select() => high4(0x18E8D)
function stage_id() => byte(0x018E8A)
function test_your_might_block() => byte(0x018F40)
function test_your_might_animation() => byte(0x088A63)
function credits_remaining() => byte(0x018F4E)
function fatality() => byte(0x08BA20)
function double_ice_backfire_text_timer() => byte(0x08BA86)
function y_axis_screen_scroll() => word(0x08BA96)
function timer() => byte(0x08BB73)

// Player Data

function p1_score_1() => word(0x08BAAE)
function p1_score_2() => word(0x08BAAC)
function p1_rounds_won() => byte(0x08BA82)
function p2_rounds_won() => byte(0x08BA84)
function p1_health() => byte(0x08D6C4)
function p2_health() => byte(0x08D7CA)
function p1_moves() => word(0x08D70A)
function p2_moves() => word(0x08D810)
function p1_active_flag() => bit0(0x08D70E)
function p2_active_flag() => bit0(0x08D814)
function p2_taking_damage() => bit2(0x08D814)
function p1_current_character() => low4(0x18E8D)

characters = {
    "Johnny Cage": 0x01,
    "Kano": 0x02,
    "Rayden": 0x03,
    "Liu Kang": 0x04,
    "Scorpion": 0x05,
    "Sub-Zero": 0x06,
    "Sonya": 0x07,
}

function p2_current_character() => low4(0x18E8C)
function p1_true_current_character() => byte(0x08BAC4)
function p2_true_current_character() => byte(0x08BAC6)

// Settings

function settings_difficulty() => byte(0x018E58)
function settings_credits() => byte(0x018E59)
function cheats_menu_enabled() => bit0(0x018E5E)
function cheat_chop_chop() => byte(0x018F42)
function cheat_1play_chop() => byte(0x018F44)
function cheat_P1WIN() => bit0(0x018E5F)
function cheat_P2WIN() => bit1(0x018E5F)
function cheat_TURBO() => bit7(0x018E5F)

// Utility Functions

function cheat_protection() {
    return (
            never(cheat_P1WIN() > 0x00) &&
            never(cheat_P2WIN() > 0x00)
    )
}

function game_beaten() {
    return (
            current_arcade_fight() == 0x0c &&
            p1_rounds_won() == 0x02 && prev(p1_rounds_won() == 0x01)
    )
}

function p1_has_won_round() => p1_rounds_won() > prev(p1_rounds_won())

function cpu_block_or_recover() {
    return (
            never((p2_moves() == 0x0200) || (p2_moves() == 0x0201)) &&
            never(p2_moves() == 0x0303) &&
            never(p2_taking_damage() == 0x00)
    )
}


// =========================================
//            Character Endings              
// =========================================

achievement(
    title = "Johnny Cage", points = 10, type="win_condition",
    description = "Beat the game as Johnny Cage on Easy or higher.",
    id = 158375,
    trigger =   cheat_protection() &&
                never(p2_active_flag() == 0x01) && // Player 2 is controlled by the CPU
                settings_difficulty() >= 0x01 && // Easy difficulty or higher
                once(current_arcade_fight() == 0x01 && prev(current_arcade_fight() == 0x00)) && // Hitcount held for the achievement trigger
                p1_current_character() == characters["Johnny Cage"] && // Correct character for the run
                never(p1_current_character() != characters["Johnny Cage"] && p1_has_won_round()) && // QoL in case you pick a wrong character, so you don't lose your run (unless you actually play the wrong character)
                trigger_when(game_beaten()) // Won against Shang Tsung
)

achievement(
    title = "Kano", points = 10, type="win_condition",
    description = "Beat the game as Kano on Easy or higher.",
    id = 158392,
    trigger =   cheat_protection() &&
                never(p2_active_flag() == 0x01) && 
                settings_difficulty() >= 0x01 && 
                once(current_arcade_fight() == 0x01 && prev(current_arcade_fight() == 0x00)) && 
                p1_current_character() == characters["Kano"] && 
                never(p1_current_character() != characters["Kano"] && p1_has_won_round()) && 
                trigger_when(game_beaten()) 
)

achievement(
    title = "Rayden", points = 10, type="win_condition",
    description = "Beat the game as Rayden on Easy or higher.",
    id = 158423,
    trigger =   cheat_protection() &&
                never(p2_active_flag() == 0x01) && 
                settings_difficulty() >= 0x01 && 
                once(current_arcade_fight() == 0x01 && prev(current_arcade_fight() == 0x00)) && 
                p1_current_character() == characters["Rayden"] && 
                never(p1_current_character() != characters["Rayden"] && p1_has_won_round()) && 
                trigger_when(game_beaten()) 
)

achievement(
    title = "Liu Kang", points = 10, type="win_condition",
    description = "Beat the game as Liu Kang on Easy or higher.",
    id = 158429,
    trigger =   cheat_protection() &&
                never(p2_active_flag() == 0x01) && 
                settings_difficulty() >= 0x01 && 
                once(current_arcade_fight() == 0x01 && prev(current_arcade_fight() == 0x00)) && 
                p1_current_character() == characters["Liu Kang"] && 
                never(p1_current_character() != characters["Liu Kang"] && p1_has_won_round()) && 
                trigger_when(game_beaten()) 
)

achievement(
    title = "Scorpion", points = 10, type="win_condition",
    description = "Beat the game as Scorpion on Easy or higher.",
    id = 158435,
    trigger =   cheat_protection() &&
                never(p2_active_flag() == 0x01) && 
                settings_difficulty() >= 0x01 && 
                once(current_arcade_fight() == 0x01 && prev(current_arcade_fight() == 0x00)) && 
                p1_current_character() == characters["Scorpion"] && 
                never(p1_current_character() != characters["Scorpion"] && p1_has_won_round()) && 
                trigger_when(game_beaten()) 
)

achievement(
    title = "Sub-Zero", points = 10, type="win_condition",
    description = "Beat the game as Sub-Zero on Easy or higher.",
    id = 158441,
    trigger =   cheat_protection() &&
                never(p2_active_flag() == 0x01) && 
                settings_difficulty() >= 0x01 && 
                once(current_arcade_fight() == 0x01 && prev(current_arcade_fight() == 0x00)) && 
                p1_current_character() == characters["Sub-Zero"] && 
                never(p1_current_character() != characters["Sub-Zero"] && p1_has_won_round()) && 
                trigger_when(game_beaten()) 
)

achievement(
    title = "Sonya", points = 10, type="win_condition",
    description = "Beat the game as Sonya Blade on Easy or higher.",
    id = 158447,
    trigger =   cheat_protection() &&
                never(p2_active_flag() == 0x01) && 
                settings_difficulty() >= 0x01 && 
                once(current_arcade_fight() == 0x01 && prev(current_arcade_fight() == 0x00)) && 
                p1_current_character() == characters["Sonya"] && 
                never(p1_current_character() != characters["Sonya"] && p1_has_won_round()) && 
                trigger_when(game_beaten()) 
)

// =========================================
//                Challenges              
// =========================================

achievement("Flawless Victory", "Achieve a Flawless Victory.", 2,
            trigger =   cheat_protection() &&
                        never(p2_active_flag() == 0x01) &&
                        p1_health() == 0x77 &&
                        p1_has_won_round()
)

achievement("Double Flawless Victory", "Achieve a Double Flawless Victory.", 4,
            trigger =   cheat_protection() &&
                        never(p2_active_flag() == 0x01) &&
                        never(p1_rounds_won() == 0x00) &&
                        repeated(2, p1_health() == 0x77 && p1_has_won_round())
)

achievement("Four Arms Can't Save You", "Achieve a Flawless Victory against Goro.", 10,
            trigger =   cheat_protection() &&
                        never(p2_active_flag() == 0x01) &&
                        current_arcade_fight() == 0x0b &&
                        p1_health() == 0x77 &&
                        p1_has_won_round()
)

achievement("No Stealing This Soul", "Achieve a Flawless Victory against Shang Tsung.", 10,
            trigger =   cheat_protection() &&
                        never(p2_active_flag() == 0x01) &&
                        current_arcade_fight() == 0x0c &&
                        p1_health() == 0x77 &&
                        p1_has_won_round()
)

achievement("Midway to Mastery", "Achieve a high score of at least 3 million points without ever facing Reptile and using default dipswitch settings.", 5,
            trigger =   cheat_protection() &&
                        cheat_chop_chop() == 0xff &&
                        cheat_1play_chop() >= 0x03 &&
                        never(p2_active_flag() == 0x01) &&
                        stage_id() != 0x06 &&
                        once(current_arcade_fight() == 0x01 && prev(current_arcade_fight() == 0x00)) &&
                        prev(p1_score_2() != 0x0000) &&
                        prev(p1_score_2() < 0x0300) &&
                        (bcd(p1_score_1()) + (bcd(p1_score_2()) * 10000)) >= 3000000
)

achievement("Mortal Mastery", "Achieve a high score of at least 6 million points without ever facing Reptile and using default dipswitch settings.", 10,
            trigger =   cheat_protection() &&
                        cheat_chop_chop() == 0xff &&
                        cheat_1play_chop() >= 0x03 &&
                        never(p2_active_flag() == 0x01) &&
                        stage_id() != 0x06 &&
                        once(current_arcade_fight() == 0x01 && prev(current_arcade_fight() == 0x00)) &&
                        prev(p1_score_2() != 0x0000) &&
                        prev(p1_score_2() < 0x0600)  &&
                        (bcd(p1_score_1()) + (bcd(p1_score_2()) * 10000)) >= 6000000
)

achievement("The Hidden Foe", "Find and defeat Reptile.", 25,
            trigger =   cheat_protection() &&
                        never(p2_active_flag() == 0x01) &&
                        stage_id() == 0x06 &&
                        p1_rounds_won() == 0x02 && prev(p1_rounds_won() == 0x01) 
)

achievement("Kolossal Challenge", "Beat the game on Very Hard difficulty.", 25,
            trigger =   cheat_protection() &&
                        never(p2_active_flag() == 0x01) &&
                        settings_difficulty() >= 0x04 && 
                        game_beaten()
)

achievement("Kredits? What Kredits?", "Beat the game without losing a credit.", 25,
            trigger =   cheat_protection() &&
                        never(p2_active_flag() == 0x01) &&
                        never(p2_rounds_won() == 0x02 && prev(p2_rounds_won() == 0x01)) && 
                        once(current_arcade_fight() == 0x01 && character_select() == 0x08 && prev(character_select() != 0x08)) && 
                        trigger_when(game_beaten())
)

achievement("Kruzin' for a Bruzin'", "Complete a full playthrough with the Turbo Flag turned on.", 25,
            trigger =   cheat_protection() &&
                        never(p2_active_flag() == 0x01) &&
                        cheat_TURBO() == 0x01 &&
                        game_beaten()
)

// =========================================
//                Fatalities              
// =========================================

achievement("Heat-Seeking Kiss", "Perform Sonya's fatality.", 3,
            trigger =   cheat_protection() &&
                        never(p2_active_flag() == 0x01) &&
                        p1_current_character() == characters["Sonya"] && 
                        p2_health() == 0x00 &&
                        fatality() == 0x02 && prev(fatality() == 0x01)
)

achievement("Don't Lose Your Head", "Perform Johnny Cage's fatality.", 3,
            trigger =   cheat_protection() &&
                        never(p2_active_flag() == 0x01) &&
                        p1_current_character() == characters["Johnny Cage"] && 
                        p2_health() == 0x00 &&
                        fatality() == 0x02 && prev(fatality() == 0x01)
)

achievement("Spinning Right Round", "Perform Liu Kang's fatality.", 3,
            trigger =   cheat_protection() &&
                        never(p2_active_flag() == 0x01) &&
                        p1_current_character() == characters["Liu Kang"] && 
                        p2_health() == 0x00 &&
                        fatality() == 0x02 && prev(fatality() == 0x01)
)

achievement("Toasty!", "Perform Scorpion's fatality.", 3,
            trigger =   cheat_protection() &&
                        never(p2_active_flag() == 0x01) &&
                        p1_current_character() == characters["Scorpion"] && 
                        p2_health() == 0x00 &&
                        fatality() == 0x02 && prev(fatality() == 0x01)
)

achievement("AC/DC'd", "Perform Rayden's fatality.", 3,
            trigger =   cheat_protection() &&
                        never(p2_active_flag() == 0x01) &&
                        p1_current_character() == characters["Rayden"] && 
                        p2_health() == 0x00 &&
                        fatality() == 0x02 && prev(fatality() == 0x01)
)

achievement("Spine Ripper", "Perform Sub-Zero's fatality.", 3,
            trigger =   cheat_protection() &&
                        never(p2_active_flag() == 0x01) &&
                        p1_current_character() == characters["Sub-Zero"] && 
                        p2_health() == 0x00 &&
                        fatality() == 0x02 && prev(fatality() == 0x01)
)

achievement("Heart Ripper", "Perform Kano's fatality.", 3,
            trigger =   cheat_protection() &&
                        never(p2_active_flag() == 0x01) &&
                        p1_current_character() == characters["Kano"] && 
                        p2_health() == 0x00 &&
                        fatality() == 0x02 && prev(fatality() == 0x01)
)

achievement("Down You Go!", "Perform The Pit fatality.", 3,
            trigger =   cheat_protection() &&
                        never(p2_active_flag() == 0x01) &&
                        p2_health() == 0x00 &&
                        stage_id() == 0x03 &&
                        y_axis_screen_scroll() == 0x0220 && prev(y_axis_screen_scroll() != 0x0220)
)

// =========================================
//              Miscellaneous     
// =========================================

achievement("Break the Wood", "Prove your might by destroying a block of wood.", 2,
            trigger =   cheat_protection() &&
                        never(p2_active_flag() == 0x01) &&
                        test_your_might_block() == 0x00 &&
                        test_your_might_animation() == 0xf3 && prev(test_your_might_animation() == 0xf5)
)

achievement("Crack the Stone", "Prove your might by destroying a block of stone.", 3,
            trigger =   cheat_protection() &&
                        never(p2_active_flag() == 0x01) &&
                        test_your_might_block() == 0x01 &&
                        test_your_might_animation() == 0xf3 && prev(test_your_might_animation() == 0xf5)
)

achievement("Bend the Steel", "Prove your might by destroying a block of steel.", 4,
            trigger =   cheat_protection() &&
                        never(p2_active_flag() == 0x01) &&
                        test_your_might_block() == 0x02 &&
                        test_your_might_animation() == 0xf3 && prev(test_your_might_animation() == 0xf5)
)

achievement("Crush the Ruby", "Prove your might by destroying a ruby block.", 5,
            trigger =   cheat_protection() &&
                        never(p2_active_flag() == 0x01) &&
                        test_your_might_block() == 0x03 &&
                        test_your_might_animation() == 0xf3 && prev(test_your_might_animation() == 0xf5)
)

achievement("Shatter the Diamond", "Prove your might by destroying a diamond block.", 10,
            trigger =   cheat_protection() &&
                        never(p2_active_flag() == 0x01) &&
                        test_your_might_block() == 0x04 &&
                        test_your_might_animation() == 0xf3 && prev(test_your_might_animation() == 0xf5)
)

achievement("Cool Move, Genius", "As Sub-Zero, perform a Double Ice Backfire.", 1,
            trigger =   cheat_protection() &&
                        never(p2_active_flag() == 0x01) &&
                        p1_current_character() == characters["Sub-Zero"] &&
                        double_ice_backfire_text_timer() == 0xb4 && prev(double_ice_backfire_text_timer() != 0xb4) 
)

// =========================================
//                  Combos     
// =========================================

// These achievements use the prior tag because the game doesn't have a way to track hits in a combo, so I use the specific animations IDs while using the "p2_taking_damage" flag

achievement("BnB Combo: Leg Grab", "Perform a 2-hit combo as Sonya using Leg Grab.", 3,
            trigger =   cheat_protection() &&
                        never(p2_active_flag() == 0x01) &&
                        cpu_block_or_recover() &&
                        p1_current_character() == characters["Sonya"] &&
                        once(p2_taking_damage() == 0x01 && (prior(p1_moves() == 0x0600) || prior(p1_moves() == 0x010b)) && p1_moves() != prev(p1_moves())) &&
                        once(p2_taking_damage() == 0x01 && (prior(p1_moves() == 0x0117) && p1_moves() != prev(p1_moves())))
)

achievement("BnB Combo: Flying Kick", "Perform a 2-hit combo as Liu Kang using Flying Kick.", 3,
            trigger =   cheat_protection() &&
                        never(p2_active_flag() == 0x01) &&
                        cpu_block_or_recover() &&
                        p1_current_character() == characters["Liu Kang"] &&
                        once(p2_taking_damage() == 0x01 && (prior(p1_moves() == 0x010b)) && p1_moves() != prev(p1_moves())) &&
                        once(p2_taking_damage() == 0x01 && (prior(p1_moves() == 0x0306) && p1_moves() != prev(p1_moves())))
)

achievement("BnB Combo: Spear", "Perform a 3-hit combo as Scorpion using Spear.", 4,
            trigger =   cheat_protection() &&
                        never(p2_active_flag() == 0x01) &&
                        cpu_block_or_recover() &&
                        p2_moves() != 0x030a &&
                        p1_current_character() == characters["Scorpion"] &&
                        once(p2_taking_damage() == 0x01 && (prior(p1_moves() == 0x010b)) && p1_moves() != prev(p1_moves())) &&
                        once(p2_taking_damage() == 0x01 && (p1_moves() == 0x0108 && p2_health() < prev(p2_health()))) &&
                        once(p2_taking_damage() == 0x01 && (prior(p1_moves() == 0x0603) && p1_moves() != prev(p1_moves())))
)

achievement("BnB Combo: Torpedo", "Perform a 2-hit combo as Rayden using Torpedo.", 3,
            trigger =   cheat_protection() &&
                        never(p2_active_flag() == 0x01) &&
                        cpu_block_or_recover() &&
                        p2_moves() != 0x030a &&
                        p1_current_character() == characters["Rayden"] &&
                        once(p2_taking_damage() == 0x01 && (prior(p1_moves() == 0x010b)) && p1_moves() != prev(p1_moves())) &&
                        once(p2_taking_damage() == 0x01 && (p1_moves() == 0x0112 && p2_health() < prev(p2_health()) && p2_moves() == 0x00))
)

achievement("BnB Combo: Freeze and Slide", "Perform a 3-hit combo as Sub-Zero using Freeze and Slide.", 4,
            trigger =   cheat_protection() &&
                        never(p2_active_flag() == 0x01) &&
                        cpu_block_or_recover() &&
                        p2_moves() != 0x030a &&
                        p1_current_character() == characters["Sub-Zero"] &&
                        once(p2_taking_damage() == 0x01 && (prior(p1_moves() == 0x0108)) && p1_moves() != prev(p1_moves())) &&
                        once(p2_taking_damage() == 0x01 && (prior(p1_moves() == 0x0603)) && p1_moves() != prev(p1_moves())) &&
                        once(p2_taking_damage() == 0x01 && (prior(p1_moves() == 0x0116)) && p1_moves() != prev(p1_moves()))
)

achievement("BnB Combo: Cannonball", "Perform a 2-hit combo as Kano using Cannonball.", 3,
            trigger =   cheat_protection() &&
                        never(p2_active_flag() == 0x01) &&
                        cpu_block_or_recover() &&
                        p1_current_character() == characters["Kano"] &&
                        once(p2_taking_damage() == 0x01 && (prior(p1_moves() == 0x010b)) && p1_moves() != prev(p1_moves())) &&
                        once(p2_taking_damage() == 0x01 && (p1_moves() == 0x0601 && p2_health() < prev(p2_health())))
)

achievement("Alright, Let's Dance!", "As Johnny Cage, defeat Goro by only using the Split Punch attack.", 10,
            trigger =   cheat_protection() &&
                        never(p2_active_flag() == 0x01) &&
                        never(__ornext(p1_moves() != 0x010a && p1_moves() != 0x0000) && p2_taking_damage() > prev(p2_taking_damage())) &&
                        p1_current_character() == characters["Johnny Cage"] &&
                        once(p2_true_current_character() == 0x07 && p2_health() == 0x77 && p1_rounds_won() == 0x00) &&
                        trigger_when(
                                        p1_rounds_won() == 0x02 && prev(p1_rounds_won() == 0x01)
                                    )
)

// =========================================
//               Leaderboards              
// =========================================

leaderboard("MK1 - High Score", "Achieve the highest score in the MK Tournament!",
           start =  game_beaten(),
           cancel = always_false(),
           submit = always_true(),
           value = (bcd(p1_score_1()) + (bcd(p1_score_2()) * 10000)),
           format = "SCORE", lower_is_better=false
)