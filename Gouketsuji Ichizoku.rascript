// Gouketsuji Ichizoku
// #ID = 9097

// General Data

function match_timer() => byte(0x006576)
function current_round() => byte(0x006580)
function walls_broken() => byte(0x006593)
function left_wall_broken() => bit0(0x006593)
function right_wall_broken() => bit1(0x006593)
function current_arcade_fight() => byte(0x006596)
function game_mode() => byte(0x007E01)
function game_state() => word(0x00DC26)
    IN_GAME = 0x02
    CHAR_SELECT = 0x10
    MAIN_MENU = 0x12
    MAP_NAV = 0x13
    GAME_OVER = 0x19

// Game Settings

function options_time() => byte(0x007EEC)
function options_difficulty() => byte(0x007EED)


// Player Info

function p1_current_character() => byte(0x007E02)
characters = {
    "Angela Belti": 0x00,
    "Annie Hamilton": 0x01,
    "Otane Goketsuji": 0x02,
    "Young Otane": 0x03,
    "Reiji Oyama": 0x04,
    "Keith Wayne": 0x05,
    "White Buffalo": 0x06,
    "Thin Nen": 0x07,
    "Saizo Hattori": 0x08,
    "Oume Goketsuji": 0x09
}

function p1_move_ids_practice() => word(0x008458)
function p1_move_ids_story_mode() => word(0x008658)
function p1_move_property_story_mode() => byte(0x0088C0)
function p1_health() => byte(0x0086C4)
function p1_hit_combo_practice() => byte(0x008708)
function p1_hit_combo_story_mode() => byte(0x008908)
function p1_rounds_won() => byte(0x00657F)
function p1_in_game_character() => byte(0x006582)
function p1_true_in_game_character_story() => byte(0x008632)
function p1_true_in_game_character_practice() => byte(0x008432)
function p1_score_0000XXXX() => bcd(word(0x00659C))
function p1_score_XXXX0000() => bcd(word(0x00659A))
function sp_moves_button_a() => byte(0x007F71)
function sp_moves_button_b() => byte(0x007F6F)
function sp_moves_button_c() => byte(0x007F6E)
function sp_moves_button_x() => byte(0x007F75)
function sp_moves_button_y() => byte(0x007F72)
function sp_moves_button_z() => byte(0x007F73)

function p2_current_character() => byte(0x007E05)
function p2_in_game_character() => byte(0x006584)
function p2_rounds_won() => byte(0x00657E)


// Utility Functions

function story_mode_start() => game_mode() == 0x00 && current_arcade_fight() == 0x01 && game_state() == MAP_NAV && prev(game_state()) == CHAR_SELECT
function game_beaten_any_lvl() => current_arcade_fight() == 0x0a && game_state() == 0x15 && prev(game_state()) == 0x02
function game_beaten_lvl6() => current_arcade_fight() == 0x0a && game_state() == 0x2b && prev(game_state()) == 0x15
function p1_has_won_round() => p1_rounds_won() > prev(p1_rounds_won())
function p1_score_sum() => (p1_score_0000XXXX() + (p1_score_XXXX0000() * 10000))

function sp_moves_macro_protection() {
    return (
            sp_moves_button_a() <= 0x03 &&
            sp_moves_button_b() <= 0x03 &&
            sp_moves_button_c() <= 0x03 &&
            sp_moves_button_x() <= 0x03 &&
            sp_moves_button_y() <= 0x03 &&
            sp_moves_button_z() <= 0x03
    )
}


// =========================================
//                Progression              
// =========================================

achievement("The New Head of the Gouketsuji Clan", "Defeat Oume Gouketsuji and become the champion of the Power Instinct tournament using any settings.", 5, type="win_condition",
            trigger =       game_beaten_any_lvl()
)

