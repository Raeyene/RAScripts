// Fatal Fury: Wild Ambition
// #ID = 15378

//Settings
function settings_difficulty() => byte(0x0AC114)
function settings_time_count() => byte(0x0AC115)
function settings_rounds() => byte(0x0AC118)

//Game Stuff
function in_game_flag() => byte(0x0A5AB8)
function arcade_match() => byte(0x0AC03B)
function round_timer() => word(0x0AC040)
function current_round() => byte(0x0AC042)
function game_mode() => word(0x0AC05A)
function last_active_game_mode() => word(0x0AC05C)
function dream_match_flag() => byte(0x0AC316)
function training_mode_current_special_art() => byte(0x0AC3A8)
function training_mode_o_k_text_timer() => byte(0x0AC434)
function team_battle_player_amount() => byte(0x0ac438)
function team_battle_current_fight() => byte(0x0ac4cc)
function team_battle_p2_losses() => dword(0x0ac498)

function arcade_run_terry_timer() => dword(0x0ac0c0)
function arcade_run_andy_timer() => dword(0x0ac0c4)
function arcade_run_joe_timer() => dword(0x0ac0c8)
function arcade_run_mai_timer() => dword(0x0ac0cc)
function arcade_run_geese_timer() => dword(0x0ac0d0)
function arcade_run_kim_timer() => dword(0x0ac0d4)
function arcade_run_billy_timer() => dword(0x0ac0d8)
function arcade_run_yamazaki_timer() => dword(0x0ac0dc)
function arcade_run_raiden_timer() => dword(0x0ac0e0)
function arcade_run_toji_timer() => dword(0x0ac0e4)
function arcade_run_xiangfei_timer() => dword(0x0ac0e8)
function arcade_run_tsugumi_timer() => dword(0x0ac0ec)
function arcade_run_mr_karate_timer() => dword(0x0ac0f0)
function arcade_run_duck_king_timer() => dword(0x0ac0f4)
function arcade_match_current_timer() => dword(0x0a5e38)

//Character Data
function p1_current_character() => byte(0x0AC090)

characters = {
    "Terry": 0x01,
    "Andy": 0x02,
    "Joe": 0x03,
    "Mai": 0x04,
    "Geese": 0x05,
    "Geese_Alt": 0x0f,
    "Kim": 0x06,
    "Billy": 0x07,
    "Yamazaki": 0x08,
    "Raiden": 0x09,
    "Toji": 0x0a,
    "Xiangfei": 0x0b,
    "Tsugumi": 0x0c,
    "Mr. Karate": 0x0d,
    "Duck King": 0x0e,
}

function p2_current_character() => byte(0x0AC092)
function p1_active() => byte(0x0AC094)
function p2_active() => byte(0x0AC096)
function p1_moves() => word(0x0ACE7A)
function p1_rounds_won() => byte(0x0ACE98)
function p1_health() => word(0x0ACE9A)
function p1_power_gauge() => word(0x0ACECC)
function p2_health() => word(0x0AE6BA)

function team_battle_p1_char1() => dword(0x0ac468)
function team_battle_p1_char2() => dword(0x0ac46c)
function team_battle_p1_char3() => dword(0x0ac470)

//Utility Functions

function run_start() => once(arcade_match() == 0x00 && game_mode() == 0x0201 && prev(game_mode()) == 0x0203)

function p1_has_won_round() => p1_rounds_won() > prev(p1_rounds_won())

function default_settings() {
    return (
            settings_time_count() == 0x01 &&
            settings_rounds() == 0x01
    )
}

function game_beaten() {
    return (
                    (
                        arcade_match() == 0x07 && 
                        __ornext(word(0x0ac316) == 0x0101 || byte(0x0ac316) == 0x00) &&     // Beaten against Geese
                        p1_rounds_won() == 0x02 && prev(p1_rounds_won()) == 0x01
                    ) 
                    ||
                    (
                        arcade_match() == 0x08 &&                                           // Beaten against Mr. Karate
                        p1_rounds_won() == 0x02 && prev(p1_rounds_won()) == 0x01
                    )
    )
}

