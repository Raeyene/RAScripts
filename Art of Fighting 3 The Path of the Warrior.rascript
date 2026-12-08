// Art of Fighting 3: The Path of the Warrior
// #ID = 12664

// Config
function settings_language() => byte(0x004BDC)
function settings_rounds() => byte(0x004BEE)
function settings_match_timer() => byte(0x004BF0)
function settings_difficulty() => byte(0x004BFA)
function mvs_aes_flag() => byte(0x00FD83)

// Screen and Interface
function game_screen_ASCII() => dword(0x000218)
function wang_painting() => byte(0x000250)

// Game States
function game_state() => byte(0x004BCA)
function current_arcade_match() => byte(0x004BEA)
function ultimate_k_o_flag() => byte(0x004ED3)
function character_birthday_check() => byte(0x00E260)

// Timers
function game_timer_seconds() => byte(0x00DEC8)
function game_timer_miliseconds() => byte(0x00DEC9)
function game_timer_minutes() => byte(0x00DECB)
function game_match_timer() => byte(0x00DF0E)

// P1 Stats
function p1_active_state() => byte(0x00FDB7)
function p1_rounds_won() => byte(0x004BF3)
function p1_current_character() => byte(0x004C0C)


characters = {
    "Robert": 0x00,
    "Ryo": 0x01,
    "Karman": 0x02,
    "Kasumi": 0x03,
    "Rody": 0x04,
    "Lenny": 0x05,
    "Wang": 0x06,
    "Jin": 0x07,
    "Sinclair": 0x08,
    "Wyler": 0x09
}

function p1_character_struct() => word(0x004E2A)
function p1_moves() => word(word(0x004E2A) + 0x78)
function p1_health() => word(word(0x004E2A) + 0x68)

// P2 Stats
function p2_active_state() => byte(0x00FDB6)
function p2_rounds_won() => byte(0x004BF2)
function p2_current_character() => byte(0x004C0E)
function p2_character_struct() => byte(0x004E2E)
function p2_hitstun() => byte(word(0x004E2E) + 0x30)
function p2_recovery() => word(word(0x004E2E) + 0x64)
function p2_health() => word(word(0x004E2E) + 0x68)
function p2_energy() => word(word(0x004E2E) + 0x6a)


// =========================================
//            Utility Functions              
// =========================================

function default_settings() {
    return (
            (
                (mvs_aes_flag() == 0x00 && settings_difficulty() >= 0x02) || 
                (mvs_aes_flag() == 0x80 && settings_difficulty() >= 0x03)
            ) &&
            settings_match_timer() == 0x3c &&
            settings_rounds() == 0x03
    )
}

function run_start() => current_arcade_match() == 0x00 && game_state() == 0x03 && prev(game_state() != 0x03)

function game_beaten() => current_arcade_match() == 0x09 && prev(current_arcade_match() == 0x08)

function p1_has_won_round() => p1_rounds_won() > prev(p1_rounds_won())

function run_time() => game_timer_miliseconds() + (game_timer_seconds()*60) + (game_timer_minutes()*3600)


// =========================================
//              Win Conditions              
// =========================================

function achiev_beat_game_char(title, char, points) {
    achievement(title, format("Beat the game using {0} on default settings.", char), points, type="win_condition",
                trigger =   default_settings() && // Default settings
                            p1_active_state() >= 0x01 && // P1 is human
                            once(run_start()) && // Hitcount held for the achievement trigger at the start of the run
                            p1_current_character() == characters[char] && // Correct character for the run
                            never(p1_current_character() != characters[char]) && // Reset if selecting a different character
                            never(p2_active_state() == 0x01) && // Reset if P2 active
                            never(game_state() == 0x01 || game_state() == 0x09) && // Reset if Title Screen (MVS) or Main Menu (AES)
                            trigger_when(game_beaten()) // Won against last opponent
    )
}

