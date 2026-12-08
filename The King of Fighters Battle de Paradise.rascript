// The King of Fighters: Battle de Paradise
// #ID = 32107

// Best Records

function pairpair_get_best_record() => word(0x00024C)
function syncro_fist_best_record() => word(0x00024E)
function it_s_back_best_record() => word(0x000250)
function bouzu_mekuri_best_record() => word(0x000252)
function nikuman_road_best_record() => word(0x000254)
function let_s_dance_best_record() => word(0x000256)
function ikari_targets_best_record() => word(0x000258)
function great_escape_best_record() => word(0x00025A)
function brian_flies_best_record() => word(0x00025C)
function sunset_carnival_best_record() => word(0x00025E)
function you_doubt_best_record() => word(0x000260)
function shadow_play_best_record() => word(0x000262)
function fast_fighter_best_record() => word(0x000264)
function top_presents_best_record() => word(0x000266)
function coin_jump_best_record() => word(0x000268)
function tank_best_record() => word(0x00026A)
function dark_maze_best_record() => word(0x00026C)
function boom_escape_jump_best_record() => word(0x00026E)
function daruma_otoshi_best_record() => word(0x000270)
function is_it_2000_best_record() => word(0x000272)
function move_none_best_record() => word(0x000274)
function boom_escape_omega_best_record() => word(0x000276)
function yosaku_best_record() => word(0x000278)


// Game Data

function game_state() => word(0x00002E)
GAME_RESULT = 0xff12

board_minigames = {
    "PairPair Get": 0xFF15,
    "Syncro-Fist": 0xFF16,
    "It's Back": 0xFF17,
    "Bouzu Mekuri": 0xFF18,
    "Nikuman Road": 0xFF19,
    "Let's Dance": 0xFF1A,
    "Ikari Targets": 0xFF1B,
    "Great Escape": 0xFF1C,
    "Brian Flies!": 0xFF1D,
    "Sunset Carnival": 0xFF1E,
    "You Doubt!": 0xFF1F,
    "Shadow Play": 0xFF20,
    "Fast Fighter": 0xFF21,
    "Top Presents": 0xFF22,
    "Coin Jump": 0xFF23,
    "Tank?": 0xFF24,
    "Dark Maze": 0xFF25,
    "Boom! Escape": 0xFF26,
    "Daruma Otoshi": 0xFF27,
    "Is It 2000?": 0xFF28,
    "Move: 'None'": 0xFF29,
    "Boom! Escape Omega": 0xFF2A
}
user_minigames = {
    "PairPair Get": 0xFF47,
    "Syncro-Fist": 0xFF48,
    "It's Back": 0xFF49,
    "Bouzu Mekuri": 0xFF4A,
    "Nikuman Road": 0xFF4B,
    "Let's Dance": 0xFF4C,
    "Ikari Targets": 0xFF4D,
    "Great Escape": 0xFF4E,
    "Brian Flies!": 0xFF4F,
    "Sunset Carnival": 0xFF50,
    "You Doubt!": 0xFF51,
    "Shadow Play": 0xFF52,
    "Fast Fighter": 0xFF53,
    "Top Presents": 0xFF54,
    "Coin Jump": 0xFF55,
    "Tank?": 0xFF56,
    "Dark Maze": 0xFF57,
    "Boom! Escape": 0xFF58,
    "Daruma Otoshi": 0xFF59,
    "Is It 2000?": 0xFF5A,
    "Move: 'None'": 0xFF5B,
    "Boom! Escape Omega": 0xFF5C,
    "Yosaku": 0xFF5D
}


function current_stage() => byte(0x000224)

stages = {
    "Battlefield": 0x0001,
    "NEST": 0x0002,
    "Amusement Park": 0x0003,
    "Museum": 0x0004,
    "Garou Canyon": 0x0005,
    "Athena World": 0x0006
}

function player_coins() => word(0x0002BA)
function player_stars() => word(0x0002BC)
function cpu_coins() => word(0x0002FC)
function cpu_stars() => word(0x0002FE)
function music_id() => word(0x00032A)
VICTORY_JINGLE = 0x004f
LOST_JINGLE = 0x004d
DRAW_JINGLE = 0x0028
YO_SA_KU_JINGLE = 0x0038

function sound_effect_ids() => word(0x00032C)
RECORD_SUBMIT = 0x00aa

