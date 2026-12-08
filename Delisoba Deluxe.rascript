// Delisoba Deluxe
// #ID = 32865

// System
function game_mode() => byte(0x1AB8F2)
function game_state() => word(0x1A594A)
function stage_progression() => word(0x1A594E)
function pause_flag() => byte(0x140BDD)
function gameplay_flag() => byte(0x1AB43C)
function serial_check() => dword(0x1AB370)

// Settings
function selected_map_preset() => byte(0x1AB32C)
function settings_max_speed() => byte(0x1A59BD)
function alternate_mode_flag() => bit2(0x1AB2F2)

// Stats
function coin_link_total_coins() => word(0x1ABA9E)
function coin_link_score() => word(0x1AA662)
function coin_link_combo() => word(0x1AA848)
function timer_minutes_and_seconds() => word(0x1A5952)
function timer_centiseconds() => byte(0x1AB228)
function bike_speed() => word(0x1AB366)
function stun_timer() => word(0x1AB3FA)

// Utility Functions

function default_settings() {
    return(
            alternate_mode_flag() == 0x00 &&
            selected_map_preset() == 0x00
    )
}

function run_start() {
    return(
            game_state() == 0x0000 && prev(game_state()) == 0x0001 
    )
}

function game_beaten() {
    return(
            game_state() == 0x0004 && prev(game_state()) == 0x0000
    )
}


// =========================================
//               Progression              
// =========================================

achievement("Nature Trail", "Complete the Shinshu section in TV Original Mode with default settings.", 1, type="progression",
            trigger =       default_settings() &&
                            game_mode() == 0x00 &&
                            gameplay_flag() == 0x01 &&
                            stage_progression() == 0x004d && prev(stage_progression()) < 0x004d
)

achievement("Tunnel Vision", "Complete the Kanetsu section in TV Original Mode with default settings.", 2, type="progression",
            trigger =       default_settings() &&
                            game_mode() == 0x00 &&
                            gameplay_flag() == 0x01 &&
                            stage_progression() == 0x009f && prev(stage_progression()) < 0x009f
)

achievement("All Roads Lead to Edo", "Complete the Tokyo section in TV Original Mode with default settings.", 3, type="win_condition",
            trigger =       default_settings() &&
                            game_mode() == 0x00 &&
                            gameplay_flag() == 0x01 &&
                            game_beaten()
)


// =========================================
//              Base Challenges              
// =========================================

achievement("Clean Soba Delivery", "Complete TV Original Mode without crashing with default settings.", 5,
            trigger =       default_settings() &&
                            game_mode() == 0x00 && 
                            gameplay_flag() == 0x01 &&
                            once(game_mode() == 0x00 && gameplay_flag() == 0x01 && run_start()) &&
                            trigger_when(game_beaten()) &&
                            never(stun_timer() < 0x1e) &&
                            never(gameplay_flag() == 0x00)
)

achievement("Initial D-livery", "Complete Time Attack Mode under 02:20 with default settings.", 10,
            trigger =       default_settings() &&
                            game_mode() == 0x02 && 
                            gameplay_flag() == 0x01 &&
                            once(game_mode() == 0x02 && gameplay_flag() == 0x01 && run_start()) &&
                            trigger_when(game_beaten()) &&
                            never(timer_minutes_and_seconds() >= 0x008c) &&
                            never(gameplay_flag() == 0x00)
)


achievement("Holy Shiitake!", "Achieve a combo of 100 coins during Coin Link Mode with default settings.", 5,
            trigger =       default_settings() &&
                            game_mode() == 0x03 && 
                            gameplay_flag() == 0x01 &&
                            once(game_mode() == 0x03 && gameplay_flag() == 0x01 && run_start()) &&
                            trigger_when(coin_link_combo() == 100 && prev(coin_link_combo()) < 100) &&
                            never(gameplay_flag() == 0x00)
)

achievement("Full Menu", "Collect 400 coins during Coin Link Mode with default settings.", 10,
            trigger =       default_settings() &&
                            game_mode() == 0x03 && 
                            gameplay_flag() == 0x01 &&
                            once(game_mode() == 0x03 && gameplay_flag() == 0x01 && run_start()) &&
                            trigger_when(coin_link_total_coins() == 400 && prev(coin_link_total_coins()) < 400) &&
                            never(gameplay_flag() == 0x00)
)

// =========================================
//           Alternate Challenges              
// =========================================

achievement("Not Taking Any Chances", "Complete TV Original Mode having your speed set to 59km/h and with no crashes.", 10,
            trigger =       selected_map_preset() == 0x00 &&
                            alternate_mode_flag() == 0x01 &&
                            settings_max_speed() == 59 &&
                            game_mode() == 0x00 &&
                            gameplay_flag() == 0x01 &&
                            once(game_mode() == 0x00 && gameplay_flag() == 0x01 && run_start()) &&
                            trigger_when(game_beaten()) &&
                            never(stun_timer() < 0x1e) &&
                            never(gameplay_flag() == 0x00)
)

achievement("Got No Time to Waste", "Complete TV Original Mode having your speed set to 255km/h and with no crashes.", 10,
            trigger =       selected_map_preset() == 0x00 &&
                            alternate_mode_flag() == 0x01 &&
                            settings_max_speed() == 255 &&
                            game_mode() == 0x00 &&
                            gameplay_flag() == 0x01 &&
                            once(game_mode() == 0x00 && gameplay_flag() == 0x01 && run_start()) &&
                            trigger_when(game_beaten()) &&
                            never(stun_timer() < 0x1e) &&
                            never(gameplay_flag() == 0x00)
)

// =========================================
//               Leaderboards              
// =========================================

leaderboard("Time Attack - Original Settings", "Fastest clear for Time Attack under default settings.",
           start =          default_settings() &&
                            game_mode() == 0x02 && 
                            gameplay_flag() == 0x01 && 
                            game_beaten(),
           cancel =         always_false(),
           submit =         always_true(),
           value =          (timer_minutes_and_seconds() * 60) + (60 - timer_centiseconds() * 2),
           format = "FRAMES", lower_is_better=true
)

leaderboard("Coin Link - Original Settings", "Most coins collected for Coin Link under default settings.",
           start =          default_settings() &&
                            game_mode() == 0x03 && 
                            gameplay_flag() == 0x01 && 
                            game_beaten(),
           cancel =         always_false(),
           submit =         always_true(),
           value =          coin_link_total_coins(),
           format = "VALUE", lower_is_better=false
)