special_arts_dict_array = {
"Terry": [0, 1, 2, 3, 4, 5, 6, 7, 8],
"Andy": [0, 1, 2, 3, 4, 5, 6, 7],
"Joe": [0, 1, 2, 3, 5, 8, 9],
"Mai": [0, 1, 2, 3, 4, 5, 6],
"Geese": [0, 1, 2, 3, 4, 5, 6, 7, 8, 9],
"Kim": [0, 1, 2, 4, 6, 7, 8],
"Billy": [0, 2, 3, 4, 5, 8, 9, 10],
"Yamazaki": [0, 1, 2, 3, 4, 5, 6, 7, 8, 9],
"Raiden": [0, 1, 2, 3, 4, 5, 6],
"Toji": [0, 1, 2, 3, 4, 5],
"Xiangfei": [0, 1, 2, 3, 4, 5, 6, 7],
"Tsugumi": [0, 1, 2, 3, 4, 5, 6, 7, 8, 9],
"Mr. Karate": [0, 1, 2, 3, 4, 5, 6, 7, 8],
"Duck King": [0, 1, 2, 3, 4, 5, 6, 7, 8],
}

function special_arts_condition(char) {
    conditions_array = []
    for i in special_arts_dict_array[char] {
        array_push(conditions_array, once(training_mode_current_special_art() == i && training_mode_o_k_text_timer() > prev(training_mode_o_k_text_timer())))
    }
    return conditions_array
}

function team_battle_has_char(char) => team_battle_p1_char1() == char || team_battle_p1_char2() == char || team_battle_p1_char3() == char

function arcade_run_sum() => arcade_run_terry_timer() + arcade_run_andy_timer() + arcade_run_joe_timer() + arcade_run_mai_timer() + arcade_run_geese_timer() + arcade_run_kim_timer() + arcade_run_billy_timer() + arcade_run_yamazaki_timer() + arcade_run_raiden_timer() + arcade_run_toji_timer() + arcade_run_xiangfei_timer() + arcade_run_tsugumi_timer() + arcade_run_mr_karate_timer() + arcade_run_duck_king_timer()

// =========================================
//               Progression              
// =========================================

function achiev_beat_game_char(title, char) {
    achievement(title, format("Beat the game using {0} on any difficulty with default settings.", char), 10, type="win_condition",
                trigger =   default_settings() && // Default settings
                            p1_active() == 0x00 && // P1 is human
                            p2_active() == 0x01 && // P2 is CPU
                            run_start() && // Hitcount held for the achievement trigger at the start of the run
                            p1_current_character() == characters[char] && // Correct character for the run
                            never(game_mode() == 0x0203) && // Reset if in the title screen
                            trigger_when(game_beaten()) // Won against last opponent
    )
}

achiev_beat_game_char("Lone Wolf", "Terry")
achiev_beat_game_char("Thai Tornado", "Joe")
achiev_beat_game_char("Ruthless Grappler", "Raiden")
achiev_beat_game_char("Kung Fu Comet", "Xiangfei")
achiev_beat_game_char("Taekwondo Master", "Kim")
achiev_beat_game_char("Blazing Kunoichi", "Mai")
achiev_beat_game_char("Disciplined Ninja", "Andy")
achiev_beat_game_char("Psycho Fang", "Yamazaki")
achiev_beat_game_char("Slam-Happy Brawler", "Tsugumi")
achiev_beat_game_char("Stoic Mentor", "Toji")
achiev_beat_game_char("Swift Trickster", "Billy")
achiev_beat_game_char("Karate Sage", "Mr. Karate")
achiev_beat_game_char("Funky Fighter", "Duck King")

achievement("Tyrant King", "Beat the game using Geese on any difficulty with default settings.", 10, type="win_condition",      // HAD TO MAKE A SEPARATE ONE BECAUSE GEESE HAS AN ALT ID FOR HIS TUXEDO COSTUME NGHHHHHHHHH SNK WHYYYYYYYYYY
            trigger =       default_settings() &&
                            p1_active() == 0x00 &&
                            p2_active() == 0x01 &&
                            run_start() &&
                            __ornext(p1_current_character() == characters["Geese"] || p1_current_character() == characters["Geese_Alt"]) &&
                            never(game_mode() == 0x0203) &&
                            trigger_when(game_beaten())
)

// =========================================
//             Special Arts              
// =========================================

function achiev_special_arts_complete(title, char, points) {
    achievement(title, format("On Training Mode, perform every move from {0}'s Special Arts list.", char), points,
                trigger =   in_game_flag() == 0x01 &&
                            unless(game_mode() != 0x801) &&
                            unless(p1_current_character() != characters[char]) &&
                            measured(tally(length(special_arts_dict_array[char]), special_arts_condition(char)))
    )
}