achiev_beat_game_char("The Raging Tiger", "Robert", 10)
achiev_beat_game_char("The Invincible Dragon", "Ryo", 10)
achiev_beat_game_char("The Tenacious Wolf", "Rody", 10)
achiev_beat_game_char("The Rising Phoenix", "Kasumi", 10)
achiev_beat_game_char("The Masterful Tortoise", "Wang", 10)
achiev_beat_game_char("The Venomous Viper", "Lenny", 10)
achiev_beat_game_char("The Soaring Falcon", "Karman", 10)
achiev_beat_game_char("The Ferocious Leopard", "Jin", 10)
achiev_beat_game_char("The Crimson Lotus", "Sinclair", 10)
achiev_beat_game_char("The Immovable Colossus", "Wyler", 5)


// =========================================
//            Desperation Moves              
// =========================================

function achiev_hit_with_dm(title, char, move_id, points) {
    achievement(title, format("Hit your opponent with a Desperation Move as {0} during Arcade Mode.", char), points,
                trigger =   p1_active_state() >= 0x01 && // P1 is human
                            p2_active_state() == 0x00 && // P2 is CPU
                            p1_current_character() == characters[char] && // Correct character
                            p1_moves() == move_id && // DM being performed
                            (
                                p2_recovery() == 0x6c && prev(p2_recovery()) == 0x6d
                                ||                                                          // Opponent was hit
                                p2_recovery() == 0xffff && prev(p2_recovery()) != 0xffff                       
                            )
    )
}

achiev_hit_with_dm("Tiger's Ryuko Ranbu", "Robert", 0xa9, 4)
achiev_hit_with_dm("Dragon's Ryuko Ranbu", "Ryo", 0xa9, 4)
achiev_hit_with_dm("Hyper Tonfa", "Rody", 0xb0, 4)
achiev_hit_with_dm("Cho Kasane Ate", "Kasumi", 0xbf, 5)
achiev_hit_with_dm("Kyuukyo Ogi Randa Kun", "Wang", 0xc5, 4)
achiev_hit_with_dm("Flick Break", "Lenny", 0xc5, 4)
achiev_hit_with_dm("Aofoin'Nandaaforugente Byurufe", "Karman", 0xb0, 5)
achiev_hit_with_dm("Tohshin Shoh", "Jin", 0xad, 5)
achiev_hit_with_dm("Hyper Aura Slash", "Sinclair", 0xab, 5)


// =========================================
//              Miscellaneous              
// =========================================

achievement("The Kyokugenryu's Touch of Death", "As Ryo, execute a 100% combo from round start beginning with a down-forward A juggle.", 10,
            trigger =   p1_active_state() >= 0x01 &&
                        p2_active_state() == 0x00 &&
                        p1_current_character() == characters["Ryo"] &&
                        once((p1_moves() == 0x87 || p1_moves() == 0x27) && p2_health() >= 0x0e8f && p2_hitstun() == 0xff && prev(p2_hitstun()) != 0xff) &&
                        never(p2_hitstun() != 0xff) &&
                        trigger_when(p2_health() == 0x0000 && prev(p2_health()) != 0x0000)
)

achievement("Perfect K.O.", "Win a round against your opponent without taking damage.", 3,
            trigger =   p1_active_state() >= 0x01 &&
                        p2_active_state() == 0x00 &&
                        p1_health() == 0x1000 &&
                        p2_health() == 0x0000 &&
                        p1_rounds_won() > prev(p1_rounds_won())
)

achievement("Ultimate K.O.", "Win a match against your opponent by performing an Ultimate K.O.", 5,
            trigger =   p1_active_state() >= 0x01 &&
                        p2_active_state() == 0x00 &&
                        ultimate_k_o_flag() == 0x01 &&
                        p1_rounds_won() > prev(p1_rounds_won())
)

achievement("Time to Celebrate, Happy Birthday!", "Select a character during their birthday in order for them to receive a damage buff.", 0,
            trigger =   p1_active_state() >= 0x01 &&
                        character_birthday_check() == p1_current_character() &&
                        game_state() == 0x03 && prev(game_state()) != 0x03 
)

achievement("Atchoo!", "As Kasumi, make her sneeze after winning a round.", 2,
            trigger =   p1_active_state() >= 0x01 &&
                        p1_current_character() == characters["Kasumi"] &&
                        p1_moves() == 0xa4 &&
                        p2_hitstun() == 0xff &&
                        p1_rounds_won() > prev(p1_rounds_won())
)

