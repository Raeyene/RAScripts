// Gunstar Heroes
// #ID = 12624

// Settings

function shot_type() => byte(0x000380)
function second_shot_type() => byte(0x000381)
function options_config() => byte(0x0003A8)
function options_difficulty() => byte(0x0003C4)


// Game States

function screen_id() => byte(0x000382)
        SCREEN_SEGA_LOGO = 0x0b
        SCREEN_TITLE = 0x0a
        SCREEN_OPTIONS = 0x10
        SCREEN_CONTINUE = 0x2c
        SCREEN_LAB = 0x18
        STAGE_1_CLEAR = 0x04
        STAGE_2_CLEAR = 0x2a
        STAGE_3_CLEAR = 0x2d
        STAGE_4_CLEAR = 0x11
        STAGE_5_1_CLEAR = 0x00
        STAGE_5_2_CLEAR = 0x28

function music_id() => byte(0x000836)
        BGM_VICTORY_JINGLE = 0x0d


// Game Info

function invincibility_frames() => byte(0x00040B)
function player_health() => byte(0x000416)
function character_position_y_axis() => byte(0x000404)
function character_position_x_axis() => byte(0x000405)
function current_slot2_weapon() => byte(0x0009e9)
function current_weapon() => byte(0x0009ec)
        WEP_FORCE = 0x01
        WEP_LIGHTNING = 0x02
        WEP_FIRE = 0x03
        WEP_CHASER = 0x04
        WEP_FORCE_FORCE = 0x05
        WEP_FORCE_LIGHTNING = 0x06
        WEP_FORCE_FIRE = 0x07
        WEP_FORCE_CHASER = 0x08
        WEP_LIGHTNING_LIGHTNING = 0x09 
        WEP_LIGHTNING_FIRE = 0x0a
        WEP_LIGHTNING_CHASER = 0x0b
        WEP_FIRE_FIRE = 0x0c
        WEP_FIRE_CHASER = 0x0d
        WEP_CHASER_CHASER = 0x0e

function current_boss_hp() => word(0x000399)


//Utility Functions

function not_in_game() => screen_id() == SCREEN_CONTINUE || screen_id() == SCREEN_OPTIONS || screen_id() == SCREEN_TITLE

function any_level_complete() { 
    return(
            __ornext(screen_id() == STAGE_1_CLEAR || screen_id() == STAGE_2_CLEAR || screen_id() == STAGE_3_CLEAR || screen_id() == STAGE_4_CLEAR || screen_id() == STAGE_5_1_CLEAR || screen_id() == STAGE_5_2_CLEAR) &&
            music_id() == BGM_VICTORY_JINGLE &&
            prev(music_id()) != BGM_VICTORY_JINGLE 
    )
}

function game_start() => screen_id() == SCREEN_LAB && prev(screen_id()) == SCREEN_TITLE

function run_start() => __ornext(screen_id() == 0x03 || screen_id() == 0x2a || screen_id() == 0x06) && prev(screen_id()) <= 0x02


// =========================================
//                Progression              
// =========================================

achievement("Ancient Ruins", "Defeat Pinky Roader and complete Stage 1.", 5, type = "progression",
            trigger =   screen_id() == STAGE_1_CLEAR &&
                        music_id() == BGM_VICTORY_JINGLE && prev(music_id()) != BGM_VICTORY_JINGLE
)

achievement("Underground Mine", "Defeat Seven Force and complete Stage 2.", 5, type = "progression",
            trigger =   screen_id() == STAGE_2_CLEAR &&
                        music_id() == BGM_VICTORY_JINGLE && prev(music_id()) != BGM_VICTORY_JINGLE
)

achievement("Air Battleship", "Defeat Orange and complete Stage 3.", 5, type = "progression",
            trigger =   screen_id() == STAGE_3_CLEAR &&
                        music_id() == BGM_VICTORY_JINGLE && prev(music_id()) != BGM_VICTORY_JINGLE
)

achievement("Yellow's Rescue", "Defeat Smash Daisaku and complete Stage 4.", 10, type = "progression",
            trigger =   screen_id() == STAGE_4_CLEAR &&
                        music_id() == BGM_VICTORY_JINGLE && prev(music_id()) != BGM_VICTORY_JINGLE
)