function achiev_beat_game_char(title, char, points) {
    achievement(title, format("Beat the game playing as {0} on Level-6 or higher and using default settings.", char), points,
                trigger =   options_difficulty() >= 0x05 &&
                            options_time() == 0x02 &&
                            once(story_mode_start() && p1_current_character() == characters[char]) &&
                            p1_current_character() == characters[char] &&
                            trigger_when(game_beaten_lvl6()) &&
                            never(p1_current_character() != characters[char] && p1_has_won_round()) &&
                            never(__ornext(game_state() == GAME_OVER || game_state() == MAIN_MENU))
    )
}

achiev_beat_game_char("The Beauty of London", "Annie Hamilton", 10)
achiev_beat_game_char("Wandering Karateka", "Reiji Oyama", 10)
achiev_beat_game_char("Passionless Punk", "Keith Wayne", 10)
achiev_beat_game_char("Amiyai's Next Chief", "White Buffalo", 10)
achiev_beat_game_char("Tragic Sister", "Otane Goketsuji", 10)
achiev_beat_game_char("Sociophobic Ninja", "Saizo Hattori", 10)
achiev_beat_game_char("Muscle Lady", "Angela Belti", 10)
achiev_beat_game_char("Renegade Monk", "Thin Nen", 10)
achiev_beat_game_char("Heroine in Her Youth", "Young Otane", 10)


// =========================================
//                  Combos              
// =========================================

achievement("A New Outlook", "Perform an 3-hit combo with Annie Hamilton using Photon Burst and Rainbow Barrier.", 4,
            trigger =       (
                                sp_moves_macro_protection() &&
                                game_mode() == 0x00 &&
                                p1_current_character() == characters["Annie Hamilton"] &&
                                once(__ornext(p1_move_ids_story_mode() == 0x3b || p1_move_ids_story_mode() == 0x74) && p1_hit_combo_story_mode() > prev(p1_hit_combo_story_mode())) &&
                                once(__ornext(p1_move_ids_story_mode() == 0x3d || p1_move_ids_story_mode() == 0x64) && p1_hit_combo_story_mode() > prev(p1_hit_combo_story_mode())) &&
                                p1_hit_combo_story_mode() >= 3 &&
                                p1_hit_combo_story_mode() > prev(p1_hit_combo_story_mode()) &&
                                never(p1_hit_combo_story_mode() < prev(p1_hit_combo_story_mode()))
                            )
                            ||
                            (
                                sp_moves_macro_protection() &&
                                game_mode() >= 0x06 && game_mode() <= 0x09 &&
                                p1_current_character() == characters["Annie Hamilton"] &&
                                once(__ornext(p1_move_ids_practice() == 0x3b || p1_move_ids_practice() == 0x74) && p1_hit_combo_practice() > prev(p1_hit_combo_practice())) &&
                                once(__ornext(p1_move_ids_practice() == 0x3d || p1_move_ids_practice() == 0x64) && p1_hit_combo_practice() > prev(p1_hit_combo_practice())) &&
                                p1_hit_combo_practice() >= 3 &&
                                p1_hit_combo_practice() > prev(p1_hit_combo_practice()) &&
                                never(p1_hit_combo_practice() < prev(p1_hit_combo_practice()))
                            )
)

achievement("Are You Shoryuken Do This?", "Perform an 5-hit combo with Reiji Oyama using Gekishouhadouha and Ryuenshou.", 5,
            trigger =       (
                                sp_moves_macro_protection() &&
                                game_mode() == 0x00 &&
                                p1_current_character() == characters["Reiji Oyama"] &&
                                once(p1_move_ids_story_mode() != prev(p1_move_ids_story_mode()) && __ornext(p1_move_ids_story_mode() == 0x3b || p1_move_ids_story_mode() == 0x62)) &&
                                once(__ornext((p1_move_ids_story_mode() == 0x3c || p1_move_ids_story_mode() == 0x63)) && p1_hit_combo_story_mode() > prev(p1_hit_combo_story_mode())) &&
                                p1_hit_combo_story_mode() >= 5 &&
                                p1_hit_combo_story_mode() > prev(p1_hit_combo_story_mode()) &&
                                never(p1_hit_combo_story_mode() < prev(p1_hit_combo_story_mode()))
                            )
                            ||
                            (
                                sp_moves_macro_protection() &&
                                game_mode() >= 0x06 && game_mode() <= 0x09 &&
                                p1_current_character() == characters["Reiji Oyama"] &&
                                once(p1_move_ids_practice() != prev(p1_move_ids_practice()) && __ornext(p1_move_ids_practice() == 0x3b || p1_move_ids_practice() == 0x62)) &&
                                once(__ornext((p1_move_ids_practice() == 0x3c || p1_move_ids_practice() == 0x63)) && p1_hit_combo_practice() > prev(p1_hit_combo_practice())) &&
                                p1_hit_combo_practice() >= 5 &&
                                p1_hit_combo_practice() > prev(p1_hit_combo_practice()) &&
                                never(p1_hit_combo_practice() < prev(p1_hit_combo_practice()))
                            )
)

