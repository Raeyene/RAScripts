// ~Homebrew~ Maiden's Extreme Fist 'BUN-GA-RUA'
// #ID = 33986

// Items or Resources
function story_mode_items() => byte(0x002FC0)
function money() => word(0x002FC2)
function food_amount_shoyu_ramen() => byte(0x002FC4)
function food_amount_chow_mein() => byte(0x002FC5)
function food_amount_red_hot_ramen() => byte(0x002FC6)
function food_amount_chilled_noodes() => byte(0x002FC7)

function current_oolong_tea() => byte(0x002FCB)
function food_effect_timer() => tbyte(0x003131)


// Stages
function stage_background() => byte(0x002FC8)
function current_stage_simple() => byte(0x002FE0)
function rest_simple() => byte(0x002FE1)
function room_id() => byte(0x002FFF)
    STAGE1_YEN_CHIN = 0x2A
    STAGE2_EARTH_QUAKER = 0x32
    STAGE2_SOLID_NOODLE = 0x12
    STAGE3_STRANGE_POMP = 0x02
    STAGE3_DAO_HUA = 0x12
    STAGE4_RAMEN_ZOMBIE_1 = 0x14
    STAGE4_RAMEN_ZOMBIE_2 = 0x32
    STAGE4_QIGONG = 0x3A
    STAGE4_ZOMBIE_Z = 0x0C
    STAGE5_DU_HUA = 0x0A
    STAGE5_VOID = 0x05
    STAGE6_DAGERU = 0x02
    STAGE6_ADEPT = 0x3A
    STAGE7_LIAN_GAH = 0x32


function teleport_stages() => byte(0x003014)
    TRAINING_JUMP = 0x05
    TRAINING_PUNCH = 0x03
    TRAINING_UPWARDS_KICK = 0x02
    TRAINING_SWEEP = 0x04
    TRAINING_JUMPING_KICK = 0x06
    STAGE2_CHALLENGE_NOODLE = 0x07
    STAGE3_CHALLENGE_NOODLE = 0x07
    STAGE4_CHALLENGE_TEA = 0x0d
    STAGE4_CHALLENGE_MASTER = 0x08 
    STAGE5_CHALLENGE_MASTER1 = 0x0b
    STAGE5_CHALLENGE_MASTER2 = 0x09
    STAGE6_CHALLENGE_MASTER = 0x0a
    STAGE6_CHALLENGE_TEA = 0x0d


// Player or NPC Stats
function player_health() => byte(0x002FD2)
function max_health_value() => byte(0x002FD1)
function lenght_oolong_tea_bar() => byte(0x002FCA)
function lenght_health_bar() => byte(0x002FD0)
function henchmen_health() => byte(0x003030)
function current_food() => byte(0x003136)
    RAMEN_SHOYU = 0x00
    RAMEN_CHOW_MEIN = 0x01
    RAMEN_RED_HOT = 0x02
    RAMEN_CHILLED_NOODLES = 0x03

function high_score_X0000000() => bcd(low4(0x00c0b6))
function high_score_0XX00000() => bcd(byte(0x00c0b7))
function high_score_000XX000() => bcd(byte(0x00c0b8))
function high_score_00000XX0() => bcd(byte(0x00c0b9))

// Progression or Modes
function game_state() => byte(0x002FC9)
function steps_completed_in_training() => byte(0x003013)
function simple_mode_bonus_1_enemy_killcount_score() => byte(0x003156)
function simple_mode_bonus_1_enemy_killcount_target() => byte(0x003157)
function story_mode_lee_training_move_timer() => byte(0x003161)
function game_mode() => byte(0x00337F)


// In-game Check
function in_game_check() => byte(0x00314D)


// =========================================
//              Progression              
// =========================================

achievement("He Whom the Heavens Lift", "Learn how to perform a Jump from the ghost of an old kung-fu master.", 1, type = "progression",
            trigger =   game_mode() == 0x10 &&
                        in_game_check() == 0x01 &&
                        stage_background() == 0x01 &&
                        teleport_stages() == TRAINING_JUMP &&
                        steps_completed_in_training() == 0x03 && prev(steps_completed_in_training()) == 0x02
)

achievement("He Whom the Fist Obeys", "Learn how to perform a Punch from the ghost of an old kung-fu master.", 2, type = "progression",
            trigger =   game_mode() == 0x10 &&
                        in_game_check() == 0x01 &&
                        stage_background() == 0x01 &&
                        teleport_stages() == TRAINING_PUNCH &&
                        steps_completed_in_training() == 0x03 && prev(steps_completed_in_training()) == 0x02
)

