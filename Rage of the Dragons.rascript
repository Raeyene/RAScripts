// Rage of the Dragons
// #ID = 12228

// General Data

function p1_active() => bit0(0x691B)
function p2_active() => bit1(0x691B)

function game_state() => word(0x097A)
function aes_game_mode() => byte(0x69F4)
function game_current_arcade_match() => byte(0x6908)
function mvs_aes_flag() => bit7(0xFD83)

function settings_power_gauge() => byte(0xF08C)
function settings_play_time() => byte(0xF08D)
function settings_difficulty() => byte(0xFD8B)

function p1_moves() => byte(0x23E0)
function p1_hit_combo() => byte(0x2350)
function p1_super_gauge() => byte(0x24E2)
function p1_current_character() => byte(0x2472)
function p1_1st_character() => byte(0x6BE2)
function p1_2nd_character() => byte(0x6BE6)

characters = {
    "Billy": 0x00,
    "Lynn": 0x01,
    "Radel": 0x02,
    "Annie": 0x03,
    "Cassandra": 0x04,
    "Oni": 0x05,
    "Pepe": 0x06,
    "Pupa": 0x07,
    "Alice": 0x08,
    "Elias": 0x09,
    "Jones": 0x0A,
    "Kang": 0x0B,
    "Sonia": 0x0C,
    "Jimmy": 0x0D,
    "Abubo": 0x0E,
    "Johann": 0x0F
}

function p1_current_character_health() => word(0x24CE)
function p1_subcharacter_health() => byte(0x27C2)
function p1_match_rank() => byte(0x69F2)

function p1_stats_ground_impacts() => word(0x6B3C)
function p1_stats_air_impacts() => word(0x6B3E)
function p1_stats_duplex_attacks() => word(0x6B40)
function p1_stats_duplex_attack_followups() => word(0x6B42)
function p1_stats_special_moves() => word(0x6B44)
function p1_stats_super_moves() => word(0x6B46)
function p1_stats_total_hits() => word(0x6B48)
function p1_stats_hits_blocked_by_p2() => word(0x6B4A)
function p1_stats_perfect_wins() => word(0x6B50)

function p1_score_0xx0000() => byte(0x6B36)
function p1_score_x000000() => byte(0x6B37)
function p1_score_00000xx() => byte(0x6B38)
function p1_score_000xx00() => byte(0x6B39)

function p2_current_character_health() => word(0x2356)
function p2_subcharacter_health() => byte(0x2646)
function p2_1st_character() => byte(0x6BF0)
function p2_2nd_character() => byte(0x6BF4)
function p2_taking_damage() => bit2(0x22DB)

function left_wall_condition() => byte(0x3DC6)
function right_wall_condition() => byte(0x3F3E)
function game_round_timer() => byte(0x6B10)


// Utility Functions

function default_settings() {
    return (
            (
                (mvs_aes_flag() == 0x00 && settings_difficulty() >= 0x02) || 
                (mvs_aes_flag() == 0x01 && settings_difficulty() >= 0x03)
            ) &&
            settings_play_time() == 0x01 &&
            settings_power_gauge() == 0x00
    )
}

function run_start() {
    return (
            game_state() != prev(game_state()) &&
            game_state() == 0x2600 && 
            game_current_arcade_match() == 0x00
    )
}

function game_beaten() {
    return (
            game_current_arcade_match() == 0x07 &&
            game_state() == 0x3303 && 
            game_state() != prev(game_state())
    )
}

function in_title_screen() => __ornext(game_state() == 0x2900 || game_state() == 0x3800 || game_state() == 0x3801)
function p1_team_has_char(char_id) => p1_1st_character() == char_id || p1_2nd_character() == char_id
function p1_dont_have_char(char_id) => p1_1st_character() != char_id && p1_2nd_character() != char_id

function p1_double_slot_check(char1, char2) {
    return(
            (p1_1st_character() == char1 && p1_2nd_character() == char2)
            ||
            (p1_1st_character() == char2 && p1_2nd_character() == char1)
    )
}

function p1_moves_range(move1, move2) {
    return(
            p1_moves() >= move1 && p1_moves() <= move2
    )
}


// =========================================
//               Win Condition              
// =========================================

achievement("The Dictator's Days Are Over", "Beat the game using any settings.", 5, type = "win_condition",
            trigger =   game_beaten()
)


// =========================================
//                Team Beats              
// =========================================