achiev_special_arts_complete("Heat Up Geyser", "Terry", 3)
achiev_special_arts_complete("Turbulence Upper", "Joe", 3)
achiev_special_arts_complete("Circle Hurricane", "Raiden", 4)
achiev_special_arts_complete("Fanatic Fang", "Xiangfei", 3)
achiev_special_arts_complete("Phoenix Flattner", "Kim", 3)
achiev_special_arts_complete("Neo Lotus Storm", "Mai", 3)
achiev_special_arts_complete("Thorough Shredding Rush", "Andy", 3)
achiev_special_arts_complete("Yondan Drill", "Yamazaki", 5)
achiev_special_arts_complete("Osaka Naniwa Death Lock", "Tsugumi", 5)
achiev_special_arts_complete("Mortally Inspire", "Toji", 5)
achiev_special_arts_complete("Salamander Streamer", "Billy", 3)
achiev_special_arts_complete("Tiger Boisterous Dance", "Mr. Karate", 5)
achiev_special_arts_complete("Space Cowboy", "Duck King", 5)

achievement("Deadly Rave", "On Training Mode, perform every move from Geese's Special Arts list.", 10,      // HAD TO MAKE A SEPARATE ONE BECAUSE GEESE HAS AN ALT ID FOR HIS TUXEDO COSTUME NGHHHHHHHHH SNK WHYYYYYYYYYY
            trigger =       in_game_flag() == 0x01 &&
                            unless(game_mode() != 0x801) &&
                            unless(__ornext(p1_current_character() != characters["Geese"] && p1_current_character() != characters["Geese_Alt"])) &&
                            measured(tally(length(special_arts_dict_array["Geese"]), special_arts_condition("Geese")))
)

// =========================================
//               Team Battle              
// =========================================

achievement("South Town Crew", "On Team Battle Mode, win against the CPU playing as the OG Fatal Fury characters (Terry, Andy & Joe).", 4,
            trigger =   game_mode() == 0x1001 &&
                        p1_active() == 0x00 &&
                        p2_active() == 0x01 &&
                        team_battle_has_char(characters["Terry"]) &&
                        team_battle_has_char(characters["Andy"]) &&
                        team_battle_has_char(characters["Joe"]) &&
                        once(team_battle_current_fight() == 0x01 && prev(team_battle_current_fight()) == 0x00) &&
                        never(team_battle_current_fight() == 0x00) &&
                        never(game_mode() != 0x1001) &&
                        trigger_when(team_battle_p2_losses() == 0x03 && prev(team_battle_p2_losses()) == 0x02)
)

achievement("Mayhem Crew", "On Team Battle Mode, win against the CPU while playing as the villains (Geese, Billy & Yamazaki).", 4,
            trigger =   game_mode() == 0x1001 &&
                        p1_active() == 0x00 &&
                        p2_active() == 0x01 &&
                        team_battle_has_char(characters["Geese"]) &&
                        team_battle_has_char(characters["Billy"]) &&
                        team_battle_has_char(characters["Yamazaki"]) &&
                        once(team_battle_current_fight() == 0x01 && prev(team_battle_current_fight()) == 0x00) &&
                        never(team_battle_current_fight() == 0x00) &&
                        never(game_mode() != 0x1001) &&
                        trigger_when(team_battle_p2_losses() == 0x03 && prev(team_battle_p2_losses()) == 0x02)
)

achievement("Newcomers Crew", "On Team Battle Mode, win against the CPU while playing as the one-off characters (Tsugumi, Toji & Mr. Karate).", 4,
            trigger =   game_mode() == 0x1001 &&
                        p1_active() == 0x00 &&
                        p2_active() == 0x01 &&
                        team_battle_has_char(characters["Tsugumi"]) &&
                        team_battle_has_char(characters["Toji"]) &&
                        team_battle_has_char(characters["Mr. Karate"]) &&
                        once(team_battle_current_fight() == 0x01 && prev(team_battle_current_fight()) == 0x00) &&
                        never(team_battle_current_fight() == 0x00) &&
                        never(game_mode() != 0x1001) &&
                        trigger_when(team_battle_p2_losses() == 0x03 && prev(team_battle_p2_losses()) == 0x02)
)

