// ~Homebrew~ Pointless Fighting
// #ID = 33907

// Player and CPU

function p1_health() => byte(0x000F8E)
function p1_moves() => byte(0x000F75)
function p1_rounds_won() => byte(0x00101A)
function p1_round_won_slow_mo_timer() => byte(0x000FC0)
function p1_current_controller_type() => byte(0x000F80)

function p1_controller_inputs() => byte(0x000F81)
function p1_controller_strong_punch() => bit4(0x000F81)
function p1_controller_weak_punch() => bit6(0x000F81)
function p1_controller_strong_kick() => bit5(0x000F81)
function p1_controller_weak_kick() => bit7(0x000F81)
    
function p1_current_character() => byte(0x000F8D)

characters = {
    "Ryu": 0x00,
    "Chun-Li": 0x01,
    "Dhalsim": 0x02, 
    "Guile": 0x03,
    "Honda": 0x04,
    "Cammy": 0x05
}

function p2_health() => byte(0x000FC8)
function p2_current_character() => byte(0x000FC7)
function p2_round_won_slow_mo_timer() => byte(0x000F86)
function p2_current_controller_type() => byte(0x000FBA)
function p2_controller_inputs() => byte(0x000FBB)
function p2_round_won() => byte(0x00101B)

// Match

function current_round() => byte(0x001016)
function game_stage_background() => byte(0x001022)
function continue_screen_flag() => byte(0x00101C)

// Character Beaten Flags

function character_beaten_ryu() => bit1(0x001023)
function character_beaten_chun_li() => bit1(0x001024)
function character_beaten_dhalsim() => bit1(0x001025)
function character_beaten_guile() => bit1(0x001026)
function character_beaten_honda() => bit1(0x001027)
function character_beaten_cammy() => bit1(0x001028)

// Options & Game States

function game_mode() => byte(0x00103E)
function character_select_flag() => byte(0x001029)
function demo_check() => byte(0x00103C)


function menu_navigation() => byte(0x00103D)
function options_psg_sound() => byte(0x00103A)
function options_p1_settings() => byte(0x00103F)
function options_p2_settings() => byte(0x001040)


// Utility Functions

function game_beaten() {
    return (
            character_beaten_ryu() + character_beaten_chun_li() + character_beaten_dhalsim() + character_beaten_guile() + character_beaten_honda() + character_beaten_cammy() == 0x06 &&
            prev(character_beaten_ryu() + character_beaten_chun_li() + character_beaten_dhalsim() + character_beaten_guile() + character_beaten_honda() + character_beaten_cammy()) == 0x05
    )
}

function run_start() => character_beaten_ryu() + character_beaten_chun_li() + character_beaten_dhalsim() + character_beaten_guile() + character_beaten_honda() + character_beaten_cammy() == 0x00

function p1_has_won_round() => p1_rounds_won() > prev(p1_rounds_won())

// =========================================
//               Progression              
// =========================================

achievement("Ryu", "Beat the game using only Ryu.", 3, type = "win_condition",
            trigger =   game_mode() == 0x01 && // Arcade Mode
                        once(run_start() && character_select_flag() == 0x00 && prev(character_select_flag()) == 0x01) && // Hitcount held for the achievement trigger at the start of a run
                        p1_current_character() == characters["Ryu"] && character_select_flag() == 0x00 && // Correct character for the run and not on the level select screen
                        never(demo_check() == 0x00) && // Reset if in-demo
                        never(p1_current_character() != characters["Ryu"] && p1_has_won_round()) && // QoL in case you pick a wrong character, so you don't lose your run (unless you actually play the wrong character)
                        trigger_when(game_beaten()) // Won against last opponent
)

achievement("Chun-Li", "Beat the game using only Chun-Li.", 3, type = "win_condition",
            trigger =   game_mode() == 0x01 &&
                        once(run_start() && character_select_flag() == 0x00 && prev(character_select_flag()) == 0x01) &&
                        p1_current_character() == characters["Chun-Li"] && character_select_flag() == 0x00 &&
                        never(demo_check() == 0x00) &&
                        never(p1_current_character() != characters["Chun-Li"] && p1_has_won_round()) &&
                        trigger_when(game_beaten())
)

achievement("Dhalsim", "Beat the game using only Dhalsim.", 3, type = "win_condition",
            trigger =   game_mode() == 0x01 &&
                        once(run_start() && character_select_flag() == 0x00 && prev(character_select_flag()) == 0x01) &&
                        p1_current_character() == characters["Dhalsim"] && character_select_flag() == 0x00 &&
                        never(demo_check() == 0x00) &&
                        never(p1_current_character() != characters["Dhalsim"] && p1_has_won_round()) &&
                        trigger_when(game_beaten())
)

achievement("Guile", "Beat the game using only Guile.", 3, type = "win_condition",
            trigger =   game_mode() == 0x01 &&
                        once(run_start() && character_select_flag() == 0x00 && prev(character_select_flag()) == 0x01) &&
                        p1_current_character() == characters["Guile"] && character_select_flag() == 0x00 &&
                        never(demo_check() == 0x00) &&
                        never(p1_current_character() != characters["Guile"] && p1_has_won_round()) &&
                        trigger_when(game_beaten())
)