achievement("*Insert Angry Words Here*", "As Kasumi, perform the entirety of her special taunt against Robert or Ryo during an Arcade Match.", 3,
            trigger =   p1_active_state() >= 0x01 &&
                        p2_active_state() == 0x00 &&
                        p1_current_character() == characters["Kasumi"] &&
                        repeated(154, p1_moves() == 0xa2) &&
                        never(p1_moves() != 0xa2)
)

achievement("The Grand Gallery", "In one session, see all of Wang's 7 different paintings during his ending. Memory Card usage to skip to last boss is allowed.", 10,
            trigger =   p1_active_state() >= 0x01 &&
                        unless(game_screen_ASCII() != 0x43545049) &&
                        measured(tally(7, 
                                        once(wang_painting() == 0x06 && prev(wang_painting()) != 0x06),
                                        once(wang_painting() == 0x09 && prev(wang_painting()) != 0x09),
                                        once(wang_painting() == 0x0c && prev(wang_painting()) != 0x0c),
                                        once(wang_painting() == 0x0f && prev(wang_painting()) != 0x0f),
                                        once(wang_painting() == 0x12 && prev(wang_painting()) != 0x12),
                                        once(wang_painting() == 0x15 && prev(wang_painting()) != 0x15),
                                        once(wang_painting() == 0x18 && prev(wang_painting()) != 0x18)
                                    )
                        )
)


// =========================================
//                Challenges              
// =========================================

achievement("Quick Ride Through Glasshill Valley", "Finish Arcade Mode in under 2 minutes and 30 seconds using any settings. Playing as Wyler is not allowed.", 25,
            trigger =   p1_active_state() >= 0x01 &&
                        p1_current_character() != characters["Wyler"] &&
                        once(run_start()) &&
                        run_time() <= 9000 &&
                        never(p2_active_state() == 0x01) &&
                        never(game_state() == 0x01 || game_state() == 0x09) &&
                        trigger_when(game_beaten())        
)

achievement("The Path of the Warrior", "Finish Arcade Mode on Level-8 with default settings. Birthday buff and playing as Wyler are not allowed.", 25,
            trigger =   settings_match_timer() == 0x3c &&
                        settings_rounds() == 0x03 &&
                        settings_difficulty() == 0x07 &&
                        p1_active_state() >= 0x01 &&
                        character_birthday_check() != p1_current_character() && 
                        p1_current_character() != characters["Wyler"] &&
                        once(run_start()) &&
                        never(p2_active_state() == 0x01) &&
                        never(game_state() == 0x01 || game_state() == 0x09) &&
                        trigger_when(game_beaten())        
)

achievement("AOF3 1CC", "Finish Arcade Mode without using a continue on default settings. Birthday buff and playing as Wyler are not allowed.", 50,
            trigger =   default_settings() &&
                        p1_active_state() >= 0x01 &&
                        character_birthday_check() != p1_current_character() && 
                        p1_current_character() != characters["Wyler"] &&
                        once(run_start()) &&
                        never(p2_active_state() == 0x01) &&
                        never(p1_active_state() == 0x02) &&
                        trigger_when(game_beaten())        
)


// =========================================
//               Leaderboards              
// =========================================

function leaderboard_char(char) {
    leaderboard(format("{0} - Time Attack (IGT)", char), format("Fastest clear time playing as {0} using any settings. Time submits once you defeat the last opponent", char),
                start = p1_current_character() == characters[char] && game_timer_minutes() != 0x63 && game_beaten(),
                cancel = always_false(),
                submit = always_true(),
                value = run_time(),
                format = "FRAMES", lower_is_better=true)
}

leaderboard_char("Robert")
leaderboard_char("Ryo")
leaderboard_char("Rody")
leaderboard_char("Kasumi")
leaderboard_char("Wang")
leaderboard_char("Lenny")
leaderboard_char("Karman")
leaderboard_char("Jin")
leaderboard_char("Sinclair")
leaderboard_char("Wyler")