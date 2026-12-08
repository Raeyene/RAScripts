// Garou: Mark of the Wolves
// #ID = 280

// =========================================
//              Memory Accessors              
// =========================================

// Settings

function settings_difficulty() => byte(0x1C363A)
function settings_round_timer() => byte(0x1C363B)
function settings_rounds() => byte(0x1C363C)

function default_settings() {
    return(
        settings_difficulty() >= 2 &&
        settings_rounds() == 0x01 &&
        settings_round_timer() == 0x01
    )
}

// Game

function game_state() => byte(0x1B64F2)
function game_mode() => byte(0x1B64FA)
function game_active_players() => byte(0x1B2230)

function game_arcade_match() => byte(0x1B9762)
function arcade_total_grade_score() => word(0x1B9848)
function continue_service() => byte(0x1b97f6)

function round_timer() => byte(0x1B97C6)
function round_best_time() => word(0x1B97C8)
function survival_timer() => dword(0x1B97F0)

// P1 General

function p1_character() => word(0x1B9754)
function p1_active_state() => byte(0x1B98E2)
function p1_health() => byte(0x1B269E)
function p1_gauge() => byte(0x1B26CE)
function p1_score_bcd() => dword(0x1B987C)
function p1_match_score() => word(0x1B984A)
function p1_fighting_level() => byte(0x1B986A)
function p1_rounds_won() => byte(0x1B97A4)
function p1_roulette_mode() => bit0(0x1c4093)

function p1_moves() => word(0x1B266E)
function p1_just_defense() => bit3(0x1B268D)
function p1_just_defense_has_happened() => bit6(0x1B26E5)
function p1_guard_cancel() => byte(0x1B269A)

// Usually P-Powers
function p1_special_moves_1() => byte(0x1B26DD)
		 MOVE_PPOWER_HIDDEN = 0x20
		 MOVE_PPOWER_KICK = 0x40
		 MOVE_PPOWER_PUNCH = 0x80

// Usually S-Powers
function p1_special_moves_2() => byte(0x1B26DE)
		 MOVE_SPOWER_KICK = 0x02
		 MOVE_SPOWER_PUNCH = 0x04

// Most Special Moves are here
function p1_special_moves_3() => byte(0x1B26DF)

function p1_feint() => bit0(0x1B26DC)
function p1_top_move() => bit5(0x1B26DC)

function p1_taunt() => byte(0x1B26E2)
        TAUNT_ONE = 0x02
        TAUNT_TWO = 0x04
        TAUNT_THREE = 0x08

function p1_round_finishing_move_type() => byte(0x1B9832)
function p1_hit_combo_bcd() => byte(0x1C4228)

// P2

function p2_character() => word(0x1B9756)
function p2_active_state() => byte(0x1B98E3)
function p2_health() => byte(0x1B279E)
function p2_fighting_level() => byte(0x1B986B)
function p2_rounds_won() => byte(0x1B97A5)

function p2_air_thrown() => bit1(0x1b27e1)
function p2_counter_hit() => bit4(0x1b27e0)

characters = {
    "Terry": 0x00,
    "Rock": 0x01,
    "Dong Hwan": 0x02,
    "Jae Hoon": 0x03,
    "Hotaru": 0x04,
    "Gato": 0x05,
    "B. Jenet": 0x06,
    "Marco": 0x07,
    "Hokutomaru": 0x08,
    "Freeman": 0x09,
    "The Griffon": 0x0A,
    "Kevin": 0x0B,
    "Grant": 0x0C,
    "Kain": 0x0D
}


// =========================================
//             Utility Functions              
// =========================================

function p1_only() => p1_active_state() > 0 && never(p2_active_state() > 0)

function p1_won_a_round() => p1_rounds_won() > prev(p1_rounds_won())
function p1_won_a_match() => p1_rounds_won() == 2 && prev(p1_rounds_won()) == 1

function arcade_start() => game_arcade_match() == 1 && game_state() == 8
function arcade_has_started() => game_arcade_match() == 1 && round_best_time() > 0 && prev(round_best_time()) == 0
function game_beaten() => game_arcade_match() == 8 && p1_rounds_won() == 2 && prev(p1_rounds_won()) == 1

function p1_landed_a_hit() => p1_hit_combo_bcd() > prev(p1_hit_combo_bcd())


// =========================================
//               Progression              
// =========================================