achievement("Might As Well Beat-em-Up", "Perform an 7-hit combo with Keith Wayne using Knuckle Bomber.", 5,
            trigger =       (
                                sp_moves_macro_protection() &&
                                game_mode() == 0x00 &&
                                p1_current_character() == characters["Keith Wayne"] &&
                                once(__ornext((p1_move_ids_story_mode() == 0x3b || p1_move_ids_story_mode() == 0x62)) && p1_hit_combo_story_mode() > prev(p1_hit_combo_story_mode())) &&
                                p1_hit_combo_story_mode() >= 7 &&
                                p1_hit_combo_story_mode() > prev(p1_hit_combo_story_mode()) &&
                                never(p1_hit_combo_story_mode() < prev(p1_hit_combo_story_mode()))
                            )
                            ||
                            (
                                sp_moves_macro_protection() &&
                                game_mode() >= 0x06 && game_mode() <= 0x09 &&
                                p1_current_character() == characters["Keith Wayne"] &&
                                once(__ornext((p1_move_ids_practice() == 0x3b || p1_move_ids_practice() == 0x62)) && p1_hit_combo_practice() > prev(p1_hit_combo_practice())) &&
                                p1_hit_combo_practice() >= 7 &&
                                p1_hit_combo_practice() > prev(p1_hit_combo_practice()) &&
                                never(p1_hit_combo_practice() < prev(p1_hit_combo_practice()))
                            )
)

achievement("Charging Ahead of the Herd", "Perform an 6-hit combo with White Buffalo using Tackle Blow.", 4,
            trigger =       (
                                sp_moves_macro_protection() &&
                                game_mode() == 0x00 &&
                                p1_current_character() == characters["White Buffalo"] &&
                                once(__ornext((p1_move_ids_story_mode() == 0x3c || p1_move_ids_story_mode() == 0x63)) && p1_hit_combo_story_mode() > prev(p1_hit_combo_story_mode())) &&
                                p1_hit_combo_story_mode() >= 6 &&
                                p1_hit_combo_story_mode() > prev(p1_hit_combo_story_mode()) &&
                                never(p1_hit_combo_story_mode() < prev(p1_hit_combo_story_mode()))
                            )
                            ||
                            (
                                sp_moves_macro_protection() &&
                                game_mode() >= 0x06 && game_mode() <= 0x09 &&
                                p1_current_character() == characters["White Buffalo"] &&
                                once(__ornext((p1_move_ids_practice() == 0x3c || p1_move_ids_practice() == 0x63)) && p1_hit_combo_practice() > prev(p1_hit_combo_practice())) &&
                                p1_hit_combo_practice() >= 6 &&
                                p1_hit_combo_practice() > prev(p1_hit_combo_practice()) &&
                                never(p1_hit_combo_practice() < prev(p1_hit_combo_practice()))
                            )
)