achievement("The Final Battle - Part 1", "Defeat Core Guard System and complete the first half of Stage 5.", 5, type = "progression",
            trigger =   screen_id() == STAGE_5_1_CLEAR &&
                        music_id() == BGM_VICTORY_JINGLE && prev(music_id()) != BGM_VICTORY_JINGLE
)

achievement("The Final Battle - Part 2", "Defeat Golden Silver and complete the second half of Stage 5.", 10, type = "win_condition",
            trigger =   screen_id() == STAGE_5_2_CLEAR &&
                        music_id() == BGM_VICTORY_JINGLE && prev(music_id()) != BGM_VICTORY_JINGLE
)


// =========================================
//               Miscellaneous              
// =========================================

achievement("Double Force", "Acquire the Force + Force combo, then finish a level having it equipped.", 5,
            trigger =   current_weapon() == WEP_FORCE_FORCE &&
                        any_level_complete()
)

achievement("Storm Breaker", "Acquire the Force + Lightning combo, then finish a level having it equipped.", 5,
            trigger =   current_weapon() == WEP_FORCE_LIGHTNING &&
                        any_level_complete()
)

achievement("Flame Authority", "Acquire the Force + Fire combo, then finish a level having it equipped.", 5,
            trigger =   current_weapon() == WEP_FORCE_FIRE &&
                        any_level_complete()
)

achievement("Homing Power", "Acquire the Force + Chaser combo, then finish a level having it equipped.", 5,
            trigger =   current_weapon() == WEP_FORCE_CHASER &&
                        any_level_complete()
)

achievement("Twin Bolts", "Acquire the Lightning + Lightning combo, then finish a level having it equipped.", 5,
            trigger =   current_weapon() == WEP_LIGHTNING_LIGHTNING &&
                        any_level_complete()
)

achievement("Shock and Flame", "Acquire the Lightning + Fire combo, then finish a level having it equipped.", 5,
            trigger =   current_weapon() == WEP_LIGHTNING_FIRE &&
                        any_level_complete()
)

achievement("Thunder Tracker", "Acquire the Lightning + Chaser combo, then finish a level having it equipped.", 5,
            trigger =   current_weapon() == WEP_LIGHTNING_CHASER &&
                        any_level_complete()
)

achievement("Inferno", "Acquire the Fire + Fire combo, then finish a level having it equipped.", 5,
            trigger =   current_weapon() == WEP_FIRE_FIRE &&
                        any_level_complete()
)

achievement("Blazing Pursuit", "Acquire the Fire + Chaser combo, then finish a level having it equipped.", 5,
            trigger =   current_weapon() == WEP_FIRE_CHASER &&
                        any_level_complete()
)

achievement("Homing Havoc", "Acquire the Chaser + Chaser combo, then finish a level having it equipped.", 5,
            trigger =   current_weapon() == WEP_CHASER_CHASER &&
                        any_level_complete()
)


// =========================================
//                Challenges              
// =========================================

achievement("Locked and Loaded", "Starting from the title screen, finish the first three levels using fixed shot without dying.", 10,
            trigger =   never(not_in_game()) &&
                        once(game_start()) &&
                        measured(tally(3,
                                    __ornext(screen_id() == STAGE_1_CLEAR || screen_id() == STAGE_2_CLEAR || screen_id() == STAGE_3_CLEAR) && 
                                    shot_type() == 0x01 && 
                                    music_id() == BGM_VICTORY_JINGLE && prev(music_id()) != BGM_VICTORY_JINGLE
                                ),
                                once(game_start())
                        )
)

achievement("Free as a Bird", "Starting from the title screen, finish the first three levels using free shot without dying.", 10,
            trigger =   never(not_in_game()) &&
                        once(game_start()) &&
                        measured(repeated(3,
                                    __ornext(screen_id() == STAGE_1_CLEAR || screen_id() == STAGE_2_CLEAR || screen_id() == STAGE_3_CLEAR) && 
                                    shot_type() == 0x00 && 
                                    music_id() == BGM_VICTORY_JINGLE && prev(music_id()) != BGM_VICTORY_JINGLE
                                ),
                                once(game_start())
                        )
)

