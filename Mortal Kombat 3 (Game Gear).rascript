// Mortal Kombat 3
// #ID = 20290

// Cheats
function cheat_level_selected_activated() => byte(0x0E9E)
function cheat_smoke_activated() => byte(0x0E9F)
function cheat_disable_throws() => byte(0x0EA0)
function cheat_disable_block() => byte(0x0EA1)
function cheat_disable_panel() => byte(0x0EA2)
function cheat_half_energy_p1() => byte(0x0EA3)
function cheat_half_energy_p2() => byte(0x0EA4)
function cheat_quarter_energy_p1() => byte(0x0EA5)
function cheat_quarter_energy_p2() => byte(0x0EA6)
function cheat_dark_kombat() => byte(0x0EA7)
function cheat_psycho_kombat() => byte(0x0EA9)
function cheat_unlimited_run() => byte(0x0EAA)
function cheat_shao_kahn_fight() => byte(0x0EAB)
function cheat_fight_smoke() => byte(0x0EAC)
function cheat_fight_noob_saibot() => byte(0x0EAD)
function cheat_fight_as_shao_kahn() => byte(0x0EAE)
function cheat_double_hit_power_p1() => byte(0x0EAF)
function cheat_double_hit_power_p2() => byte(0x0EB0)

// Game data
function current_ladder_match() => byte(0x0EE1)
function kombat_tower_difficulty() => byte(0x135B)
function current_stage() => byte(0x139A)
function current_round() => byte(0x12BB)
function round_finish_status() => byte(0x12BE)
function match_timer() => byte(0x125E)
function amount_of_credits() => byte(0x12F8)
function music_instructions() => word(0x1E9C)

// Player data
function p1_current_character() => byte(0x1355)
characters = {
    "Sindel": 0x00,
    "Sektor": 0x01,
    "Kabal": 0x02,
    "Sheeva": 0x03,
    "Smoke": 0x04,
    "Sub-Zero": 0x05,
    "Kano": 0x06,
    "Sonya": 0x07,
    "Cyrax": 0x08,
    "Shao Kahn": 0x09
}
function p1_rounds_won() => byte(0x12B9)
function p1_health() => byte(0x12B1)
function p2_health() => byte(0x12B2)
function p2_rounds_won() => byte(0x12BA)
function p2_current_character() => byte(0x1356)


// Utility Functions
function cheat_has_been_activated() {
    return(
            cheat_level_selected_activated() == 0x01 ||
            cheat_half_energy_p2() == 0x01 ||
            cheat_quarter_energy_p2() == 0x01 ||
            cheat_unlimited_run() == 0x01 ||
            cheat_shao_kahn_fight() == 0x01 ||
            cheat_double_hit_power_p1() == 0x01
    )
}

function p1_has_won_round() => p1_rounds_won() > prev(p1_rounds_won())
function p1_has_won_match() => p1_rounds_won() == 0x02 && prev(p1_rounds_won()) == 0x01

function run_start() => current_ladder_match() == 0x01 && p1_health() > 0x00 && prev(p1_health()) == 0x00
function game_beaten() => current_ladder_match() >= 0x05 && p2_current_character() == 0x09 && p1_has_won_match()


// =========================================
//                Progression              
// =========================================

achievement("Novice Champion", "Finish a playthrough on the Novice tower.", 3, type="win_condition",
            trigger =       once(run_start() && kombat_tower_difficulty() == 0x02) &&
                            game_beaten() &&
                            never(cheat_has_been_activated()) &&
                            never(music_instructions() == 0x4600)
)

achievement("Warrior Champion", "Finish a playthrough on the Warrior tower.", 5, type="win_condition",
            trigger =       once(run_start() && kombat_tower_difficulty() == 0x00) &&
                            game_beaten() &&
                            never(cheat_has_been_activated()) &&
                            never(music_instructions() == 0x4600)
)

achievement("Master Champion", "Finish a playthrough on the Master tower.", 10, type="win_condition",
            trigger =       once(run_start() && kombat_tower_difficulty() == 0x01) &&
                            game_beaten() &&
                            never(cheat_has_been_activated()) &&
                            never(music_instructions() == 0x4600)
)

function achiev_beat_game_char(title, char, points) {
    achievement(title, format("Beat the game playing only as {0}.", char), points,
                trigger =   once(run_start() && p1_current_character() == characters[char]) &&
                            p1_current_character() == characters[char] &&
                            trigger_when(game_beaten()) &&
                            never(p1_current_character() != characters[char] && p1_has_won_round()) &&
                            never(cheat_has_been_activated()) &&
                            never(music_instructions() == 0x4600)
    )
}