function achiev_beat_game_team(title, char1, char2) {
    achievement(title, format("Beat the game with {0} and {1} on default settings.", char1, char2), 10,
                trigger =   default_settings() &&
                            once(run_start()) &&
                            p1_team_has_char(characters[char1]) &&
                            p1_team_has_char(characters[char2]) &&
                            trigger_when(game_beaten()) &&
                            never(p2_active() == 0x01) &&
                            never(p1_dont_have_char(characters[char1]) && p2_current_character_health() == 0x00 && prev(p2_current_character_health()) > 0x00) &&
                            never(p1_dont_have_char(characters[char2]) && p2_current_character_health() == 0x00 && prev(p2_current_character_health()) > 0x00) &&
                            never(in_title_screen())
    )
}

achiev_beat_game_team("Splendid String from China", "Billy", "Lynn")
achiev_beat_game_team("Beat Out", "Radel", "Annie")
achiev_beat_game_team("Violent Death", "Cassandra", "Oni")
achiev_beat_game_team("Cheer Up!", "Pepe", "Pupa")
achiev_beat_game_team("Exorcism", "Alice", "Elias")
achiev_beat_game_team("Funky Togetherness", "Jones", "Kang")
achiev_beat_game_team("Dragon's Blues", "Sonia", "Jimmy")
achiev_beat_game_team("Draconic Duo", "Billy", "Jimmy")

achievement("Go Big or Go Home", "Beat the game with Abubo and any other character on default settings.", 10,
            trigger =       default_settings() &&
                            once(run_start()) &&
                            p1_team_has_char(characters["Abubo"]) &&
                            trigger_when(game_beaten()) &&
                            never(p2_active() == 0x01) && 
                            never(
                                    p1_1st_character() != characters["Abubo"] && p1_2nd_character() != characters["Abubo"] && 
                                    p2_current_character_health() == 0x00 && prev(p2_current_character_health()) > 0x00
                                ) &&
                            never(in_title_screen())
)


// =========================================
//              Misc/Mechanics              
// =========================================

achievement("We Love Autocombos!", "Perform both variants of a First Impact in a match.", 2,
            trigger =       p1_active() == 0x01 &&
                            measured(tally(2,
                                    once(game_state() == 0x2400 && p1_stats_air_impacts() > prev(p1_stats_air_impacts())),
                                    once(game_state() == 0x2400 && p1_stats_ground_impacts() > prev(p1_stats_ground_impacts()))
                                        ) 
                                    ) &&
                            never(p2_active() == 0x01) && 
                            never(game_state() != 0x2400) &&
                            never(in_title_screen())
)

achievement("Invest Into Defense", "Perform a Guard Cancel.", 2,
            trigger =       p1_active() == 0x01 &&
                            p1_moves() == 0x59 && 
                            p1_hit_combo() > prev(p1_hit_combo()) &&
                            never(p2_active() == 0x01) && 
                            never(game_state() != 0x2400) &&
                            never(in_title_screen())
)

achievement("Property Damage With a Purpose", "Break a stage's wall by hitting the opponent into it.", 2,
            trigger =       p1_active() == 0x01 &&
                            p2_taking_damage() == 0x01 &&
                            (
                                left_wall_condition() == 0x00 && prev(left_wall_condition()) == 0x01 || 
                                right_wall_condition() == 0x00 && prev(right_wall_condition()) == 0x01
                            ) &&
                            never(p1_current_character_health() == 0x00) &&
                            never(p2_active() == 0x01) && 
                            never(game_state() != 0x2400) &&
                            never(in_title_screen())
)

achievement("Dragon's Impact", "Defeat an opponent without taking damage.", 3,
            trigger =       p1_active() == 0x01 &&
                            p1_stats_perfect_wins() > prev(p1_stats_perfect_wins()) &&
                            never(p2_active() == 0x01) && 
                            never(game_state() != 0x2400) &&
                            never(in_title_screen())
)


// =========================================
//              Duplex Attacks              
// =========================================

function achiev_duplex_team(title, char1, char2) {
    achievement(title, format("Land {0} and {1}'s Duplex Attack.", char1, char2), 3,
                trigger =   p1_active() == 0x01 &&
                            p1_team_has_char(characters[char1]) &&
                            p1_team_has_char(characters[char2]) &&
                            p1_moves() == 0xb8 && 
                            p1_moves() != prev(p1_moves()) &&
                            never(p2_active() == 0x01) &&
                            never(p1_hit_combo() < prev(p1_hit_combo())) &&
                            never(game_state() != 0x2400) &&
                            never(in_title_screen())
    )
}

achiev_duplex_team("Flash Collision", "Billy", "Lynn")
achiev_duplex_team("Sparring Strike", "Radel", "Annie")
achiev_duplex_team("Flash Crash", "Cassandra", "Oni")
achiev_duplex_team("Shock Impact", "Pepe", "Pupa")
achiev_duplex_team("Twilight Pyre", "Alice", "Elias")
achiev_duplex_team("Action Stunt", "Jones", "Kang")
achiev_duplex_team("Blazing Volley", "Sonia", "Jimmy")


