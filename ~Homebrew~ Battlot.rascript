// ~Homebrew~ Battlot
// #ID = 38259

// Memory Accessors

function in_game() => bit4(0xC166)
function player_lives() => byte(0xC162)
function player_base_hp() => byte(0xC150)
function enemy_base_hp() => byte(0xC153)
function current_stage() => byte(0xC163)
function score() => word(0xC160)
function time_remaining() => byte(0xC164)
function stun_timer() => byte(0xC170)

// Utility Functions

function run_start() {
    return (
            current_stage() == 0x00 &&
            player_lives() == 0x03 &&
            time_remaining() == 0x78 &&
            time_remaining() != prev(time_remaining())
    )
}

// =========================================
//               Achievements              
// =========================================

achievement("Zero Casualties", "Complete the first loop without ever getting hit", 5,
            trigger =   once(run_start()) &&
                        trigger_when(current_stage() == 0x07 && enemy_base_hp() == 0x00 && prev(enemy_base_hp()) > 0) &&
                        never(stun_timer() == 0xff) &&
                        never(player_lives() == 0x00)
)

achievement("Blaster Master", "Complete the first and second loop in a row without losing a life", 5,
            trigger =   once(run_start()) &&
                        trigger_when(current_stage() == 0x0f && enemy_base_hp() == 0x00 && prev(enemy_base_hp()) > 0) &&
                        never(player_lives() < prev(player_lives()))
)

achievement("Rolling Thunder", "Complete the first three loops in under four minutes", 10,
            trigger =   once(run_start()) &&
                        trigger_when(current_stage() == 0x17 && enemy_base_hp() == 0x00 && prev(enemy_base_hp()) > 0) &&
                        never(tally(241,
                                time_remaining() < prev(time_remaining()) && 
                                player_base_hp() != 0x00 &&
                                enemy_base_hp() != 0x00
                                )
                            ) &&
                        never(player_lives() == 0x00)
)

achievement("A Clanker a Day...", "Score 20000 points", 3,
            trigger =   score() >= 2000 && prev(score()) < 2000 &&
                        prev(score()) != 0
)

achievement("Destroy All Clankers!", "Score 40000 points", 5,
            trigger =   score() >= 4000 && prev(score()) < 4000 &&
                        prev(score()) != 0
)

// =========================================
//               Leaderboards              
// =========================================

leaderboard("High Score", "Earn as many points as possible",
           start = player_lives() == 0x00 && prev(player_lives()) == 0x01,
           cancel = always_false(),
           submit = always_true(),
           value = score() * 10,
           format = "VALUE", lower_is_better=false
)

leaderboard("3-Loop Speedrun", "Complete 3 loops as fast as possible",
           start = run_start(),
           cancel = player_lives() == 0x00,
           submit = current_stage() == 0x17 && enemy_base_hp() == 0x00 && prev(enemy_base_hp()) > 0,
           value = measured(tally(0, time_remaining() < prev(time_remaining()) && player_base_hp() != 0x00 && enemy_base_hp() != 0x00)),
           format = "SECS", lower_is_better=true
)