achievement("Face of Fear", "Perform an 4-hit combo with Otane Gouketsuji using Ikaku Gan.", 4,
            trigger =       (
                                sp_moves_macro_protection() &&
                                game_mode() == 0x00 &&
                                p1_current_character() == characters["Otane Goketsuji"] &&
                                once(__ornext((p1_move_ids_story_mode() == 0x3c || p1_move_ids_story_mode() == 0x63)) && p1_hit_combo_story_mode() > prev(p1_hit_combo_story_mode())) &&
                                p1_hit_combo_story_mode() >= 4 &&
                                p1_hit_combo_story_mode() > prev(p1_hit_combo_story_mode()) &&
                                never(p1_hit_combo_story_mode() < prev(p1_hit_combo_story_mode()))
                            )
                            ||
                            (
                                sp_moves_macro_protection() &&
                                game_mode() >= 0x06 && game_mode() <= 0x09 &&
                                p1_current_character() == characters["Otane Goketsuji"] &&
                                once(__ornext((p1_move_ids_practice() == 0x3c || p1_move_ids_practice() == 0x63)) && p1_hit_combo_practice() > prev(p1_hit_combo_practice())) &&
                                p1_hit_combo_practice() >= 4 &&
                                p1_hit_combo_practice() > prev(p1_hit_combo_practice()) &&
                                never(p1_hit_combo_practice() < prev(p1_hit_combo_practice()))
                            )
)

achievement("Prefers the Air", "Perform an 11-hit combo with Saizo Hattori using Shin Sora Senpu Zan.", 5,
            trigger =       (
                                sp_moves_macro_protection() &&
                                game_mode() == 0x00 &&
                                p1_current_character() == characters["Saizo Hattori"] &&
                                once(__ornext((p1_move_ids_story_mode() == 0x3d || p1_move_ids_story_mode() == 0x64)) && p1_hit_combo_story_mode() > prev(p1_hit_combo_story_mode())) &&
                                p1_hit_combo_story_mode() >= 11 &&
                                p1_hit_combo_story_mode() > prev(p1_hit_combo_story_mode()) &&
                                never(p1_hit_combo_story_mode() < prev(p1_hit_combo_story_mode()))
                            )
                            ||
                            (
                                sp_moves_macro_protection() &&
                                game_mode() >= 0x06 && game_mode() <= 0x09 &&
                                p1_current_character() == characters["Saizo Hattori"] &&
                                once(__ornext((p1_move_ids_practice() == 0x3d || p1_move_ids_practice() == 0x64)) && p1_hit_combo_practice() > prev(p1_hit_combo_practice())) &&
                                p1_hit_combo_practice() >= 11 &&
                                p1_hit_combo_practice() > prev(p1_hit_combo_practice()) &&
                                never(p1_hit_combo_practice() < prev(p1_hit_combo_practice()))
                            )
)

achievement("Leg Day", "Perform an 3-hit combo with Angela Belti using Smash Kick.", 3,
            trigger =       (
                                sp_moves_macro_protection() &&
                                game_mode() == 0x00 &&
                                p1_current_character() == characters["Angela Belti"] &&
                                once(__ornext((p1_move_ids_story_mode() == 0x3d || p1_move_ids_story_mode() == 0x64)) && p1_hit_combo_story_mode() > prev(p1_hit_combo_story_mode())) &&
                                p1_hit_combo_story_mode() >= 3 &&
                                p1_hit_combo_story_mode() > prev(p1_hit_combo_story_mode()) &&
                                never(p1_hit_combo_story_mode() < prev(p1_hit_combo_story_mode()))
                            )
                            ||
                            (
                                sp_moves_macro_protection() &&
                                game_mode() >= 0x06 && game_mode() <= 0x09 &&
                                p1_current_character() == characters["Angela Belti"] &&
                                once(__ornext((p1_move_ids_practice() == 0x3d || p1_move_ids_practice() == 0x64)) && p1_hit_combo_practice() > prev(p1_hit_combo_practice())) &&
                                p1_hit_combo_practice() >= 3 &&
                                p1_hit_combo_practice() > prev(p1_hit_combo_practice()) &&
                                never(p1_hit_combo_practice() < prev(p1_hit_combo_practice()))
                            )
)