achievement("Honda", "Beat the game using only Honda.", 3, type = "win_condition",
            trigger =   game_mode() == 0x01 &&
                        once(run_start() && character_select_flag() == 0x00 && prev(character_select_flag()) == 0x01) &&
                        p1_current_character() == characters["Honda"] && character_select_flag() == 0x00 &&
                        never(demo_check() == 0x00) &&
                        never(p1_current_character() != characters["Honda"] && p1_has_won_round()) &&
                        trigger_when(game_beaten())
)

achievement("Cammy", "Beat the game using only Cammy.", 3, type = "win_condition",
            trigger =   game_mode() == 0x01 &&
                        once(run_start() && character_select_flag() == 0x00 && prev(character_select_flag()) == 0x01) &&
                        p1_current_character() == characters["Cammy"] && character_select_flag() == 0x00 &&
                        never(demo_check() == 0x00) &&
                        never(p1_current_character() != characters["Cammy"] && p1_has_won_round()) &&
                        trigger_when(game_beaten())
)

// =========================================
//       Miscellaneous & Challenges              
// =========================================

achievement("Untouchable", "Win a round without taking damage.", 2,
            trigger =   game_mode() == 0x01 &&
                        p1_health() == 0xbc &&
                        never(demo_check() == 0x00) &&
                        p1_has_won_round()
)

achievement("Fist of the Rising Sun", "Win a round with a Shoryuken 5 times as Ryu.", 4,
            trigger =   game_mode() == 0x01 &&
                        measured(tally(5,
                                        p1_current_character() == characters["Ryu"] &&
                                        p1_moves() == 0x1a &&
                                        p1_round_won_slow_mo_timer() > 0x00 && prev(p1_round_won_slow_mo_timer()) == 0x00
                                        )
                                ) &&
                        never(demo_check() == 0x00)
)

achievement("Spin to Win", "Win a round with a Spinning Bird Kick 5 times as Chun-Li.", 4,
            trigger =   game_mode() == 0x01 &&
                        measured(tally(5,
                                        p1_current_character() == characters["Chun-Li"] &&
                                        p1_moves() == 0x1c &&
                                        p1_round_won_slow_mo_timer() > 0x00 && prev(p1_round_won_slow_mo_timer()) == 0x00
                                        )
                                ) &&
                        never(demo_check() == 0x00)
)

achievement("Namaste", "Win a round with a Yoga Flame 5 times as Dhalsim.", 4,
            trigger =   game_mode() == 0x01 &&
                        measured(tally(5,
                                        p1_current_character() == characters["Dhalsim"] &&
                                        p1_moves() == 0x1b &&
                                        p1_round_won_slow_mo_timer() > 0x00 && prev(p1_round_won_slow_mo_timer()) == 0x00
                                        )
                                ) &&
                        never(demo_check() == 0x00)
)

achievement("Snap Reflexes", "Win a round with a Flash Kick 5 times as Guile.", 4,
            trigger =   game_mode() == 0x01 &&
                        measured(tally(5,
                                        p1_current_character() == characters["Guile"] &&
                                        p1_moves() == 0x1a &&
                                        p1_round_won_slow_mo_timer() > 0x00 && prev(p1_round_won_slow_mo_timer()) == 0x00
                                        )
                                ) &&
                        never(demo_check() == 0x00)
)

achievement("Sumo Express", "Win a round with a Sumo Headbutt 5 times as Honda.", 4,
            trigger =   game_mode() == 0x01 &&
                        measured(tally(5,
                                        p1_current_character() == characters["Honda"] &&
                                        p1_moves() == 0x1b &&
                                        p1_round_won_slow_mo_timer() > 0x00 && prev(p1_round_won_slow_mo_timer()) == 0x00
                                        )
                                ) &&
                        never(demo_check() == 0x00)
)

achievement("Precision Strike", "Win a round with a Spiral Arrow 5 times as Cammy.", 4,
            trigger =   game_mode() == 0x01 &&
                        measured(tally(5,
                                        p1_current_character() == characters["Cammy"] &&
                                        p1_moves() == 0x19 &&
                                        p1_round_won_slow_mo_timer() > 0x00 && prev(p1_round_won_slow_mo_timer()) == 0x00
                                        )
                                ) &&
                        never(demo_check() == 0x00)
)

achievement("Hand to Hand", "Finish Arcade Mode only using punch attacks.", 3,
            trigger =   game_mode() == 0x01 &&
                        once(run_start() && character_select_flag() == 0x00 && prev(character_select_flag()) == 0x01) &&
                        never(__ornext(p1_controller_weak_kick() == 0x01 || p1_controller_strong_kick() == 0x01) && p1_moves() != prev(p1_moves())) &&
                        never(demo_check() == 0x00) &&
                        trigger_when(game_beaten())
)

achievement("Toe to Toe", "Finish Arcade Mode only using kick attacks.", 3,
            trigger =   game_mode() == 0x01 &&
                        once(run_start() && character_select_flag() == 0x00 && prev(character_select_flag()) == 0x01) &&
                        never(__ornext(p1_controller_weak_punch() == 0x01 || p1_controller_strong_punch() == 0x01) && p1_moves() != prev(p1_moves())) &&
                        never(demo_check() == 0x00) &&
                        trigger_when(game_beaten())
)

achievement("Not So Pointless After All", "Finish Arcade Mode without losing any rounds.", 5,
            trigger =   game_mode() == 0x01 &&
                        once(run_start() && character_select_flag() == 0x00 && prev(character_select_flag()) == 0x01) &&
                        never(p2_round_won() > prev(p2_round_won())) &&
                        never(demo_check() == 0x00) &&
                        trigger_when(game_beaten())
)