achievement("Only Chumps Use Fancy Weapons", "Starting from the title screen, finish the first three levels using only one element without dying.", 10,
            trigger =   never(not_in_game()) &&
                        once(game_start()) &&
                        measured(repeated(3,
                                    __ornext(screen_id() == STAGE_1_CLEAR || screen_id() == STAGE_2_CLEAR || screen_id() == STAGE_3_CLEAR) && 
                                    current_weapon() <= 0x04 && 
                                    current_slot2_weapon() == 0x00 &&
                                    music_id() == BGM_VICTORY_JINGLE && prev(music_id()) != BGM_VICTORY_JINGLE
                                ),
                                once(game_start())
                        )
)

achievement("The Perfect Soldier", "Beat the game without dying on Normal or higher.", 25,
            trigger =   never(not_in_game()) &&
                        once(game_start() && options_difficulty() >= 0x01) &&
                        trigger_when(
                                screen_id() == STAGE_5_2_CLEAR &&
                                music_id() == BGM_VICTORY_JINGLE && prev(music_id()) != BGM_VICTORY_JINGLE 
                        )
)

achievement("The Ultimate Soldier", "Beat the game on Hard difficulty.", 50,
            trigger =   never(screen_id() == SCREEN_OPTIONS || screen_id() == SCREEN_TITLE) &&
                        once(game_start() && options_difficulty() == 0x02) &&
                        trigger_when(
                                screen_id() == STAGE_5_2_CLEAR &&
                                music_id() == BGM_VICTORY_JINGLE && prev(music_id()) != BGM_VICTORY_JINGLE 
                        )
)

achievement("35 Minutes to Save the World", "Beat the game in under 35 minutes on Normal or higher.", 25,
            trigger =   once(run_start() && options_difficulty() >= 0x01) &&
                        never(tally(126000,  once(run_start()) && always_true())) &&
                        never(screen_id() == SCREEN_SEGA_LOGO) &&
                        trigger_when(
                                screen_id() == STAGE_5_2_CLEAR &&
                                music_id() == BGM_VICTORY_JINGLE && prev(music_id()) != BGM_VICTORY_JINGLE 
                        )
)


// =========================================
//              Leaderboards              
// =========================================

leaderboard("Full Game Run - Easy (RTA)", "Fastest clear time for a full game run on Easy difficulty! Timer starts once you pick your first stage.",
            start =     options_difficulty() == 0x00 && 
                        run_start(),
            cancel =    screen_id() == SCREEN_SEGA_LOGO,
            submit =    screen_id() == STAGE_5_2_CLEAR &&
                        music_id() == BGM_VICTORY_JINGLE && prev(music_id()) != BGM_VICTORY_JINGLE,
            value =     always_true(),
            format =    "FRAMES", lower_is_better=true
)

leaderboard("Full Game Run - Normal (RTA)", "Fastest clear time for a full game run on Normal difficulty! Timer starts once you pick your first stage.",
            start =     options_difficulty() == 0x01 && 
                        run_start(),
            cancel =    screen_id() == SCREEN_SEGA_LOGO,
            submit =    screen_id() == STAGE_5_2_CLEAR &&
                        music_id() == BGM_VICTORY_JINGLE && prev(music_id()) != BGM_VICTORY_JINGLE,
            value =     always_true(),
            format =    "FRAMES", lower_is_better=true
)

leaderboard("Full Game Run - Hard (RTA)", "Fastest clear time for a full game run on Hard difficulty! Timer starts once you pick your first stage.",
            start =     options_difficulty() == 0x02 && 
                        run_start(),
            cancel =    screen_id() == SCREEN_SEGA_LOGO,
            submit =    screen_id() == STAGE_5_2_CLEAR &&
                        music_id() == BGM_VICTORY_JINGLE && prev(music_id()) != BGM_VICTORY_JINGLE,
            value =     always_true(),
            format =    "FRAMES", lower_is_better=true
)