achievement("Furious Fists", "Perform an 26-hit combo with Thin Nen using Jubakufu three times and a Rekkouken.", 5,
            trigger =       (
                                sp_moves_macro_protection() &&
                                game_mode() == 0x00 &&
                                p1_current_character() == characters["Thin Nen"] &&
                                tally(3, p1_move_ids_story_mode() == 0x3d && p1_hit_combo_story_mode() > prev(p1_hit_combo_story_mode())) &&
                                once(__ornext((p1_move_ids_story_mode() == 0x3a || p1_move_ids_story_mode() == 0x61)) && p1_hit_combo_story_mode() > prev(p1_hit_combo_story_mode())) &&
                                p1_hit_combo_story_mode() >= 26 &&
                                p1_hit_combo_story_mode() > prev(p1_hit_combo_story_mode()) &&
                                never(p1_hit_combo_story_mode() < prev(p1_hit_combo_story_mode()))
                            )
                            ||
                            (
                                sp_moves_macro_protection() &&
                                game_mode() >= 0x06 && game_mode() <= 0x09 &&
                                p1_current_character() == characters["Thin Nen"] &&
                                tally(3, p1_move_ids_practice() == 0x3d && p1_hit_combo_practice() > prev(p1_hit_combo_practice())) &&
                                once(__ornext((p1_move_ids_practice() == 0x3d || p1_move_ids_practice() == 0x64)) && p1_hit_combo_practice() > prev(p1_hit_combo_practice())) &&
                                p1_hit_combo_practice() >= 26 &&
                                p1_hit_combo_practice() > prev(p1_hit_combo_practice()) &&
                                never(p1_hit_combo_practice() < prev(p1_hit_combo_practice()))
                            )
)

achievement("Heart-ly a Challenge", "Perform an 4-hit combo with Young Otane using Chourenka.", 4,
            trigger =       (
                                sp_moves_macro_protection() &&
                                game_mode() == 0x00 &&
                                p1_true_in_game_character_story() == characters["Young Otane"] &&
                                once(__ornext((p1_move_ids_story_mode() == 0x3a || p1_move_ids_story_mode() == 0x61)) && p1_hit_combo_story_mode() > prev(p1_hit_combo_story_mode())) &&
                                p1_hit_combo_story_mode() >= 4 &&
                                p1_hit_combo_story_mode() > prev(p1_hit_combo_story_mode()) &&
                                never(p1_hit_combo_story_mode() < prev(p1_hit_combo_story_mode()))
                            )
                            ||
                            (
                                sp_moves_macro_protection() &&
                                game_mode() >= 0x06 && game_mode() <= 0x09 &&
                                p1_true_in_game_character_practice() == characters["Young Otane"] &&
                                once(__ornext((p1_move_ids_practice() == 0x3a || p1_move_ids_practice() == 0x61)) && p1_hit_combo_practice() > prev(p1_hit_combo_practice())) &&
                                p1_hit_combo_practice() >= 3 &&
                                p1_hit_combo_practice() > prev(p1_hit_combo_practice()) &&
                                never(p1_hit_combo_practice() < prev(p1_hit_combo_practice()))
                            )
)

// =========================================
//            Misc and Challenges              
// =========================================

achievement("Follow Your Instincts", "Win a round against your opponent without taking damage.", 2,
            trigger =       game_mode() == 0x00 &&
                            game_state() == IN_GAME &&
                            p1_health() == 0x66 &&
                            p1_has_won_round()
)

achievement("Insurance Won't Cover This", "Hit your opponent into a stage barrier and break it 12 times during a Story Mode playthrough.", 4,
            trigger =       game_mode() == 0x00 &&
                            once(story_mode_start()) &&
                            game_state() == IN_GAME &&
                            measured(tally(12,
                                            p1_hit_combo_story_mode() >= 0x01 && walls_broken() > prev(walls_broken())
                                          ) 
                                    ) &&
                            never(__ornext(game_state() == GAME_OVER || game_state() == MAIN_MENU))
)