achievement("He Whom the Skies Acknowledge", "Learn how to perform a High Kick from the ghost of an old kung-fu master.", 2, type = "progression",
            trigger =   game_mode() == 0x10 &&
                        in_game_check() == 0x01 &&
                        stage_background() == 0x01 &&
                        teleport_stages() == TRAINING_UPWARDS_KICK &&
                        steps_completed_in_training() == 0x03 && prev(steps_completed_in_training()) == 0x02
)

achievement("Shaolin Stinker", "Defeat Yen Chin and complete Stage 1.", 5, type = "progression",
            trigger =   game_mode() == 0x10 &&
                        in_game_check() == 0x01 &&
                        stage_background() == 0x01 &&
                        room_id() == STAGE1_YEN_CHIN &&
                        henchmen_health() == 0x00 && prev(henchmen_health()) != 0x00
)

achievement("He Whom the Earth Supports", "Learn how to perform a Low Kick from the ghost of an old kung-fu master.", 3, type = "progression",
            trigger =   game_mode() == 0x10 &&
                        in_game_check() == 0x01 &&
                        stage_background() == 0x02 &&
                        teleport_stages() == TRAINING_SWEEP &&
                        steps_completed_in_training() == 0x03 && prev(steps_completed_in_training()) == 0x02
)

achievement("Shake It Off", "Defeat Earth Quaker on Stage 2.", 5, type = "progression",
            trigger =   game_mode() == 0x10 &&
                        in_game_check() == 0x01 &&
                        stage_background() == 0x02 &&
                        room_id() == STAGE2_EARTH_QUAKER &&
                        henchmen_health() == 0x00 && prev(henchmen_health()) != 0x00
)

achievement("\"Kept You Craving, Huh?\"", "Defeat Solid Noodle and complete Stage 2.", 10, type = "progression",
            trigger =   game_mode() == 0x10 &&
                        in_game_check() == 0x01 &&
                        stage_background() == 0x02 &&
                        room_id() == STAGE2_SOLID_NOODLE &&
                        henchmen_health() == 0x00 && prev(henchmen_health()) != 0x00
)

achievement("He Whom the Wind Carries", "Learn how to perform a Jumping Kick from the ghost of an old kung-fu master.", 3, type = "progression",
            trigger =   game_mode() == 0x10 &&
                        in_game_check() == 0x01 &&
                        stage_background() == 0x03 &&
                        teleport_stages() == TRAINING_JUMPING_KICK &&
                        steps_completed_in_training() == 0x03 && prev(steps_completed_in_training()) == 0x02
)

achievement("Is That a Jojo Reference?", "Defeat Strange Pomp on Stage 3.", 5, type = "progression",
            trigger =   game_mode() == 0x10 &&
                        in_game_check() == 0x01 &&
                        stage_background() == 0x03 &&
                        room_id() == STAGE3_STRANGE_POMP &&
                        henchmen_health() == 0x00 && prev(henchmen_health()) != 0x00
)

achievement("Twin Fangs", "Defeat Dao Hua and complete Stage 3.", 10, type = "progression",
            trigger =   game_mode() == 0x10 &&
                        in_game_check() == 0x01 &&
                        stage_background() == 0x03 &&
                        room_id() == STAGE3_DAO_HUA &&
                        henchmen_health() == 0x00 && prev(henchmen_health()) != 0x00
)

achievement("Dead Belt Discipline", "Defeat Ramen Zombie B on Stage 4.", 5, type = "progression",
            trigger =   game_mode() == 0x10 &&
                        in_game_check() == 0x01 &&
                        stage_background() == 0x04 &&
                        room_id() == STAGE4_RAMEN_ZOMBIE_1 &&
                        henchmen_health() == 0x00 && prev(henchmen_health()) != 0x00
)

achievement("Bone-Cracking Style", "Defeat Ramen Zombie G on Stage 4.", 5, type = "progression",
            trigger =   game_mode() == 0x10 &&
                        in_game_check() == 0x01 &&
                        stage_background() == 0x04 &&
                        room_id() == STAGE4_RAMEN_ZOMBIE_2 &&
                        henchmen_health() == 0x00 && prev(henchmen_health()) != 0x00
)

achievement("Lost His Balance, Lost His Qi", "Defeat Qigong on Stage 4.", 5, type = "progression",
            trigger =   game_mode() == 0x10 &&
                        in_game_check() == 0x01 &&
                        stage_background() == 0x04 &&
                        room_id() == STAGE4_QIGONG &&
                        henchmen_health() == 0x00 && prev(henchmen_health()) != 0x00
)

