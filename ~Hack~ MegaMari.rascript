// ~Hack~ MegaMari
// #ID = 18308

// This is my very first set, and it was done without RAtools. I'm only generating this script in order to apply a small fix to my individual boss challenge achievements, which don't work during the refights in Pachi 4

function bitflags_controller_inputs_b_button() => bit1(0x0014)
function screen_xaxis_scroll_value() => byte(0x001A)
function screen_movements_value() => byte(0x001B)
function screen_count() => byte(0x0029)
function player_state() => byte(0x002F)
function level_id() => byte(0x0031)
stages = {
    "Youmu": 0x00,
    "Cirno": 0x01,
    "Reisen": 0x02,
    "Sakuya": 0x03,
    "Remiria": 0x04,
    "Eirin": 0x05,
    "Pachi 1": 0x06,
    "Pachi 2": 0x07,
    "Pachi 3": 0x08,
    "Pachi 4": 0x09,
    "Title Screen / Game Over Screen": 0x0A,
    "Credits": 0x0B
}
function pause_value() => byte(0x0041)
function weapon_menu_value() => byte(0x0042)
function bitflags_powerups_unlocked_magnet_beam() => bit7(0x005D)
function powerup_currently_equipped() => byte(0x005F)
function health_points() => byte(0x006A)
function magnet_beams_powerup_energy() => byte(0x0071)
function highscore_1st_digit() => byte(0x0072)
function highscore_2nd_digit() => byte(0x0073)
function highscore_3rd_digit() => byte(0x0074)
function highscore_4th_digit() => byte(0x0075)
function highscore_5th_digit() => byte(0x0076)
function highscore_6th_digit() => byte(0x0077)
function highscore_7th_digit() => byte(0x0078)
function number_of_extra_lives() => byte(0x00A6)
function score_balls_counter() => byte(0x00AE)
function stage_clear_flag() => byte(0x00BB)
function sfx_address() => word(0x00E0)
function player_character_xaxis_coordinates() => byte(0x0480)
function bgm_address() => word(0x057C)
function player_character_yaxis_coordinates() => byte(0x0600)
function current_boss_hp() => byte(0x06C1)

// Utility Functions

function boss_fight_start() => current_boss_hp() >= 1 && prev(current_boss_hp()) == 0

function stage_clear() => stage_clear_flag() == 1 && prev(stage_clear_flag()) == 0

function boss_defeated() => current_boss_hp() == 0 && prev(current_boss_hp()) >= 1

function buster_only_reset() {
    return(
            never(weapon_menu_value() == 5 && powerup_currently_equipped() != 0 && bitflags_controller_inputs_b_button() == 1) &&
            never(pause_value() == 1) &&
            never(health_points() == 0)
    )
}

function damageless_reset() {
    return(
            never(pause_value() == 1) && 
            never(prev(health_points()) > health_points())
    )
}


// =========================================
//                Challenges              
// =========================================

function buster_only_cheevos(title, boss, boss_redo, refight) {
    achievement(title, format("Defeat {0} using only the Mega Buster. Pause glitch is not allowed.", boss), points = 10,
                trigger =   never(level_id() != stages[boss] && level_id() != stages[boss_redo]) &&
                            buster_only_reset() &&
                            (
                                once(level_id() == stages[boss] && boss_fight_start()) ||
                                once(level_id() == stages[boss_redo] && screen_movements_value() == refight && boss_fight_start())
                            ) &&
                            trigger_when(boss_defeated())
    )
}

buster_only_cheevos("Sakuya Likes iPads", "Sakuya", "Pachi 4", 0x1e)
buster_only_cheevos("Vampire Mistress? Fancy!", "Remiria", "Pachi 2", 0x20)
buster_only_cheevos("Baka, Baka! Baka, Baka!", "Cirno", "Pachi 4", 0x1f)
buster_only_cheevos("Help Me, ERINNNNNN!!", "Eirin", "Pachi 4", 0x20)
buster_only_cheevos("You're Too Soft, Youmu", "Youmu", "Pachi 2", 0x1c)
buster_only_cheevos("Bnuuy Spotted!", "Reisen", "Pachi 4", 0x1d)

function damageless_cheevos(title, boss, boss_redo, refight) {
    achievement(title, format("Defeat {0} without taking damage. Pause glitch is not allowed.", boss), points = 10,
                trigger =   never(level_id() != stages[boss] && level_id() != stages[boss_redo]) &&
                            damageless_reset() &&
                            (
                                once(level_id() == stages[boss] && boss_fight_start()) ||
                                once(level_id() == stages[boss_redo] && screen_movements_value() == refight && boss_fight_start())
                            ) &&
                            trigger_when(boss_defeated())
    )
}

damageless_cheevos("ZA WARUDO!", "Sakuya", "Pachi 4", 0x1e)
damageless_cheevos("CHARISMA BREAK!!", "Remiria", "Pachi 2", 0x20)
damageless_cheevos("Time to Drink Chirumiru", "Cirno", "Pachi 4", 0x1f)
damageless_cheevos("Yagokoro Jumpscare", "Eirin", "Pachi 4", 0x20)
damageless_cheevos("Half-Human, Half-Phantom", "Youmu", "Pachi 2", 0x1c)
damageless_cheevos("Cutest Bnuuy in Town", "Reisen", "Pachi 4", 0x1d)