function yosaku_current_stage() => byte(0x00201c)

function complementary_game_state() => word(0x000030)
function who_s_current_turn_is_it() => word(0x00021C)
function game_current_turn_in_match() => word(0x00021E)
function game_total_turns() => word(0x000220)
function game_screen_scroll_x_axis() => word(0x00022A)
function game_screen_scroll_y_axis() => word(0x00022C)
function bit_stats_striker_levels() => byte(0x00027A)
function options_text_speed() => word(0x000290)
function options_difficulty() => word(0x000292)
function ascii_player_character_profile_name() => dword(0x000296)
function player_character() => word(0x00029E)
function player_striker() => word(0x0002A0)
function player_striker_alignment() => word(0x0002A2)
function stats_player_ap() => dword(0x0002A8)
function stats_level_up_stars() => word(0x0002AC)
function player_current_position_on_the_board() => word(0x0002B6)

function p1_battle_result_win_stats() => word(0x0002BE)
function p1_battle_result_bonus_stats() => word(0x0002C0)
function player_s_amount_of_cards() => byte(0x0002C6)
function player_s_1st_card_slot() => word(0x0002C8)
function player_s_2nd_card_slot() => word(0x0002CA)
function player_s_3rd_card_slot() => word(0x0002CC)
function player_s_4th_card_slot() => word(0x0002CE)
function player_s_5th_card_slot() => word(0x0002D0)
function player_s_6th_card_slot() => word(0x0002D2)
function player_s_7th_card_slot() => word(0x0002D4)
function player_s_8th_card_slot() => word(0x0002D6)
function ascii_cpu_character_name() => dword(0x0002D8)
function cpu_character() => word(0x0002E0)
function cpu_striker() => word(0x0002E2)
function cpu_striker_alignment() => word(0x0002E4)
function cpu_current_position_on_the_board() => word(0x0002F8)

function cpu_battle_result_win_stats() => word(0x000300)
function cpu_battle_result_bonus_stats() => word(0x000302)




function yo_sa_ku_lives() => byte(0x002022)
function yosaku_score() => word(0x002000)

// Utility Functions

function minigame_has_ended() => (music_id() == VICTORY_JINGLE || music_id() == LOST_JINGLE || music_id() == DRAW_JINGLE)

// =========================================
//               Progression              
// =========================================

function achiev_beat_map(title, map, points, prog) {
    achievement(title, format("Win a match on {0} under any difficulty and turn amount settings.", map), points, type=prog,
                trigger =   (
                                current_stage() == stages[map] &&
                                player_stars() > cpu_stars() &&
                                game_state() == GAME_RESULT && prev(game_state()) != GAME_RESULT
                            ) 
                            ||
                            (
                                current_stage() == stages[map] &&
                                player_stars() == cpu_stars() &&
                                player_coins() > cpu_coins() &&
                                game_state() == GAME_RESULT && prev(game_state()) != GAME_RESULT
                            )
        )
}

achiev_beat_map("Ikari's Crash Site", "Battlefield", 10, "progression")
achiev_beat_map("N.E.S.T.S. Lab", "NEST", 10, "progression")
achiev_beat_map("NEO-GEO World", "Amusement Park", 10, "progression")
achiev_beat_map("Dinosaur Museum", "Museum", 10, "progression")
achiev_beat_map("Mountain Rushmore", "Garou Canyon", 10, "progression")
achiev_beat_map("Psycho Soldier Battlefield", "Athena World", 10, "win_condition")


// =========================================
//                 Minigames              
// =========================================

function achiev_beat_minigame(title, minigame_string, points) {
    achievement(title, format("Win a game of \"{0}\" on Normal difficulty or higher.", minigame_string), points,
                trigger =   __ornext(game_state() == user_minigames[minigame_string] || game_state() == board_minigames[minigame_string]) &&
                            options_difficulty() >= 0x01 &&
                            music_id() == VICTORY_JINGLE && prev(music_id()) != VICTORY_JINGLE
    )
}