achievement("Rest in Pieces", "Defeat Ramen Zombie Z and complete Stage 4.", 10, type = "progression",
            trigger =   game_mode() == 0x10 &&
                        in_game_check() == 0x01 &&
                        stage_background() == 0x04 &&
                        room_id() == STAGE4_ZOMBIE_Z &&
                        henchmen_health() == 0x00 && prev(henchmen_health()) != 0x00
)

achievement("Twin Venoms", "Defeat Du Hua on Stage 5.", 5, type = "progression",
            trigger =   game_mode() == 0x10 &&
                        in_game_check() == 0x01 &&
                        stage_background() == 0x05 &&
                        room_id() == STAGE5_DU_HUA &&
                        henchmen_health() == 0x00 && prev(henchmen_health()) != 0x00
)

achievement("Into the Void", "Defeat Void and complete Stage 5.", 10, type = "progression",
            trigger =   game_mode() == 0x10 &&
                        in_game_check() == 0x01 &&
                        stage_background() == 0x05 &&
                        room_id() == STAGE5_VOID &&
                        henchmen_health() == 0x00 && prev(henchmen_health()) != 0x00
)

achievement("Error 404: Master Not Found", "Defeat Dageru on Stage 6.", 5, type = "progression",
            trigger =   game_mode() == 0x10 &&
                        in_game_check() == 0x01 &&
                        stage_background() == 0x06 &&
                        room_id() == STAGE6_DAGERU &&
                        henchmen_health() == 0x00 && prev(henchmen_health()) != 0x00
)

achievement("A Lesson in Humility", "Defeat Adept and complete Stage 6.", 10, type = "progression",
            trigger =   game_mode() == 0x10 &&
                        in_game_check() == 0x01 &&
                        stage_background() == 0x06 &&
                        room_id() == STAGE6_ADEPT &&
                        henchmen_health() == 0x00 && prev(henchmen_health()) != 0x00
)

achievement("The Master's Fall", "Defeat Lian Gah and beat the game!", 10, type = "win_condition",
            trigger =   game_mode() == 0x10 &&
                        in_game_check() == 0x01 &&
                        stage_background() == 0x07 &&
                        room_id() == STAGE7_LIAN_GAH &&
                        henchmen_health() == 0x00 && prev(henchmen_health()) != 0x00
)


// =========================================
//                Minigames              
// =========================================

achievement("Noodle Man Challenge I", "Sucessfully complete the Noodle Man challenge on Stage 2.", 3,
            trigger =   game_mode() == 0x10 &&
                        in_game_check() == 0x01 &&
                        stage_background() == 0x02 &&
                        teleport_stages() == STAGE2_CHALLENGE_NOODLE &&
                        lenght_health_bar() > prev(lenght_health_bar())
)

achievement("Noodle Man Challenge II", "Sucessfully complete the Noodle Man challenge on Stage 3.", 3,
            trigger =   game_mode() == 0x10 &&
                        in_game_check() == 0x01 &&
                        stage_background() == 0x03 &&
                        teleport_stages() == STAGE3_CHALLENGE_NOODLE &&
                        lenght_health_bar() > prev(lenght_health_bar())
)

achievement("Oolong Tea Challenge I", "Sucessfully complete the Oolong Tea challenge on Stage 4.", 3,
            trigger =   game_mode() == 0x10 &&
                        in_game_check() == 0x01 &&
                        stage_background() == 0x04 &&
                        teleport_stages() == STAGE4_CHALLENGE_TEA &&
                        lenght_oolong_tea_bar() > prev(lenght_oolong_tea_bar())
)

achievement("Old Master Challenge I", "Sucessfully complete the Old Master challenge on Stage 4.", 3,
            trigger =   game_mode() == 0x10 &&
                        in_game_check() == 0x01 &&
                        stage_background() == 0x04 &&
                        teleport_stages() == STAGE4_CHALLENGE_MASTER &&
                        lenght_health_bar() > prev(lenght_health_bar())
)

achievement("Old Master Challenge II", "Sucessfully complete the first Old Master challenge on Stage 5.", 3,
            trigger =   game_mode() == 0x10 &&
                        in_game_check() == 0x01 &&
                        stage_background() == 0x05 &&
                        teleport_stages() == STAGE5_CHALLENGE_MASTER1 &&
                        lenght_health_bar() > prev(lenght_health_bar())
)

achievement("Old Master Challenge III", "Sucessfully complete the second Old Master challenge on Stage 5.", 3,
            trigger =   game_mode() == 0x10 &&
                        in_game_check() == 0x01 &&
                        stage_background() == 0x05 &&
                        teleport_stages() == STAGE5_CHALLENGE_MASTER2 &&
                        lenght_health_bar() > prev(lenght_health_bar())
)