// =========================================
//             Super Move Finish              
// =========================================

function achiev_super_finish(title, char, move1, move2) {
    achievement(title, format("Finish an opponent with {0}'s Level 2 Super.", char), 4,
                trigger =   p1_active() == 0x01 &&
                            p1_current_character() == characters[char] &&
                            p1_moves_range(move1, move2) &&
                            p2_current_character_health() == 0x00 && prev(p2_current_character_health()) > 0x00 &&
                            never(p2_active() == 0x01) &&
                            // never(p1_hit_combo() < prev(p1_hit_combo())) &&
                            never(game_state() != 0x2400) &&
                            never(in_title_screen())
    )
}

achiev_super_finish("Back Slash", "Billy", 0xd8, 0xda)
achiev_super_finish("Kouryuuken Ougi Hiryuu", "Lynn", 0xd0, 0xd4)
achiev_super_finish("Silent Sword", "Radel", 0xcb, 0xcb)
achiev_super_finish("Cross Sword", "Annie", 0xda, 0xdb)
achiev_super_finish("Bloody Mess", "Oni", 0xd4, 0xd5)
achiev_super_finish("Quetzalcoatl", "Pepe", 0xd2, 0xd2)
achiev_super_finish("Red Rose", "Alice", 0xcd, 0xce)
achiev_super_finish("Maximum Delirium", "Elias", 0xd1, 0xd2)
achiev_super_finish("Groove Master", "Jones", 0xd0, 0xd1)
achiev_super_finish("Body Press Special", "Kang", 0xd6, 0xdb)
achiev_super_finish("Gun Blow", "Jimmy", 0xd3, 0xd4)
achiev_super_finish("Abubo Slam", "Abubo", 0xd7, 0xd9)


achievement("Guardian Mercy", "Finish an opponent with Sonia's Level 2 Super.", 4,
            trigger =       p1_active() == 0x01 &&
                            p1_current_character() == characters["Sonia"] &&
                            (
                                p1_moves() == 0xd1 ||
                                p1_moves() == 0xd3
                            ) &&
                            p2_current_character_health() == 0x00 && prev(p2_current_character_health()) > 0x00 &&
                            never(p2_active() == 0x01) &&
                            // never(p1_hit_combo() < prev(p1_hit_combo())) &&
                            never(game_state() != 0x2400) &&
                            never(in_title_screen())
)

achievement("White Wave", "Finish an opponent with Cassandra's Level 2 Super.", 4,
            trigger =       p1_active() == 0x01 &&
                            p1_current_character() == characters["Cassandra"] &&
                            (
                                p1_moves() == 0xd6 ||
                                p1_moves() == 0xd7 ||
                                p1_moves() == 0xd9
                            ) &&
                            p2_current_character_health() == 0x00 && prev(p2_current_character_health()) > 0x00 &&
                            never(p2_active() == 0x01) &&
                            // never(p1_hit_combo() < prev(p1_hit_combo())) &&
                            never(game_state() != 0x2400) &&
                            never(in_title_screen())
)

achievement("Au", "Finish an opponent with Pupa's Standard Level 2 Super.", 4,
            trigger =       p1_active() == 0x01 &&
                            p1_current_character() == characters["Pupa"] &&
                            p1_moves() == 0xd2 &&
                            p2_current_character_health() == 0x00 && prev(p2_current_character_health()) > 0x00 &&
                            never(p2_active() == 0x01) &&
                            // never(p1_hit_combo() < prev(p1_hit_combo())) &&
                            never(game_state() != 0x2400) &&
                            never(in_title_screen())
)


// =========================================
//                Challenges              
// =========================================

achievement("Combo-ing 101", "Perform a combo that has a Wall Bounce, a First Impact and a Super Move.", 5,
            trigger =       p1_active() == 0x01 &&
                            once(game_state() == 0x2400 && __ornext(p1_stats_air_impacts() > prev(p1_stats_air_impacts()) || p1_stats_ground_impacts() > prev(p1_stats_ground_impacts()))) &&
                            once(game_state() == 0x2400 && p1_stats_super_moves() > prev(p1_stats_super_moves())) &&
                            tally(1,
                                    once(game_state() == 0x2400 && p2_taking_damage() == 0x01 && left_wall_condition() == 0x01 && prev(left_wall_condition()) == 0x02),
                                    once(game_state() == 0x2400 && p2_taking_damage() == 0x01 && right_wall_condition() == 0x01 && prev(right_wall_condition()) == 0x02)
                                ) &&
                            never(p2_active() == 0x01) &&
                            never(p1_hit_combo() < prev(p1_hit_combo())) &&
                            never(game_state() != 0x2400) &&
                            never(in_title_screen())
)