function achiev_beat_game_char(title, char, points) {
    achievement(title, format("Beat the game by getting the true ending using only {0} on default settings.", char), points,
                trigger =   default_settings() &&
                            p1_active_state() > 0 && 
                            p1_character() == characters[char] &&
                            once(arcade_start()) &&
                            trigger_when(game_beaten()) &&
                            never(p1_character() != characters[char] && p1_won_a_round()) &&
                            never(p2_active_state() > 0) &&
                            never(game_mode() != 0x00) &&
                            never(game_state() == 0x00)
                            
    )
}

achiev_beat_game_char("Legendary Hungry Wolf", "Terry", 10)
achiev_beat_game_char("The Wolf's Pedigree", "Rock", 10)
achiev_beat_game_char("Lady-Killer", "Dong Hwan", 10)
achiev_beat_game_char("Taekwondo Prodigy", "Jae Hoon", 10)
achiev_beat_game_char("Fluffy Powerhouse", "Hotaru", 10)
achiev_beat_game_char("Fist of Vengeance", "Gato", 10)
achiev_beat_game_char("Pirate Princess", "B. Jenet", 10)
achiev_beat_game_char("Kyokugenryu's Disciple", "Marco", 10)
achiev_beat_game_char("Little Shinobi", "Hokutomaru", 10)
achiev_beat_game_char("Deranged Killer", "Freeman", 10)
achiev_beat_game_char("Flamboyant Wrestler", "The Griffon", 10)
achiev_beat_game_char("Explosive Officer", "Kevin", 10)
achiev_beat_game_char("Loyal Bodyguard", "Grant", 10)
achiev_beat_game_char("Justice-Driven Tyrant", "Kain", 10)


achievement("Hero of Second South Town", "Beat the game using any settings.", 5, type="win_condition",
            trigger =       p1_only() &&
                            game_mode() == 0x00 &&
                            game_state() == 0x18 && prev(game_state()) != 0x18
)

achievement("Decided by Fate", "Beat the game by getting the true ending using only the Roulette mode on default settings.", 10,
            trigger =       default_settings() &&
                            p1_active_state() > 0 && 
                            p1_roulette_mode() == 0x01 &&
                            once(p1_roulette_mode() == 0x01 && arcade_start()) &&
                            trigger_when(game_beaten()) &&
                            never(p1_roulette_mode() == 0x00 && p1_won_a_round()) &&
                            never(p2_active_state() > 0) &&
                            never(game_mode() != 0x00) &&
                            never(game_state() == 0x00)
)


// =========================================
//                Challenges              
// =========================================

achievement("Hungry Like a Wolf", "Beat the game by getting the true ending on the highest difficulty without using continue services on default settings.", 25,
            trigger =       default_settings() &&
                            settings_difficulty() == 7 &&
                            p1_active_state() > 0 &&
                            game_mode() == 0x00 &&
                            once(arcade_start()) &&
                            trigger_when(game_beaten()) &&
                            never(p2_active_state() > 0) &&
                            never(continue_service() > 0) &&
                            never(game_mode() != 0x00) &&
                            never(game_state() == 0x00)
)

achievement("Survival of the Fittest", "Finish Survival Mode on Level-3 difficulty.", 25,
            trigger =       default_settings() &&
                            p1_only() &&
                            game_mode() == 0x01 &&
                            game_arcade_match() == 0x0e &&
                            game_state() == 0x18 && prev(game_state()) != 0x18
)

achievement("Swift Strikes and No Bites", "Finish Survival Mode in less than 3 minutes on Level-3 difficulty.", 25,
            trigger =       default_settings() &&
                            p1_active_state() > 0 &&
                            game_mode() == 0x01 &&
                            survival_timer() < 10800 &&
                            once(arcade_start()) &&
                            trigger_when(game_arcade_match() == 0x0e && game_state() == 0x18 && prev(game_state()) != 0x18) &&
                            never(game_mode() != 0x01) &&
                            never(game_state() == 0x00) &&
                            never(p1_character() == 0xffff)
)


// =========================================
//       Desperation and Hidden Moves              
// =========================================

function achiev_two_dm_char(title, char, gender, points) {
    achievement(title, format("Land all of {0}'s Desperation Moves and {1} T.O.P Attack during a single run of Arcade or Survival.", char, gender), points,
                trigger =   p1_active_state() > 0 && 
                            measured(tally(3,
                                        once(__ornext(p1_special_moves_1() == MOVE_PPOWER_KICK || p1_special_moves_2() == MOVE_SPOWER_KICK) && p1_character() == characters[char] && p1_landed_a_hit()),
                                        once(__ornext(p1_special_moves_1() == MOVE_PPOWER_PUNCH || p1_special_moves_2() == MOVE_SPOWER_PUNCH) && p1_character() == characters[char] && p1_landed_a_hit()),
                                        once(p1_top_move() == 0x01 && p1_character() == characters[char] && p1_landed_a_hit()))) &&
                            never(p2_active_state() > 0) &&
                            never(game_mode() > 0x01) &&
                            never(game_state() == 0x00)             
    )
}