achievement("Random Crew", "On Team Battle Mode, win against the CPU using the random selection option.", 5,
            trigger =   game_mode() == 0x1001 &&
                        p1_active() == 0x00 &&
                        p2_active() == 0x01 &&
                        team_battle_player_amount() == 0x04 &&
                        once(team_battle_current_fight() == 0x01 && prev(team_battle_current_fight()) == 0x00) &&
                        never(team_battle_current_fight() == 0x00) &&
                        never(game_mode() != 0x1001) &&
                        trigger_when(team_battle_p2_losses() == 0x06 && prev(team_battle_p2_losses()) == 0x05)
)

// =========================================
//           Challenges & Misc              
// =========================================

achievement("Roll Recovery", "Perform a Roll Recovery.", 2,
            trigger =   in_game_flag() == 0x01 &&
                        p1_active() == 0x00 &&
                        p1_moves() == 0x013e && prev(p1_moves() != 0x013e)
)

achievement("Guard Impact", "Perform a Guard Impact.", 2,
            trigger =   in_game_flag() == 0x01 &&
                        p1_active() == 0x00 &&
                        ((p1_moves() == 0x0153 && prev(p1_moves() != 0x0153)) || (p1_moves() == 0x0154 && prev(p1_moves() != 0x0154)))
)

achievement("Excellent Execution", "Win a round against your opponent without taking damage.", 4,
            trigger =   __ornext(game_mode() == 0x1001 || game_mode() == 0x0201) &&
                        in_game_flag() == 0x01 &&
                        p1_active() == 0x00 &&
                        p2_active() == 0x01 &&
                        p1_health() == 0x0170 && p1_has_won_round() 
)

achievement("Wildest of All Ambitions", "Beat the game on the Hardest difficulty with default settings.", 25,
            trigger =   default_settings() &&
                        settings_difficulty() == 0x03 &&
                        p1_active() == 0x00 &&
                        p2_active() == 0x01 &&
                        run_start() &&
                        never(game_mode() == 0x0203) &&
                        trigger_when(game_beaten())
)

achievement("The Dream Match", "Find Mr. Karate on Arcade Mode and defeat him on any difficulty with default settings.", 50,
            trigger =   default_settings() &&
                        p1_active() == 0x00 &&
                        p2_active() == 0x01 &&
                        run_start() &&
                        never(game_mode() == 0x0203) &&
                        never(arcade_match() <= 0x07 && word(0x0ac316) == 0x0101) &&
                        trigger_when(
                                    arcade_match() == 0x08 &&
                                    p1_rounds_won() == 0x02 && prev(p1_rounds_won()) == 0x01
                                    )
)

// =========================================
//              Leaderboards              
// =========================================

leaderboard("Arcade Speedrun - Easy", "Best time for an Arcade Mode clear on Easy difficulty. Time is submitted once you beat the last opponent.",
           start =  settings_difficulty() == 0x00 && arcade_match() == 0x07 &&  
                    p1_rounds_won() == 0x02 && prev(p1_rounds_won()) == 0x01,
           cancel = always_false(),
           submit = always_true(),
           value =  arcade_run_sum() + arcade_match_current_timer(),
           format = "FRAMES", lower_is_better=true)

leaderboard("Arcade Speedrun - Medium", "Best time for an Arcade Mode clear on Normal difficulty. Time is submitted once you beat the last opponent.",
           start =  settings_difficulty() == 0x01 && arcade_match() == 0x07 &&  
                    p1_rounds_won() == 0x02 && prev(p1_rounds_won()) == 0x01,
           cancel = always_false(),
           submit = always_true(),
           value =  arcade_run_sum() + arcade_match_current_timer(),
           format = "FRAMES", lower_is_better=true)

leaderboard("Arcade Speedrun - Hard", "Best time for an Arcade Mode clear on Hard difficulty. Time is submitted once you beat the last opponent.",
           start =  settings_difficulty() == 0x02 && arcade_match() == 0x07 &&  
                    p1_rounds_won() == 0x02 && prev(p1_rounds_won()) == 0x01,
           cancel = always_false(),
           submit = always_true(),
           value =  arcade_run_sum() + arcade_match_current_timer(),
           format = "FRAMES", lower_is_better=true)

leaderboard("Arcade Speedrun - Hardest", "Best time for an Arcade Mode clear on Hardest difficulty. Time is submitted once you beat the last opponent.",
           start =  settings_difficulty() == 0x03 && arcade_match() == 0x07 &&  
                    p1_rounds_won() == 0x02 && prev(p1_rounds_won()) == 0x01,
           cancel = always_false(),
           submit = always_true(),
           value =  arcade_run_sum() + arcade_match_current_timer(),
           format = "FRAMES", lower_is_better=true)