achiev_beat_minigame("Playing Match", "PairPair Get", 3)
achiev_beat_minigame("Reflex Test", "Syncro-Fist", 3)
achiev_beat_minigame("Arm Wrestling", "It's Back", 3)
achiev_beat_minigame("Funny Card Game", "Bouzu Mekuri", 3)
achiev_beat_minigame("Pac-Man Clone", "Nikuman Road", 3)
achiev_beat_minigame("DDR Wannabe", "Let's Dance", 3)
achiev_beat_minigame("Rail Shooter Without the Rails", "Ikari Targets", 3)
achiev_beat_minigame("Sweet Escape", "Great Escape", 3)
achiev_beat_minigame("Fly Away", "Brian Flies!", 3)
achiev_beat_minigame("Harvest Season", "Sunset Carnival", 3)
achiev_beat_minigame("Trivia Test", "You Doubt!", 3)
achiev_beat_minigame("Who's That Pokémon?", "Shadow Play", 3)
achiev_beat_minigame("100 Meter Dash", "Fast Fighter", 3)
achiev_beat_minigame("In the Jungle, the Mighty Jungle...", "Top Presents", 3)
achiev_beat_minigame("Get Rich Quick Scheme", "Coin Jump", 3)
achiev_beat_minigame("I Declare a War With You!", "Tank?", 3)
achiev_beat_minigame("Blind Vision", "Dark Maze", 3)
achiev_beat_minigame("Running in the 90's", "Boom! Escape", 3)
achiev_beat_minigame("Timing is Key", "Daruma Otoshi", 3)
achiev_beat_minigame("I Don't Know, Is It?", "Is It 2000?", 4)
achiev_beat_minigame("Stop! Hammer Time!", "Move: 'None'", 4)
achiev_beat_minigame("Running in the 90's - Omega Edition", "Boom! Escape Omega", 3)


// =========================================
//                Unlockables              
// =========================================

function achiev_game_unlocks(title, ap_amount, ap_amount_text, unlockable, desc_end, points) {
    achievement(title, format("Acquire {0} AP and unlock {1} as a {2}.", ap_amount_text, unlockable, desc_end), points,
                trigger =   game_state() == GAME_RESULT &&
                            prev(stats_player_ap()) != 0 &&
                            stats_player_ap() >= ap_amount && prev(stats_player_ap()) < ap_amount
    )
}

achiev_game_unlocks("Cameo: Real Bout Fatal Fury 2", 50000, "50,000", "Alfred", "Striker", 5)
achiev_game_unlocks("Cameo: Metal Slug 2", 100000, "100,000", "Fio", "Striker", 10)
achiev_game_unlocks("Cameo: Buriki One", 200000, "200,000", "Gai", "Striker", 10)
achiev_game_unlocks("Cameo: KOF '99 Evolution", 400000, "400,000", "Syo", "Striker", 10)
achiev_game_unlocks("Cameo: Garou Densetsu", 150000, "150,000", "Garou Canyon", "playable map", 10)
achiev_game_unlocks("Cameo: Athena's Wonder Land", 600000, "600,000", "Athena World", "playable map", 25)


achievement("Cameo: Yosaku", "Collect 1,000,000 AP and unlock a remake of SNK's 1979 arcade game Yosaku.", 50,
            trigger =       game_state() == GAME_RESULT &&
                            prev(stats_player_ap()) != 0 &&
                            stats_player_ap() >= 1000000 && prev(stats_player_ap()) < 1000000
)

// =========================================
//             Misc & Challenges              
// =========================================

achievement("Chop Chop!", "Complete 5 levels in the Yosaku Minigame.", 5,
            trigger =       game_state() == user_minigames["Yosaku"] &&
                            yosaku_current_stage() == 0x05 && prev(yosaku_current_stage()) == 0x04
)

achievement("Change of Heart", "Have your Striker swap to the opposite alignment during a match.", 2,
            trigger =       game_state() == 0xff2d &&
                            player_striker_alignment() != prev(player_striker_alignment())
)

achievement("Fostering Good Actions", "Level up any Striker with a Good alignment to level 3.", 10,
            trigger =       game_state() == 0xff07 &&
                            any_of(range(0, 19, 2), offset => byte(0x027a + offset) == 0x02 && prev(byte(0x027a + offset)) == 0x01)
)

achievement("Scheming Some Sketchy Stuff", "Level up any Striker with an Evil alignment to level 3.", 10,
            trigger =       game_state() == 0xff07 &&
                            any_of(range(1, 19, 2), offset => byte(0x027a + offset) == 0x02 && prev(byte(0x027a + offset)) == 0x01)
)