function achiev_three_dm_char(title, char, gender, points) {
    achievement(title, format("Land all of {0}'s Desperation Moves and {1} T.O.P Attack during a single run of Arcade or Survival.", char, gender), points,
                trigger =   p1_active_state() > 0 && 
                            measured(tally(4,
                                        once(p1_special_moves_1() == MOVE_PPOWER_HIDDEN && p1_character() == characters[char] && p1_landed_a_hit()),
                                        once(__ornext(p1_special_moves_1() == MOVE_PPOWER_KICK || p1_special_moves_2() == MOVE_SPOWER_KICK) && p1_character() == characters[char] && p1_landed_a_hit()),
                                        once(__ornext(p1_special_moves_1() == MOVE_PPOWER_PUNCH || p1_special_moves_2() == MOVE_SPOWER_PUNCH) && p1_character() == characters[char] && p1_landed_a_hit()),
                                        once(p1_top_move() == 0x01 && p1_character() == characters[char] && p1_landed_a_hit()))) &&
                            never(p2_active_state() > 0) &&
                            never(game_mode() > 0x01) &&
                            never(game_state() == 0x00)                    
    )
}

function achiev_custom_three_dm_char(title, char, gender, move_id, points) {
    achievement(title, format("Land all of {0}'s Desperation Moves and {1} T.O.P Attack during a single run of Arcade or Survival.", char, gender), points,
                trigger =   p1_active_state() > 0 && 
                            measured(tally(4,
                                        once(p1_special_moves_1() == MOVE_PPOWER_HIDDEN && p1_moves() == move_id && p1_character() == characters[char] && p1_landed_a_hit()),
                                        once(__ornext(p1_special_moves_1() == MOVE_PPOWER_KICK || p1_special_moves_2() == MOVE_SPOWER_KICK) && p1_character() == characters[char] && p1_landed_a_hit()),
                                        once(__ornext(p1_special_moves_1() == MOVE_PPOWER_PUNCH || p1_special_moves_2() == MOVE_SPOWER_PUNCH) && p1_character() == characters[char] && p1_landed_a_hit()),
                                        once(p1_top_move() == 0x01 && p1_character() == characters[char] && p1_landed_a_hit()))) &&
                            never(p2_active_state() > 0) &&
                            never(game_mode() > 0x01) &&
                            never(game_state() == 0x00)                  
    )
}


achiev_two_dm_char("Triple Geyser", "Terry", "his", 4)
achiev_custom_three_dm_char("Raging Storm", "Rock", "his", 0x11f, 5)
achiev_three_dm_char("Raimei Dan", "Dong Hwan", "his", 5)
achiev_two_dm_char("Hou-yoku Tenshou Kyaku", "Jae Hoon", "his", 4)
achiev_two_dm_char("Soushou Tenrenge", "Hotaru", "her", 4)
achiev_custom_three_dm_char("Tenryuu Retsu-Ga", "Gato", "his", 0x14f, 5)


// =========================================
//               Miscellaneous              
// =========================================

achievement("Mark of a Winner", "Win a round without taking damage against the CPU.", 3,
            trigger =       __ornext(game_mode() == 0x00 || game_mode() == 0x01) &&
                            p1_only() &&
                            p1_health() == 0x78 &&
                            p1_won_a_round()
)