achievement("Old Master Challenge IV", "Sucessfully complete the Old Master challenge on Stage 6.", 3,
            trigger =   game_mode() == 0x10 &&
                        in_game_check() == 0x01 &&
                        stage_background() == 0x06 &&
                        teleport_stages() == STAGE6_CHALLENGE_MASTER &&
                        lenght_health_bar() > prev(lenght_health_bar())
)

achievement("Oolong Tea Challenge II", "Sucessfully complete the Oolong Tea challenge on Stage 6.", 3,
            trigger =   game_mode() == 0x10 &&
                        in_game_check() == 0x01 &&
                        stage_background() == 0x06 &&
                        teleport_stages() == STAGE6_CHALLENGE_TEA &&
                        lenght_oolong_tea_bar() > prev(lenght_oolong_tea_bar())
)

// =========================================
//              Simple Mode Run              
// =========================================

achievement("Bun-Ga-Rua Master", "Starting from Stage 1, finish a full loop of Simple Mode by beating Stage 16.", 10,
            trigger =   game_mode() == 0x11 &&
                        once(current_stage_simple() == 0x00 && rest_simple() == 0x02 && player_health() == 0x50) &&
                        never(rest_simple() == 0x00 && current_oolong_tea() == 0x00 && player_health() == 0x00 && prev(player_health()) != 0x00) &&
                        trigger_when(in_game_check() == 0x01 && current_stage_simple() == 0x0f && henchmen_health() == 0x00 && prev(henchmen_health()) != 0x00)
)

// =========================================
//               Miscellaneous              
// =========================================

achievement("Soy Noodle", "Eat Shoyu Ramen for the first time.", 2,
            trigger =   in_game_check() == 0x01 &&
                        current_food() == RAMEN_SHOYU &&
                        food_effect_timer() == 0xfeffff && prev(food_effect_timer()) == 0xffffff
)

achievement("Twisted Noodle", "Eat Chow Mein Ramen for the first time.", 2,
            trigger =   in_game_check() == 0x01 &&
                        current_food() == RAMEN_CHOW_MEIN &&
                        food_effect_timer() == 0xfeffff && prev(food_effect_timer()) == 0xffffff
)

achievement("Inferno Noodle", "Eat Red Hot Ramen for the first time.", 2,
            trigger =   in_game_check() == 0x01 &&
                        current_food() == RAMEN_RED_HOT &&
                        food_effect_timer() == 0xfeffff && prev(food_effect_timer()) == 0xffffff
)

achievement("Frosted Noodle", "Eat Chilled Noodles Ramen for the first time.", 2,
            trigger =   in_game_check() == 0x01 &&
                        current_food() == RAMEN_CHILLED_NOODLES &&
                        food_effect_timer() == 0xfeffff && prev(food_effect_timer()) == 0xffffff
)

// =========================================
//               Leaderboards              
// =========================================

leaderboard("[Simple Mode] High Score", "Starting from Stage 1, achieve the highest score possible on Simple Mode. Score submits once you game over.",
           start =  once(game_mode() == 0x11 && current_stage_simple() == 0x00 && current_oolong_tea() == 0x00 && rest_simple() == 0x02 && player_health() == 0x50) && 
                    game_mode() == 0x11 &&
                    rest_simple() == 0x00 && 
                    current_oolong_tea() == 0x00 &&
                    player_health() == 0x00 && prev(player_health()) != 0x00 &&
                    never(
                            rest_simple() == 0x00 && 
                            player_health() == 0x00 && 
                            current_oolong_tea() == 0x00 &&
                            game_state() == 0x66
                        ) &&
                    never(game_state() == 0x01),
           cancel = always_false(),
           submit = always_true(),
           value = (high_score_00000XX0() * 10) + (high_score_000XX000() * 1000) + (high_score_0XX00000() * 100000) + (high_score_X0000000() * 10000000),
           format = "SCORE", lower_is_better=false
)

leaderboard("[Simple Mode] Deathless Challenge", "Starting from Stage 1, achieve the highest level possible on Simple Mode without dying. Score submits once you lose a life.",
           start =  game_mode() == 0x11 && current_stage_simple() == 0x00 && current_oolong_tea() == 0x00 && rest_simple() == 0x02 && player_health() == 0x50,
           cancel = game_state() == 0x01,
           submit = rest_simple() < prev(rest_simple()),
           value = current_stage_simple() + 1,
           format = "VALUE", lower_is_better=false
)