achievement("The Power of Love", "As Young Otane, perform a Chourenka against every opponent during a Story Mode playthrough.", 10,
            trigger =       game_mode() == 0x00 &&
                            game_state() == IN_GAME &&
                            unless(p1_hit_combo_story_mode() == prev(p1_hit_combo_story_mode())) &&
                            measured(tally(9,
                                            once(current_arcade_fight() == 0x01 && p1_true_in_game_character_story() == characters["Young Otane"] && p1_move_property_story_mode() == 0x7c),
                                            once(current_arcade_fight() == 0x02 && p1_true_in_game_character_story() == characters["Young Otane"] && p1_move_property_story_mode() == 0x7c),
                                            once(current_arcade_fight() == 0x03 && p1_true_in_game_character_story() == characters["Young Otane"] && p1_move_property_story_mode() == 0x7c),
                                            once(current_arcade_fight() == 0x04 && p1_true_in_game_character_story() == characters["Young Otane"] && p1_move_property_story_mode() == 0x7c),
                                            once(current_arcade_fight() == 0x05 && p1_true_in_game_character_story() == characters["Young Otane"] && p1_move_property_story_mode() == 0x7c),
                                            once(current_arcade_fight() == 0x06 && p1_true_in_game_character_story() == characters["Young Otane"] && p1_move_property_story_mode() == 0x7c),
                                            once(current_arcade_fight() == 0x07 && p1_true_in_game_character_story() == characters["Young Otane"] && p1_move_property_story_mode() == 0x7c),
                                            once(current_arcade_fight() == 0x08 && p1_true_in_game_character_story() == characters["Young Otane"] && p1_move_property_story_mode() == 0x7c),
                                            once(current_arcade_fight() == 0x0a && p1_true_in_game_character_story() == characters["Young Otane"] && p1_move_property_story_mode() == 0x7c)
                                          ) 
                                    ) &&
                            ((never(__ornext(game_state() == GAME_OVER || game_state() == MAIN_MENU))) || always_true())
)

achievement("Only the Strong Survive", "Beat the game on Level-8 difficulty and using default settings.", 25,
            trigger =       options_difficulty() == 0x07 &&
                            options_time() == 0x02 &&
                            once(story_mode_start()) &&
                            game_beaten_any_lvl() &&
                            never(__ornext(game_state() == GAME_OVER || game_state() == MAIN_MENU))
)

achievement("True Leader of the Gouketsuji", "Beat the game without losing a match on Level-4 difficulty or higher and using default settings.", 25,
            trigger =       options_difficulty() >= 0x03 &&
                            options_time() == 0x02 &&
                            once(story_mode_start()) &&
                            trigger_when(game_beaten_any_lvl()) &&
                            never(p2_rounds_won() == 0x02 && prev(p2_rounds_won()) == 0x01) &&
                            never(__ornext(game_state() == GAME_OVER || game_state() == MAIN_MENU))
)


// =========================================
//               Leaderboards              
// =========================================

function leaderboard_score(char) {
    leaderboard(format("{0} - Best Score (1CC)", char), format("Highest score achieved while playing as {0} on Level-4 or higher, using default settings and no continues. Score updates at the end of each round and submits after you defeat Oume.", char),
                start =     options_difficulty() >= 0x03 &&
                            options_time() == 0x02 &&
                            p1_current_character() == characters[char] &&
                            story_mode_start(),
                cancel =    (p2_rounds_won() == 0x02 && prev(p2_rounds_won()) == 0x01) || (__ornext(game_state() == GAME_OVER || game_state() == MAIN_MENU || game_mode() != 0x00)),
                submit =    game_beaten_any_lvl(),
                value =     p1_score_sum(),
                format =    "SCORE", lower_is_better=false
    )    
}

leaderboard_score("Angela Belti")
leaderboard_score("Annie Hamilton")
leaderboard_score("Otane Goketsuji")
leaderboard_score("Young Otane")
leaderboard_score("Reiji Oyama")
leaderboard_score("Keith Wayne")
leaderboard_score("White Buffalo")
leaderboard_score("Thin Nen")
leaderboard_score("Saizo Hattori")