achievement("Miracle Worker", "Achieve a Miracle rank without using continue services against your rival in Story Mode on Level-3 difficulty.", 10,
            trigger =       settings_difficulty() >= 0x02 &&
                            game_mode() == 0x00 &&
                            p1_active_state() > 0 &&
                            game_arcade_match() == 0x06 &&
                            once(game_state() == 0x0d && prev(game_state()) != 0x0d) &&
                            (
                                __ornext(p1_character() == characters["Terry"] && p2_character() == characters["Rock"]) ||
                                __ornext(p1_character() == characters["Rock"] && p2_character() == characters["Terry"]) ||
                                __ornext(p1_character() == characters["Dong Hwan"] && p2_character() == characters["Jae Hoon"]) ||
                                __ornext(p1_character() == characters["Jae Hoon"] && p2_character() == characters["Dong Hwan"]) ||
                                __ornext(p1_character() == characters["Hotaru"] && p2_character() == characters["Gato"]) ||
                                __ornext(p1_character() == characters["Gato"] && p2_character() == characters["Rock"]) ||
                                __ornext(p1_character() == characters["B. Jenet"] && p2_character() == characters["Freeman"]) ||
                                __ornext(p1_character() == characters["Marco"] && p2_character() == characters["The Griffon"]) ||
                                __ornext(p1_character() == characters["Hokutomaru"] && p2_character() == characters["B. Jenet"]) ||
                                __ornext(p1_character() == characters["Freeman"] && p2_character() == characters["Kevin"]) ||
                                __ornext(p1_character() == characters["The Griffon"] && p2_character() == characters["Marco"]) ||
                                __ornext(p1_character() == characters["Kevin"] && p2_character() == characters["Terry"]) ||
                                __ornext(p1_character() == characters["Grant"] && p2_character() == characters["Hokutomaru"]) ||
                                __ornext(p1_character() == characters["Kain"] && p2_character() == characters["Rock"])
                            ) &&
                            trigger_when(p1_fighting_level() == 0x00 && p1_won_a_round()) &&
                            never(continue_service() != 0x00) &&
                            never(p2_active_state() > 0) &&
                            never(game_state() == 0x00)
)

achievement("And to T.O.P It All Off...", "Win a match using only T.O.P Attacks.", 4,
            trigger =       game_mode() == 0x00 &&
                            p1_active_state() > 0 &&
                            once(p1_top_move() == 0x01 && p1_landed_a_hit()) &&
                            once(round_best_time() > 0x00 && prev(round_best_time()) == 0x00 && p1_rounds_won() == 0x00) &&
                            trigger_when(p1_won_a_match()) &&
                            never(p1_top_move() == 0x00 && p1_landed_a_hit())&&
                            never(p2_active_state() > 0) &&
                            never(game_mode() > 0x01) &&
                            never(game_state() == 0x00)
)

achievement("Phew, Just in Time!", "Perform a Just Defend 12 times during a single playthrough.", 5,
            trigger =       p1_active_state() > 0 &&
                            p2_active_state() == 0 &&
                            once(arcade_start()) &&
                            measured(tally(12, 
                                            p1_just_defense() == 0x01 && p1_just_defense_has_happened() == 0x01 && prev(p1_just_defense_has_happened()) == 0x00
                                          )
                                    ) &&
                            never(game_mode() > 0x01) &&
                            never(game_state() == 0x00)
)

achievement("Oui Oui, Madame", "Perform Ennui Mademoiselle as B. Jenet against the CPU.", 5,
            trigger =       __ornext(game_mode() == 0x00 || game_mode() == 0x01) &&
                            p1_only() &&
                            p1_character() == characters["B. Jenet"] &&
                            p1_special_moves_1() == MOVE_PPOWER_HIDDEN && prev(p1_special_moves_1()) == 0x00
)

achievement("Maximum Disrespect", "Perform all 3 types of taunts on a single match during Arcade Mode.", 2,
            trigger =       __ornext(game_mode() == 0x00 || game_mode() == 0x01) &&
                            p1_only() &&
                            measured(tally(3,
                                            once(p1_taunt() == TAUNT_ONE && prev(p1_taunt()) == 0x00),
                                            once(p1_taunt() == TAUNT_TWO && prev(p1_taunt()) == 0x00),
                                            once(p1_taunt() == TAUNT_THREE && prev(p1_taunt()) == 0x00)
                                        )
                                    ) &&
                            never(game_arcade_match() > prev(game_arcade_match())) &&
                            never(game_mode() > 0x01) &&
                            never(game_state() == 0x00)
)


// SENTIREI SAUDADES DO MEU BB RESETNEXT IF T_T

// achievement("TOP ATTACK", "Perform and land T.O.P Attacks 15 times during a single run of Arcade or Survival.", 5,
//             trigger =       p1_active_state() > 0 &&
//                             p2_active_state() == 0 &&
//                             once(arcade_start()) &&
//                             measured(tally(15, 
//                                             p1_top_move() == 0x01 && p1_landed_a_hit()
//                                           )
//                                     ) &&
//                             disable_when(repeated(2,
//                                                     p1_top_move() == 0x01 && p1_landed_a_hit()
//                                                  ),
//                                         p1_top_move() == 0x00 && prev(p1_top_move()) == 0x01
//                                         ) &&
//                             never(game_mode() > 0x01) &&
//                             never(game_state() == 0x00)
// )