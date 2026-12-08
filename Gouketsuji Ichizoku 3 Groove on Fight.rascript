// Gouketsuji Ichizoku 3: Groove on Fight
// #ID = 4289

// Game Settings, States and Data
function game_serial() => dword(0x1CF024)
function game_state() => byte(0x1E2B5D)
function screen_ids() => word(0x1C91E6)
function pause_flag() => byte(0x1CCE67)
function ingame_demo_flag() => word(0x1C91F8)
function settings_time() => byte(0x1CF086)
function settings_difficulty() => byte(0x1CF087)
function settings_short_cut() => byte(0x1CF089)

function current_arcade_fight() => byte(0x1CCEB1)


// Player Data
function p1_active_flags() => byte(0x1E2B5F)
function p2_active_flags() => byte(0x1E2B5E)
function p1_char_1() => byte(0x1D7925)
characters = {
    "Larry": 0x00,
    "Chris": 0x01,
    "Popura": 0x02,
    "Remi": 0x03,
    "Solis": 0x04,
    "M.A.D": 0x05,
    "Tenjinbashi": 0x06,
    "Hizumi": 0x07,
    "Oume & Otane": 0x08,
    "Falco": 0x09,
    "Gartheimer": 0x0A,
    "Damian": 0x0B,
    "Bristol": 0x0C,
    "Bristol-D": 0x0D
}
function p1_char_2() => byte(0x1D7927)
function p2_char_1() => byte(0x1D7924)
function p2_char_2() => byte(0x1D7926)
function p1_char_1_health() => word(0x1C8F06)
function p1_char_1_max_health() => word(0x1C8F08)
function p1_char_1_moves() => word(0x1C8F28)
function p1_char_1_action_flags() => word(0x1C8EF4)
function p1_char_1_attack_properties() => word(0x1E3ADA)
function p1_char_2_health() => word(0x1C9006)
function p1_char_2_max_health() => word(0x1C9008)
function p1_char_2_moves() => word(0x1C9028)
function p1_char_2_action_flags() => word(0x1C8FF4)
function p1_char_2_attack_properties() => word(0x1E3C2A)
function p2_char_1_health() => word(0x1C8F86)
function p2_char_2_health() => word(0x1C9086)
function p1_hit_combo() => byte(0x1d7f99)
function p1_score_lower() => word(0x1D7F76)
function p1_score_upper() => word(0x1D7F74)
function p2_inputs() => dword(0x1D88B8)
function p2_char_1_animations() => byte(0x1C8FA8)
function p2_char_2_animations() => byte(0x1C90A8)
function p2_char_1_taking_damage() => byte(0x1C8FA9)
function p2_char_2_taking_damage() => byte(0x1C90A9)
function p1_combo_hit_timer_text() => word(0x1C9804)


// Misc
function text_properties_1() => byte(0x1C9867)
function text_properties_2() => byte(0x1C98E7)
function text_properties_3() => byte(0x1C9967)
function text_properties_4() => byte(0x1C99E7)


// Utility Functions
function default_settings() {
    return (
            settings_time() == 0x02 &&
            settings_difficulty() >= 0x03
    )
}

function run_start() {
    return (
            game_state() == 0x11 && prior(game_state()) == 0x05 &&
            current_arcade_fight() == 0x00 &&
            p1_active_flags() == 0x02 && prev(p1_active_flags()) == 0x01
    )
}

function game_beaten() {
    return (
            current_arcade_fight() == 0x09 && prev(current_arcade_fight()) == 0x08
    )
}

// =========================================
//               Progression              
// =========================================

function achiev_beat_game_char(title, char, points) {
    achievement(title, format("Beat the game using {0} as your leader with default settings.", char), points, type="win_condition",
                trigger =   default_settings() &&
                            p1_active_flags() == 0x02 &&
                            p1_char_1() == characters[char] &&
                            once(run_start() && p1_char_1() == characters[char]) &&
                            disable_when(repeated(7200,
                                                    p2_inputs() == prev(p2_inputs()) && game_state() == 0x07 && pause_flag() != 0xff
                                                 ),
                                        p2_inputs() != prev(p2_inputs())
                                        ) &&
                            trigger_when(game_beaten()) &&
                            never(p1_char_1() != characters[char] && current_arcade_fight() > prev(current_arcade_fight())) &&
                            never(p2_active_flags() == 0x02) &&
                            never(game_state() == 0x0b) &&
                            never(screen_ids() == 0x0900)
    )
}