achievement("Star Hoarder", "In a single visit to the Star Event, use 60 coins to buy a total of 3 stars.", 5,
            trigger =       measured(tally(3,
                                            game_state() == 0xff45 && 
                                            player_coins() != prev(player_coins())
                                        )
                                    ) &&
                            never(game_state() != 0xff45)
)


achievement("Board Game Aficionado", "Complete any board on Hard difficulty and with 99 total turns.", 25,
            trigger =       (   
                                options_difficulty() == 0x02 &&
                                game_total_turns() == 0x63 &&
                                player_stars() > cpu_stars() &&
                                game_state() == GAME_RESULT && prev(game_state()) != GAME_RESULT
                            ) 
                            ||
                            (
                                options_difficulty() == 0x02 &&
                                game_total_turns() == 0x63 &&
                                player_stars() == cpu_stars() &&
                                player_coins() > cpu_coins() &&
                                game_state() == GAME_RESULT && prev(game_state()) != GAME_RESULT
                            )
)

// =========================================
//               Leaderboards              
// =========================================

base_records_array_start = 0x024C

function leaderboard_score(minigame_string, minigame_offset) {
    leaderboard(format("{0} - Best Record", minigame_string), format("Best Record achieved for \"{0}\" under any settings. Score submits once you set a new record.", minigame_string),
                start =     __ornext(game_state() == user_minigames[minigame_string] || game_state() == board_minigames[minigame_string]) &&
                            word(base_records_array_start + (minigame_offset * 2)) != prev(word(base_records_array_start + (minigame_offset * 2))),
                cancel =    always_false(),
                submit =    always_true(),
                value =     word(base_records_array_start + (minigame_offset * 2)),
                format =    "VALUE", lower_is_better=false
    )    
}

leaderboard_score("PairPair Get", 0)
leaderboard_score("It's Back", 2)
leaderboard_score("Bouzu Mekuri", 3)
leaderboard_score("Nikuman Road", 4)
leaderboard_score("Let's Dance", 5)
leaderboard_score("Ikari Targets", 6)
leaderboard_score("Great Escape", 7)
leaderboard_score("Sunset Carnival", 9)
leaderboard_score("Shadow Play", 11)
leaderboard_score("Top Presents", 13)
leaderboard_score("Coin Jump", 14)
leaderboard_score("Tank?", 15)
leaderboard_score("Dark Maze", 16)
leaderboard_score("Daruma Otoshi", 18)
leaderboard_score("Is It 2000?", 19)
leaderboard_score("Move: 'None'", 20)


function leaderboard_time(minigame_string, minigame_offset) {
    leaderboard(format("{0} - Best Record", minigame_string), format("Best Record achieved for \"{0}\" under any settings. Time submits once you set a new record.", minigame_string),
                start =     __ornext(game_state() == user_minigames[minigame_string] || game_state() == board_minigames[minigame_string]) &&
                            word(base_records_array_start + (minigame_offset * 2)) != prev(word(base_records_array_start + (minigame_offset * 2))),
                cancel =    always_false(),
                submit =    always_true(),
                value =     byte(base_records_array_start + (minigame_offset * 2)) +
                            byte(base_records_array_start + (minigame_offset * 2) + 1) * 60,
                format =    "SECS", lower_is_better=true
    )    
}

leaderboard_time("Syncro-Fist", 1)
leaderboard_time("Fast Fighter", 12)
leaderboard_time("Boom! Escape", 17)
leaderboard_time("Boom! Escape Omega", 21)


leaderboard("Brian Flies! - Best Record", "Best Record achieved for \"Brian Flies!\" under any settings. Score submits once you set a new record.",
           start =  __ornext(game_state() == user_minigames["Brian Flies!"] || game_state() == board_minigames["Brian Flies!"]) &&
                    brian_flies_best_record() != prev(brian_flies_best_record()),
           cancel = always_false(),
           submit = always_true(),
           value =  brian_flies_best_record() * 100,
           format = "VALUE", lower_is_better=false)


leaderboard("Yosaku - Best Record", "Best Record achieved for \"Yosaku\" under any settings. Score submits once you set a new record.",
           start =  game_state() == user_minigames["Yosaku"] &&
                    yosaku_best_record() != prev(yosaku_best_record()),
           cancel = always_false(),
           submit = always_true(),
           value =  yosaku_score(),
           format = "VALUE", lower_is_better=false)