achievement("Quebra-Queixo", "As Pupa, finish an opponent by performing a Level 2 Queixada.", 5,
            trigger =       p1_active() == 0x01 &&
                            p1_current_character() == characters["Pupa"] &&
                            once(p1_moves() == 0xcc) &&
                            p2_current_character_health() == 0x00 && prev(p2_current_character_health()) > 0x00 &&
                            never(p2_active() == 0x01) &&
                            never(p1_hit_combo() < prev(p1_hit_combo())) &&
                            never(game_state() != 0x2400) &&
                            never(in_title_screen())
)

achievement("That Should Be Illegal", "As Jimmy and Sonia, connect the end of your Duplex into a Gun Blow during a match.", 5,
            trigger =       p1_active() == 0x01 &&
                            p1_team_has_char(characters["Jimmy"]) &&
                            p1_team_has_char(characters["Sonia"]) &&
                            once(p1_moves() == 0xb8) &&
                            once(p1_current_character() == 0x0d && p1_moves() == 0xd2 && p1_hit_combo() > prev(p1_hit_combo())) &&
                            never(p2_active() == 0x01) &&
                            never(p1_hit_combo() < prev(p1_hit_combo())) &&
                            never(game_state() != 0x2400) &&
                            never(in_title_screen())
)

achievement("Raging Skills", "Obtain an SSS Rank at the end of a match.", 10,
            trigger =       p1_active() == 0x01 &&
                            p1_match_rank() == 0x07 &&
                            game_state() == 0x3600 &&
                            game_state() != prev(game_state()) &&
                            never(p2_active() == 0x01)
)

achievement("Double Dragon", "Beat the game on Level-8 with default settings.", 25,
            trigger =       settings_play_time() == 0x01 &&
                            settings_power_gauge() == 0x00 &&
                            settings_difficulty() == 0x07 &&
                            once(run_start()) &&
                            game_beaten() &&
                            never(p2_active() == 0x01) && 
                            never(in_title_screen())
)

achievement("Dragon's Rage", "Beat the game without using a continue with default settings.", 50,
            trigger =       default_settings() &&
                            once(run_start()) &&
                            trigger_when(game_beaten()) &&
                            never(p2_active() == 0x01) &&
                            never(game_state() == 0x3500) &&
                            never(in_title_screen())
)

// =========================================
//               Leaderboards              
// =========================================

function leaderboard_score(char1, char2) {
    leaderboard(format("{0} & {1} - Score Ranking", char1, char2), format("Highest score achieved while playing as {0} and {1} on default settings or higher. Score submits at the ending cutscene.", char1, char2), 
            start = default_settings() &&
                    p1_team_has_char(characters[char1]) &&
                    p1_team_has_char(characters[char2]) &&
                    game_beaten(),
           cancel = always_false(),
           submit = always_true(),
           value = bcd(p1_score_00000xx()) + bcd(p1_score_000xx00() * 100) + bcd(p1_score_0xx0000() * 10000) + bcd(p1_score_x000000() * 1000000),
           format = "VALUE", lower_is_better=false
    )
}

leaderboard_score("Billy", "Lynn")
leaderboard_score("Radel", "Annie")
leaderboard_score("Cassandra", "Oni")
leaderboard_score("Pepe", "Pupa")
leaderboard_score("Alice", "Elias")
leaderboard_score("Jones", "Kang")
leaderboard_score("Sonia", "Jimmy")
leaderboard_score("Billy", "Jimmy")


leaderboard("Random Pairing - Score Ranking", "Highest score achieved while playing as any non-standard pairing on default settings or higher. Score submits at the ending cutscene.", 
            start = default_settings() &&
                    unless(p1_double_slot_check(characters["Billy"], characters["Lynn"])) &&
                    unless(p1_double_slot_check(characters["Radel"], characters["Annie"])) &&
                    unless(p1_double_slot_check(characters["Cassandra"], characters["Oni"])) &&
                    unless(p1_double_slot_check(characters["Pepe"], characters["Pupa"])) &&
                    unless(p1_double_slot_check(characters["Alice"], characters["Elias"])) &&
                    unless(p1_double_slot_check(characters["Jones"], characters["Kang"])) &&
                    unless(p1_double_slot_check(characters["Sonia"], characters["Jimmy"])) &&
                    unless(p1_double_slot_check(characters["Billy"], characters["Jimmy"])) &&
                    game_beaten(),
           cancel = always_false(),
           submit = always_true(),
           value = bcd(p1_score_00000xx()) + bcd(p1_score_000xx00() * 100) + bcd(p1_score_0xx0000() * 10000) + bcd(p1_score_x000000() * 1000000),
           format = "VALUE", lower_is_better=false
)