achiev_beat_game_char("Adventuring Professor", "Larry", 10)
achiev_beat_game_char("Solitary Bad Boy", "Chris", 10)
achiev_beat_game_char("Master of the Lion Festival", "Tenjinbashi", 10)
achiev_beat_game_char("Ninja-Otaku", "Hizumi", 10)
achiev_beat_game_char("Mad Scientist", "M.A.D", 10)
achiev_beat_game_char("Robotic Law Enforcement", "Solis", 10)
achiev_beat_game_char("Mister Gambler", "Falco", 10)
achiev_beat_game_char("Evil Twin Duo", "Oume & Otane", 10)
achiev_beat_game_char("Big Goofball", "Gartheimer", 10)
achiev_beat_game_char("Magical Sound Shower", "Remi", 10)
achiev_beat_game_char("Super Little Magic Girl", "Popura", 10)
achiev_beat_game_char("Virtuous Pretty Boy", "Damian", 10)
achiev_beat_game_char("Face of Darkness", "Bristol", 10)
achiev_beat_game_char("Demon Summoner", "Bristol-D", 10)


// =========================================
//                 Combos              
// =========================================

achievement("Heat Streak", "Perform a 8-hit combo with Larry using a Double Spin Kick into Impact Connection.", 5,
            trigger =       (
                                game_state() == 0x07 &&
                                p1_char_1() == characters["Larry"] &&
                                p1_char_1_action_flags() != 0x00 &&
                                once(p1_char_1() == characters["Larry"] && p1_char_1_moves() == 0x0057 && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                once(p1_char_1() == characters["Larry"] && p1_char_1_moves() == 0x0098 && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                p1_hit_combo() >= 8 &&
                                never(p1_hit_combo() < prev(p1_hit_combo()))
                            )
                            ||
                            (
                                game_state() == 0x07 &&
                                p1_char_2() == characters["Larry"] &&
                                p1_char_2_action_flags() != 0x00 &&
                                once(p1_char_2() == characters["Larry"] && p1_char_2_moves() == 0x0057 && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                once(p1_char_2() == characters["Larry"] && p1_char_2_moves() == 0x0098 && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                p1_hit_combo() >= 8 &&
                                never(p1_hit_combo() < prev(p1_hit_combo()))
                            )
)

achievement("Flashy Footwork", "Perform a 10-hit combo with Chris using a Ground Rolling Cannon and Overdrive Break.", 5,
            trigger =       (
                                game_state() == 0x07 &&
                                p1_char_1() == characters["Chris"] &&
                                p1_char_1_action_flags() != 0x00 &&
                                once(p1_char_1() == characters["Chris"] && p1_char_1_moves() == 0x008b && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                once(p1_char_1() == characters["Chris"] && p1_char_1_moves() == 0x0098 && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                p1_hit_combo() >= 10 &&
                                never(p1_hit_combo() < prev(p1_hit_combo()))
                            )
                            ||
                            (
                                game_state() == 0x07 &&
                                p1_char_2() == characters["Chris"] &&
                                p1_char_2_action_flags() != 0x00 &&
                                once(p1_char_2() == characters["Chris"] && p1_char_2_moves() == 0x008b && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                once(p1_char_2() == characters["Chris"] && p1_char_2_moves() == 0x0098 && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                p1_hit_combo() >= 10 &&
                                never(p1_hit_combo() < prev(p1_hit_combo()))
                            )
)

achievement("Bombastic Fireworks", "Perform a 4-hit combo with Tenjinbashi using a Sannengoroshi explosion into Tsuuten Rokushakudama.", 5,
            trigger =       (
                                game_state() == 0x07 &&
                                p1_char_1() == characters["Tenjinbashi"] &&
                                p1_char_1_action_flags() != 0x00 &&
                                once(p1_char_1() == characters["Tenjinbashi"] && (
                                                                                 __ornext(p2_char_1_animations() == 0x6e || p2_char_2_animations() == 0x6e) && p1_hit_combo() > prev(p1_hit_combo())
                                                                                 ||
                                                                                 __ornext(p2_char_1_animations() == 0x3d || p2_char_2_animations() == 0x3d)
                                                                                 )
                                    ) &&
                                once(p1_char_1() == characters["Tenjinbashi"] && p1_char_1_moves() == 0x0093 && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                p1_hit_combo() >= 4 &&
                                never(p1_hit_combo() < prev(p1_hit_combo()))
                            )
                            ||
                            (
                                game_state() == 0x07 &&
                                p1_char_2() == characters["Tenjinbashi"] &&
                                p1_char_2_action_flags() != 0x00 &&
                                once(p1_char_2() == characters["Tenjinbashi"] && (
                                                                                 __ornext(p2_char_1_animations() == 0x6e || p2_char_2_animations() == 0x6e) && p1_hit_combo() > prev(p1_hit_combo())
                                                                                 ||
                                                                                 __ornext(p2_char_1_animations() == 0x3d || p2_char_2_animations() == 0x3d)
                                                                                 )
                                    ) &&
                                once(p1_char_2() == characters["Tenjinbashi"] && p1_char_2_moves() == 0x0093 && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                p1_hit_combo() >= 4 &&
                                never(p1_hit_combo() < prev(p1_hit_combo()))
                            )
)

achievement("Explosive Scrolls", "Perform a 9-hit combo with Hizumi using a Rengeki Tanjin no Jutsu.", 5,
            trigger =       (
                                game_state() == 0x07 &&
                                p1_char_1() == characters["Hizumi"] &&
                                p1_char_1_action_flags() != 0x00 &&
                                once(p1_char_1() == characters["Hizumi"] && p1_char_1_moves() == 0x0098 && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                p1_hit_combo() >= 9 &&
                                never(p1_hit_combo() < prev(p1_hit_combo()))
                            )
                            ||
                            (
                                game_state() == 0x07 &&
                                p1_char_2() == characters["Hizumi"] &&
                                p1_char_2_action_flags() != 0x00 &&
                                once(p1_char_2() == characters["Hizumi"] && p1_char_2_moves() == 0x0098 && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                p1_hit_combo() >= 9 &&
                                never(p1_hit_combo() < prev(p1_hit_combo()))
                            )
)

achievement("Crazy Gadgets", "Perform a 7-hit combo with M.A.D. using a Dash Punch and Max Combo Original.", 5,
            trigger =       (
                                game_state() == 0x07 &&
                                p1_char_1() == characters["M.A.D"] &&
                                p1_char_1_action_flags() != 0x00 &&
                                once(p1_char_1() == characters["M.A.D"] && p1_char_1_moves() == 0x0075 && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                once(p1_char_1() == characters["M.A.D"] && p1_char_1_moves() == 0x0098 && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                p1_hit_combo() >= 7 &&
                                never(p1_hit_combo() < prev(p1_hit_combo()))
                            )
                            ||
                            (
                                game_state() == 0x07 &&
                                p1_char_2() == characters["M.A.D"] &&
                                p1_char_2_action_flags() != 0x00 &&
                                once(p1_char_2() == characters["M.A.D"] && p1_char_2_moves() == 0x0075 && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                once(p1_char_2() == characters["M.A.D"] && p1_char_2_moves() == 0x0098 && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                p1_hit_combo() >= 7 &&
                                never(p1_hit_combo() < prev(p1_hit_combo()))
                            )
)

achievement("Ballistic Sweep", "Perform a 7-hit combo with Solis using Stun Bullet and Absolute Beat.", 5,
            trigger =       (
                                game_state() == 0x07 &&
                                p1_char_1() == characters["Solis"] &&
                                p1_char_1_action_flags() != 0x00 &&
                                once(p1_char_1() == characters["Solis"] && p1_char_1_moves() == 0x007b && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01 || p2_char_1_animations() == 0xd5 || p2_char_2_animations() == 0xd5) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                once(p1_char_1() == characters["Solis"] && p1_char_1_moves() == 0x0098 && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                p1_hit_combo() >= 7 &&
                                never(p1_hit_combo() < prev(p1_hit_combo()))
                            )
                            ||
                            (
                                game_state() == 0x07 &&
                                p1_char_2() == characters["Solis"] &&
                                p1_char_2_action_flags() != 0x00 &&
                                once(p1_char_2() == characters["Solis"] && p1_char_2_moves() == 0x007b && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01 || p2_char_1_animations() == 0xd5 || p2_char_2_animations() == 0xd5) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                once(p1_char_2() == characters["Solis"] && p1_char_2_moves() == 0x0098 && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                p1_hit_combo() >= 7 &&
                                never(p1_hit_combo() < prev(p1_hit_combo()))
                            )
)

achievement("Deadly Combination", "Perform a 7-hit combo with Falco using \"Three Characters\".", 5,
            trigger =       (
                                game_state() == 0x07 &&
                                p1_char_1() == characters["Falco"] &&
                                p1_char_1_action_flags() != 0x00 &&
                                once(p1_char_1() == characters["Falco"] && p1_char_1_moves() == 0x0098 && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                p1_hit_combo() >= 7 &&
                                never(p1_hit_combo() < prev(p1_hit_combo()))
                            )
                            ||
                            (
                                game_state() == 0x07 &&
                                p1_char_2() == characters["Falco"] &&
                                p1_char_2_action_flags() != 0x00 &&
                                once(p1_char_2() == characters["Falco"] && p1_char_2_moves() == 0x0098 && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                p1_hit_combo() >= 7 &&
                                never(p1_hit_combo() < prev(p1_hit_combo()))
                            )
)

achievement("Spin to Win", "Perform a 18-hit combo with Oume & Otane using Chibu Kyaku.", 5,
            trigger =       (
                                game_state() == 0x07 &&
                                p1_char_1() == characters["Oume & Otane"] &&
                                p1_char_1_action_flags() != 0x00 &&
                                once(p1_char_1() == characters["Oume & Otane"] && p1_char_1_moves() == 0x0098 && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                p1_hit_combo() >= 18 &&
                                never(p1_hit_combo() < prev(p1_hit_combo()))
                            )
                            ||
                            (
                                game_state() == 0x07 &&
                                p1_char_2() == characters["Oume & Otane"] &&
                                p1_char_2_action_flags() != 0x00 &&
                                once(p1_char_2() == characters["Oume & Otane"] && p1_char_2_moves() == 0x0098 && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                p1_hit_combo() >= 18 &&
                                never(p1_hit_combo() < prev(p1_hit_combo()))
                            )
)

achievement("Aim for the Stars", "Perform a 8-hit combo with Gartheimer using Gain Control.", 5,
            trigger =       (
                                game_state() == 0x07 &&
                                p1_char_1() == characters["Gartheimer"] &&
                                p1_char_1_action_flags() != 0x00 &&
                                once(p1_char_1() == characters["Gartheimer"] && p1_char_1_moves() == 0x0098 && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                p1_hit_combo() >= 8 &&
                                never(p1_hit_combo() < prev(p1_hit_combo()))
                            )
                            ||
                            (
                                game_state() == 0x07 &&
                                p1_char_2() == characters["Gartheimer"] &&
                                p1_char_2_action_flags() != 0x00 &&
                                once(p1_char_2() == characters["Gartheimer"] && p1_char_2_moves() == 0x0098 && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                p1_hit_combo() >= 8 &&
                                never(p1_hit_combo() < prev(p1_hit_combo()))
                            )
)

achievement("Pendulum Swings", "Perform a 9-hit combo with Remi using Triangle.", 5,
            trigger =       (
                                game_state() == 0x07 &&
                                p1_char_1() == characters["Remi"] &&
                                p1_char_1_action_flags() != 0x00 &&
                                once(p1_char_1() == characters["Remi"] && p1_char_1_moves() == 0x0098 && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                p1_hit_combo() >= 9 &&
                                never(p1_hit_combo() < prev(p1_hit_combo()))
                            )
                            ||
                            (
                                game_state() == 0x07 &&
                                p1_char_2() == characters["Remi"] &&
                                p1_char_2_action_flags() != 0x00 &&
                                once(p1_char_2() == characters["Remi"] && p1_char_2_moves() == 0x0098 && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                p1_hit_combo() >= 9 &&
                                never(p1_hit_combo() < prev(p1_hit_combo()))
                            )
)

achievement("Magic Tricks", "Perform a 7-hit combo with Popura using Popura Special.", 5,
            trigger =       (
                                game_state() == 0x07 &&
                                p1_char_1() == characters["Popura"] &&
                                p1_char_1_action_flags() != 0x00 &&
                                once(p1_char_1() == characters["Popura"] && p1_char_1_moves() == 0x0098 && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                p1_hit_combo() >= 7 &&
                                never(p1_hit_combo() < prev(p1_hit_combo()))
                            )
                            ||
                            (
                                game_state() == 0x07 &&
                                p1_char_2() == characters["Popura"] &&
                                p1_char_2_action_flags() != 0x00 &&
                                once(p1_char_2() == characters["Popura"] && p1_char_2_moves() == 0x0098 && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                p1_hit_combo() >= 7 &&
                                never(p1_hit_combo() < prev(p1_hit_combo()))
                            )
)

achievement("Flamboyant Steps", "Perform a 8-hit combo with Damian using Poison Zone.", 5,
            trigger =       (
                                game_state() == 0x07 &&
                                p1_char_1() == characters["Damian"] &&
                                p1_char_1_action_flags() != 0x00 &&
                                once(p1_char_1() == characters["Damian"] && p1_char_1_moves() == 0x0098 && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                p1_hit_combo() >= 8 &&
                                never(p1_hit_combo() < prev(p1_hit_combo()))
                            )
                            ||
                            (
                                game_state() == 0x07 &&
                                p1_char_2() == characters["Damian"] &&
                                p1_char_2_action_flags() != 0x00 &&
                                once(p1_char_2() == characters["Damian"] && p1_char_2_moves() == 0x0098 && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                p1_hit_combo() >= 8 &&
                                never(p1_hit_combo() < prev(p1_hit_combo()))
                            )
)

achievement("Target Practice", "Perform a 8-hit combo with Bristol using Winner's Strike.", 5,
            trigger =       (
                                game_state() == 0x07 &&
                                p1_char_1() == characters["Bristol"] &&
                                p1_char_1_action_flags() != 0x00 &&
                                once(p1_char_1() == characters["Bristol"] && p1_char_1_moves() == 0x0098 && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                p1_hit_combo() >= 8 &&
                                never(p1_hit_combo() < prev(p1_hit_combo()))
                            )
                            ||
                            (
                                game_state() == 0x07 &&
                                p1_char_2() == characters["Bristol"] &&
                                p1_char_2_action_flags() != 0x00 &&
                                once(p1_char_2() == characters["Bristol"] && p1_char_2_moves() == 0x0098 && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                p1_hit_combo() >= 8 &&
                                never(p1_hit_combo() < prev(p1_hit_combo()))
                            )
)

achievement("Demonic Summoning", "Perform a 16-hit combo with Bristol-D using Hell's Gate.", 4,
            trigger =       (
                                game_state() == 0x07 &&
                                p1_char_1() == characters["Bristol-D"] &&
                                p1_char_1_action_flags() != 0x00 &&
                                once(p1_char_1() == characters["Bristol-D"] && p1_char_1_moves() == 0x0098 && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                p1_hit_combo() >= 16 &&
                                never(p1_hit_combo() < prev(p1_hit_combo()))
                            )
                            ||
                            (
                                game_state() == 0x07 &&
                                p1_char_2() == characters["Bristol-D"] &&
                                p1_char_2_action_flags() != 0x00 &&
                                once(p1_char_2() == characters["Bristol-D"] && p1_char_2_moves() == 0x0098 && __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && p1_hit_combo() > prev(p1_hit_combo())) &&
                                p1_hit_combo() >= 16 &&
                                never(p1_hit_combo() < prev(p1_hit_combo()))
                            )
)

// =========================================
//               Miscellaneous              
// =========================================

achievement("Need a Hug?", "As Tenjinbashi, hit your opponent with the full sequence for the Tenchijin command grab.", 3,
            trigger =       (
                                game_state() == 0x07 &&
                                p1_active_flags() == 0x02 &&
                                p2_active_flags() == 0x00 &&
                                p1_char_1() == characters["Tenjinbashi"] &&
                                p1_char_1_action_flags() != 0x00 &&
                                p1_char_1_moves() == 0x0098 && 
                                __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && 
                                p2_char_1_health() < prev(p2_char_1_health())
                            )
                            ||
                            (
                                p1_active_flags() == 0x02 &&
                                p2_active_flags() == 0x00 &&
                                game_state() == 0x07 &&
                                p1_char_2() == characters["Tenjinbashi"] &&
                                p1_char_2_action_flags() != 0x00 &&
                                p1_char_2_moves() == 0x0098 && 
                                __ornext(p2_char_1_taking_damage() == 0x01 || p2_char_2_taking_damage() == 0x01) && 
                                p2_char_2_health() < prev(p2_char_2_health())
                            )
)

achievement("Lucky 7", "As Falco, hit a Jackpot against your opponent.", 2,
            trigger =       (
                                game_state() == 0x07 &&
                                p1_active_flags() == 0x02 &&
                                p2_active_flags() == 0x00 &&
                                p1_char_1() == characters["Falco"] &&
                                p1_char_1_action_flags() != 0x00 &&
                                p1_char_1_attack_properties() == 0x0030 && 
                                p1_char_1_attack_properties() != prev(p1_char_1_attack_properties())
                            )
                            ||
                            (
                                game_state() == 0x07 &&
                                p1_active_flags() == 0x02 &&
                                p2_active_flags() == 0x00 &&
                                p1_char_2() == characters["Falco"] &&
                                p1_char_2_action_flags() != 0x00 &&
                                p1_char_2_attack_properties() == 0x0030 && 
                                p1_char_2_attack_properties() != prev(p1_char_2_attack_properties())
                            )
)

achievement("Prepared for Every Occasion", "As Popura, change into every possible outfit for her win poses at least once in a single playthrough.", 5,
            trigger =       (
                                game_state() == 0x07 &&
                                unless(p1_char_1() != characters["Popura"]) &&
                                p1_char_1_action_flags() != 0x00 &&
                                measured(tally(6,
                                                once(p1_char_1_moves() == 0x00a3 && p1_char_1_moves() != prev(p1_char_1_moves())),
                                                once(p1_char_1_moves() == 0x00a4 && p1_char_1_moves() != prev(p1_char_1_moves())),
                                                once(p1_char_1_moves() == 0x00a5 && p1_char_1_moves() != prev(p1_char_1_moves())),
                                                once(p1_char_1_moves() == 0x00a6 && p1_char_1_moves() != prev(p1_char_1_moves())),
                                                once(p1_char_1_moves() == 0x00a7 && p1_char_1_moves() != prev(p1_char_1_moves())),
                                                once(p1_char_1_moves() == 0x00a9 && p1_char_1_moves() != prev(p1_char_1_moves()))
                                              )
                                        ) &&
                                never(p2_active_flags() == 0x02) &&
                                never(game_state() == 0x0b) &&
                                never(screen_ids() == 0x0900) 
                            )
                            ||
                            (
                                game_state() == 0x07 &&
                                unless(p1_char_2() != characters["Popura"]) &&
                                p1_char_2_action_flags() != 0x00 &&
                                measured(tally(6,
                                                once(p1_char_2_moves() == 0x00a3 && p1_char_2_moves() != prev(p1_char_2_moves())),
                                                once(p1_char_2_moves() == 0x00a4 && p1_char_2_moves() != prev(p1_char_2_moves())),
                                                once(p1_char_2_moves() == 0x00a5 && p1_char_2_moves() != prev(p1_char_2_moves())),
                                                once(p1_char_2_moves() == 0x00a6 && p1_char_2_moves() != prev(p1_char_2_moves())),
                                                once(p1_char_2_moves() == 0x00a7 && p1_char_2_moves() != prev(p1_char_2_moves())),
                                                once(p1_char_2_moves() == 0x00a9 && p1_char_2_moves() != prev(p1_char_2_moves()))
                                              )
                                        ) &&
                                never(p2_active_flags() == 0x02) &&
                                never(game_state() == 0x0b) &&
                                never(screen_ids() == 0x0900)
                            )
)

achievement("The Grind Never Stops", "During the credits sequence, hit the scrolling texts and make them either shake, break or fly away 50 times.", 3,
            trigger =       unless(game_state() != 0x0c) &&
                            p1_active_flags() == 0x02 &&
                            measured(tally(50,
                                            ((text_properties_1() == 0x02 || text_properties_1() == 0x03 || text_properties_1() == 0x04 || text_properties_1() == 0x05) && prev(text_properties_1()) == 0x01),
                                            ((text_properties_2() == 0x02 || text_properties_2() == 0x03 || text_properties_2() == 0x04 || text_properties_2() == 0x05) && prev(text_properties_2()) == 0x01),
                                            ((text_properties_3() == 0x02 || text_properties_3() == 0x03 || text_properties_3() == 0x04 || text_properties_3() == 0x05) && prev(text_properties_3()) == 0x01),
                                            ((text_properties_4() == 0x02 || text_properties_4() == 0x03 || text_properties_4() == 0x04 || text_properties_4() == 0x05) && prev(text_properties_4()) == 0x01)
                                          )
                                    ) &&
                            never(game_state() == 0x0b) &&
                            never(screen_ids() == 0x0900)
)


// =========================================
//                Challenges              
// =========================================

achievement("Groovy Fighter", "Finish Arcade Mode without using a continue on Normal Difficulty or higher with default settings.", 25,
            trigger =       default_settings() &&
                            p1_active_flags() == 0x02 &&
                            once(run_start()) &&
                            disable_when(repeated(7200,
                                                    p2_inputs() == prev(p2_inputs()) && game_state() == 0x07 && pause_flag() != 0xff
                                                 ),
                                        p2_inputs() != prev(p2_inputs())
                                        ) &&
                            trigger_when(game_beaten()) &&
                            never(p2_active_flags() == 0x02) &&
                            never(game_state() == 0x09) &&
                            never(game_state() == 0x0b) &&
                            never(screen_ids() == 0x0900)
)

achievement("Smooth Operator", "Finish Arcade Mode on Abnormal Difficulty with default settings.", 50,
            trigger =       default_settings() &&
                            settings_difficulty() == 0x07 &&
                            p1_active_flags() == 0x02 &&
                            once(run_start()) &&
                            disable_when(repeated(7200,
                                                    p2_inputs() == prev(p2_inputs()) && game_state() == 0x07 && pause_flag() != 0xff
                                                 ),
                                        p2_inputs() != prev(p2_inputs())
                                        ) &&
                            trigger_when(game_beaten()) &&
                            never(p2_active_flags() == 0x02) &&
                            never(game_state() == 0x0b) &&
                            never(screen_ids() == 0x0900)
)


// =========================================
//               Game Mechanics              
// =========================================

achievement("Thanks for the Opening", "Perform a perfect counter.", 2,
            trigger =      (
                                game_state() == 0x07 &&
                                p1_active_flags() == 0x02 &&
                                p2_active_flags() == 0x00 &&
                                p1_char_1_action_flags() != 0x00 &&
                                p1_char_1_moves() == 0x00ad && prev(p1_char_1_moves()) != 0x00ad
                            )
                            ||
                            (
                                game_state() == 0x07 &&
                                p1_active_flags() == 0x02 &&
                                p2_active_flags() == 0x00 &&
                                p1_char_2_action_flags() != 0x00 &&
                                p1_char_2_moves() == 0x00ad && prev(p1_char_2_moves()) != 0x00ad
                            )
)

achievement("Didn't Expect That One, Huh?", "Throw and hit the body of your opponent's partner against them.", 3,
            trigger =       game_state() == 0x07 &&
                            p1_active_flags() == 0x02 &&
                            p2_active_flags() == 0x00 &&
                            (
                                __ornext(p2_char_1_animations() == 0xe0 || p2_char_1_animations() == 0xe1 || p2_char_1_animations() == 0xe2 || p2_char_1_animations() == 0xe3 || p2_char_1_animations() == 0xe4) && p2_char_1_taking_damage() == 0x01 && p2_char_2_health() != prev(p2_char_2_health()) ||
                                __ornext(p2_char_2_animations() == 0xe0 || p2_char_2_animations() == 0xe1 || p2_char_2_animations() == 0xe2 || p2_char_2_animations() == 0xe3 || p2_char_2_animations() == 0xe4) && p2_char_2_taking_damage() == 0x01 && p2_char_1_health() != prev(p2_char_1_health())
                            )
)

achievement("Double Encore", "Finish an opponent with a Cooperative Super Move.", 3,
            trigger =       game_state() == 0x07 &&
                            p1_active_flags() == 0x02 &&
                            p2_active_flags() == 0x00 &&
                            (
                                p2_char_1_health() == 0x00 && p2_char_1_health() != prev(p2_char_1_health()) || 
                                p2_char_2_health() == 0x00 && p2_char_2_health() != prev(p2_char_2_health())
                            ) &&
                            (
                                (
                                    p1_char_1_action_flags() != 0x00 &&
                                    p1_char_1_moves() == 0x00d3
                                )
                                ||
                                (
                                    p1_char_2_action_flags() != 0x00 &&
                                    p1_char_2_moves() == 0x00d3
                                )
                            )
)

achievement("Show Me Your Moves", "Win a fight without taking damage.", 5,
            trigger =       game_state() == 0x07 &&
                            p1_active_flags() == 0x02 &&
                            p2_active_flags() == 0x00 &&
                            once(game_state() == 0x0f && prev(game_state()) != 0x0f) &&
                            p1_char_1_health() + p1_char_2_health() != 0x00 &&
                            p2_char_1_health() + p2_char_2_health() == 0x00 &&
                            __ornext(p2_char_1_health() != prev(p2_char_1_health()) || p2_char_2_health() != prev(p2_char_2_health())) &&
                            never(__ornext(p1_char_1_health() < prev(p1_char_1_health()) || p1_char_2_health() < prev(p1_char_2_health()))) &&
                            never(p2_active_flags() == 0x02) &&
                            never(screen_ids() == 0x0900)
)


// =========================================
//               Leaderboards              
// =========================================

leaderboard("High Score - Normal Difficulty (1CC)", "Highest score achieved while playing on Normal Difficulty, using default settings and not losing a single match.",
           start =  default_settings() &&
                    p1_active_flags() == 0x02 &&
                    once(run_start()) &&
                        disable_when(repeated(7200,
                                                p2_inputs() == prev(p2_inputs()) && game_state() == 0x07 && pause_flag() != 0xff
                                             ),
                                    p2_inputs() != prev(p2_inputs())
                                    ) &&
                    current_arcade_fight() == 0x09 &&
                    game_state() == 0x11 && prior(game_state()) == 0x08 &&
                    never(p2_active_flags() == 0x02) &&
                    never(game_state() == 0x09) &&
                    never(game_state() == 0x0b) &&
                    never(screen_ids() == 0x0900),
           cancel = always_false(),
           submit = always_true(),
           value = p1_score_lower() + (p1_score_upper() * 65536),
           format = "SCORE", lower_is_better=false)

leaderboard("High Score - Abnormal Difficulty (1CC)", "Highest score achieved while playing on Abnormal Difficulty, using default settings and not losing a single match.",
           start =  default_settings() &&
                    settings_difficulty() == 0x07 &&
                    p1_active_flags() == 0x02 &&
                    once(run_start()) &&
                        disable_when(repeated(7200,
                                                p2_inputs() == prev(p2_inputs()) && game_state() == 0x07 && pause_flag() != 0xff
                                             ),
                                    p2_inputs() != prev(p2_inputs())
                                    ) &&
                    current_arcade_fight() == 0x09 &&
                    game_state() == 0x11 && prior(game_state()) == 0x08 &&
                    never(p2_active_flags() == 0x02) &&
                    never(game_state() == 0x09) &&
                    never(game_state() == 0x0b) &&
                    never(screen_ids() == 0x0900),
           cancel = always_false(),
           submit = always_true(),
           value = p1_score_lower() + (p1_score_upper() * 65536),
           format = "SCORE", lower_is_better=false)