achiev_beat_game_char("Queen of Edenia", "Sindel", 10)
achiev_beat_game_char("One Man Army", "Sektor", 10)
achiev_beat_game_char("NDE Survivor", "Kabal", 10)
achiev_beat_game_char("Shokan Protector", "Sheeva", 10)
achiev_beat_game_char("Outlaw Ninja", "Sub-Zero", 10)
achiev_beat_game_char("Anti-Hero", "Kano", 10)
achiev_beat_game_char("U.S Soldier", "Sonya", 10)
achiev_beat_game_char("Law-Abiding Robot", "Cyrax", 10)
achiev_beat_game_char("Mind-Controlled Cyborg", "Smoke", 10)


// =========================================
//         Fatalities and Babalities              
// =========================================

function achiev_finishers_char(title, char, points) {
    achievement(title, format("Perform a Fatality and a Babality as {0} during a single playthrough.", char), points,
                trigger =   measured(tally(2,
                                            once(p1_current_character() == characters[char] && p1_rounds_won() == 0x02 && round_finish_status() == 0x01 && round_finish_status() != prev(round_finish_status())),
                                            once(p1_current_character() == characters[char] && p1_rounds_won() == 0x02 && round_finish_status() == 0x02 && round_finish_status() != prev(round_finish_status()))
                                          )
                                    ) &&
                            never(game_beaten()) &&
                            never(cheat_has_been_activated()) &&
                            never(music_instructions() == 0x4600)
    )
}

achiev_finishers_char("Loud Scream", "Sindel", 4)
achiev_finishers_char("Missile of Death", "Sektor", 4)
achiev_finishers_char("Jumpscare", "Kabal", 4)
achiev_finishers_char("Stomp of Doom", "Sheeva", 4)
achiev_finishers_char("Ice Cold Freeze", "Sub-Zero", 4)
achiev_finishers_char("Laser Shot", "Kano", 4)
achiev_finishers_char("Lethal Kiss", "Sonya", 4)
achiev_finishers_char("Explosive Firearms", "Cyrax", 4)
achiev_finishers_char("Smoke and Mirrors", "Smoke", 4)


// =========================================
//               Cheat Cheevos              
// =========================================

achievement("Light's Out", "Win a match while under the effects of the Dark Kombat cheat.", 3,
            trigger =   cheat_dark_kombat() == 0x01 &&
                        p1_has_won_match()
)

achievement("Psycho Killer", "Win a match while under the effects of the Psycho Kombat cheat.", 3,
            trigger =   cheat_psycho_kombat() == 0x01 &&
                        p1_has_won_match()
)

achievement("Robot Unit LK-7T2", "Win a match against Smoke.", 2,
            trigger =   cheat_fight_smoke()== 0x01 &&
                        p1_has_won_match()
)

achievement("Boon Tobias", "Win a match against Noob Saibot.", 2,
            trigger =   cheat_fight_noob_saibot() == 0x01 &&
                        p1_has_won_match()
)

achievement("The King of Everything", "Win four matches while playing as Shao Kahn in a single playthrough.", 3,
            trigger =   measured(tally(4,
                                        cheat_fight_as_shao_kahn() == 0x01 && p1_current_character() == characters["Shao Kahn"] && p1_has_won_match()
                                      )
                                ) &&
                        never(game_beaten()) &&
                        never(music_instructions() == 0x4600)
)


// =========================================
//                 Challenges              
// =========================================

achievement("Untouchable", "Achieve a Double Flawless Victory against any opponent on the Master tower.", 10,
            trigger =   measured(tally(2,
                                        kombat_tower_difficulty() == 0x01 && p1_health() == 0x38 && p2_health() == 0x00 && prev(p2_health()) > 0
                                      )
                                ) &&
                        never(p2_rounds_won() == 0x02 && prev(p2_rounds_won()) == 0x01) &&
                        never(current_ladder_match() > prev(current_ladder_match())) &&
                        // I had to write every single cheat protection instead of using the function because I wanted to enable the Shao Kahn teleport for this achievement
                        never(cheat_level_selected_activated() == 0x01) && 
                        never(cheat_half_energy_p2() == 0x01) &&
                        never(cheat_quarter_energy_p2() == 0x01) &&
                        never(cheat_unlimited_run() == 0x01) &&
                        never(cheat_double_hit_power_p1() == 0x01)
)

achievement("Showing Who's Boss!", "Achieve a Flawless Victory against Shao Kahn on the Master tower.", 10,
            trigger =   kombat_tower_difficulty() == 0x01 &&
                        p2_current_character() == characters["Shao Kahn"] &&
                        p1_health() == 0x38 && 
                        p2_health() == 0x00 && prev(p2_health()) > 0
)

achievement("Shao Kahn Is No More", "Finish the Master Tower without losing a credit.", 25,
            trigger =   once(run_start() && kombat_tower_difficulty() == 0x01) &&
                        trigger_when(game_beaten()) &&
                        never(p2_rounds_won() == 0x02 && prev(p2_rounds_won()) == 0x01) &&
                        never(cheat_has_been_activated())
)