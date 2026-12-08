// ~Hack~ Mortal Kombat II: Arcade Edition
// #ID = 22047

// General Game States

function game_current_arcade_fight() => byte(0x00AABE)
function game_state() => byte(0x00AB68)
function game_timer() => byte(0x00AB8F)
function game_round_result_status() => byte(0x00EDA6)
function match_round() => byte(0x00AB3C)

function match_finishing_move_type_1() => byte(0x00EDAA)
function match_finishing_move_type_2() => byte(0x00EDAC)

// Player Data

function p1_flawless_victory_counter() => byte(0x00AB7A)
function p1_health() => byte(0x00B99A)
function p1_rounds_won() => byte(0x00EC2E)
function p1_moves() => word(0x00B9C6)
function p1_action_type() => byte(0x00EC3A)
function p1_current_character() => word(0x00ED5C)

characters = {
    "Kung Lao": 0x01,
    "Liu Kang": 0x02,
    "Johnny Cage": 0x03,
    "Baraka": 0x04,
    "Kitana": 0x05,
    "Mileena": 0x06,
    "Shang Tsung": 0x07,
    "Raiden": 0x08,
    "Sub-Zero": 0x09,
    "Reptile": 0x0A,
    "Scorpion": 0x0B,
    "Jax": 0x0C,
    "Kintaro": 0x0D,
    "Shao Kahn": 0x0E,
    "Smoke": 0x0F,
    "Noob Saibot": 0x10,
    "CPU - Kung Lao": -0x01,
    "CPU - Liu Kang": -0x02,
    "CPU - Johnny Cage": -0x03,
    "CPU - Baraka": -0x04,
    "CPU - Kitana": -0x05,
    "CPU - Mileena": -0x06,
    "CPU - Shang Tsung": -0x07,
    "CPU - Raiden": -0x08,
    "CPU - Sub-Zero": -0x09,
    "CPU - Reptile": -0x0A,
    "CPU - Scorpion": -0x0B,
    "CPU - Jax": -0x0C,
    "CPU - Kintaro": -0x0D,
    "CPU - Shao Kahn": -0x0E,
    "CPU - Smoke": -0x0F,
    "CPU - Noob Saibot": -0x10
}

function p1_current_character_sprite() => byte(0x00BA22)
function p2_current_character_sprite() => byte(0x00BAE2)
function p1_hits_in_a_combo() => byte(0x00BA9C)
function p1_active_state() => bit0(0x00B9CA)
function p2_active_state() => bit0(0x00BA8A)
function p2_health() => byte(0x00BA5A)

// Settings

function training_mode_flag() => byte(0x00E540)
function dip_switches_1() => low4(0x00ED00)
function dip_switches_2() => byte(0x00ED01)
function dip_switch_background() => byte(0x00F72E)
function dip_switch_battleplan() => byte(0x00F730)
function settings_credits() => byte(0x00F68D)
function settings_timer() => byte(0x00F736)
function settings_ai_nerf() => byte(0x00F737)
function settings_difficulty() => byte(0x00F777)

// Utility Functions

function cheat_protection() {
    return (
            never(dip_switches_1() > 0x00) &&
            never(dip_switch_battleplan() > 0x00)
    )
}

function game_beaten() {
    return (
            game_current_arcade_fight() == 0x0e &&
            p1_rounds_won() == 0x02 && prev(p1_rounds_won() == 0x01)
    )
}

function p1_has_won_round() => p1_rounds_won() > prev(p1_rounds_won())

function sweep_spam_protection() => never(repeated(2, p1_moves() == 0x0106 && p1_moves() != prev(p1_moves())))


// =========================================
//              Win Condition              
// =========================================

achievement("The MK2 Champion", "Beat the Mortal Kombat Tournament using any settings.", 5, type = "win_condition",
            trigger =   cheat_protection() &&
                        p2_active_state() == 0x00 &&
                        game_beaten()
)

// =========================================
//            Character Endings              
// =========================================

achievement("Champion of Earthrealm", "Beat the game using only Liu Kang on Medium difficulty or higher.", 10,
            trigger =   cheat_protection() &&
                        p2_active_state() == 0x00 && // Player 2 is controlled by the CPU
                        settings_difficulty() >= 0x02 && // Normal difficulty or higher
                        training_mode_flag() == 0x00 && // Not in training mode
                        once(game_current_arcade_fight() == 0x00 && game_state() == 0x07 && prev(game_state() == 0x04)) && // Hitcount held for the achievement trigger
                        p1_current_character() == characters["Liu Kang"] && // Correct character for the run
                        never(p1_current_character() != characters["Liu Kang"] && p1_has_won_round()) && // QoL in case you pick a wrong character, so you don't lose your run (unless you actually play the wrong character)
                        trigger_when(game_beaten()) // Won against Shao Khan
)

achievement("White Lotus Monk", "Beat the game using only Kung Lao on Medium difficulty or higher.", 10,
            trigger =   cheat_protection() &&
                        p2_active_state() == 0x00 &&
                        settings_difficulty() >= 0x02 &&
                        training_mode_flag() == 0x00 && 
                        once(game_current_arcade_fight() == 0x00 && game_state() == 0x07 && prev(game_state() == 0x04)) &&
                        p1_current_character() == characters["Kung Lao"] &&
                        never(p1_current_character() != characters["Kung Lao"] && p1_has_won_round()) &&
                        trigger_when(game_beaten())
)

achievement("Martial Arts Superstar", "Beat the game using only Johnny Cage on Medium difficulty or higher.", 10,
            trigger =   cheat_protection() &&
                        p2_active_state() == 0x00 &&
                        settings_difficulty() >= 0x02 && // Normal difficulty or higher
                        training_mode_flag() == 0x00 && 
                        once(game_current_arcade_fight() == 0x00 && game_state() == 0x07 && prev(game_state() == 0x04)) &&
                        p1_current_character() == characters["Johnny Cage"] &&
                        never(p1_current_character() != characters["Johnny Cage"] && p1_has_won_round()) &&
                        trigger_when(game_beaten())
)

achievement("Predator in Human Skin", "Beat the game using only Reptile on Medium difficulty or higher.", 10,
            trigger =   cheat_protection() &&
                        p2_active_state() == 0x00 &&
                        settings_difficulty() >= 0x02 && // Normal difficulty or higher
                        training_mode_flag() == 0x00 && 
                        once(game_current_arcade_fight() == 0x00 && game_state() == 0x07 && prev(game_state() == 0x04)) &&
                        p1_current_character() == characters["Reptile"] &&
                        never(p1_current_character() != characters["Reptile"] && p1_has_won_round()) &&
                        trigger_when(game_beaten())
)

achievement("Cold-Blooded Ninja", "Beat the game using only Sub-Zero on Medium difficulty or higher.", 10,
            trigger =   cheat_protection() &&
                        p2_active_state() == 0x00 &&
                        settings_difficulty() >= 0x02 && // Normal difficulty or higher
                        training_mode_flag() == 0x00 && 
                        once(game_current_arcade_fight() == 0x00 && game_state() == 0x07 && prev(game_state() == 0x04)) &&
                        p1_current_character() == characters["Sub-Zero"] &&
                        never(p1_current_character() != characters["Sub-Zero"] && p1_has_won_round()) &&
                        trigger_when(game_beaten())
)

achievement("Kahn's Chosen Sorcerer", "Beat the game using only Shang Tsung on Medium difficulty or higher.", 10,
            trigger =   cheat_protection() &&
                        p2_active_state() == 0x00 &&
                        settings_difficulty() >= 0x02 && // Normal difficulty or higher
                        training_mode_flag() == 0x00 && 
                        once(game_current_arcade_fight() == 0x00 && game_state() == 0x07 && prev(game_state() == 0x04)) &&
                        p1_current_character() == characters["Shang Tsung"] &&
                        never(p1_current_character() != characters["Shang Tsung"] && p1_has_won_round()) &&
                        trigger_when(game_beaten())
)

achievement("Veiled Intentioned Princess", "Beat the game using only Kitana on Medium difficulty or higher.", 10,
            trigger =   cheat_protection() &&
                        p2_active_state() == 0x00 &&
                        settings_difficulty() >= 0x02 && // Normal difficulty or higher
                        training_mode_flag() == 0x00 && 
                        once(game_current_arcade_fight() == 0x00 && game_state() == 0x07 && prev(game_state() == 0x04)) &&
                        p1_current_character() == characters["Kitana"] &&
                        never(p1_current_character() != characters["Kitana"] && p1_has_won_round()) &&
                        trigger_when(game_beaten())
)

achievement("The Unyielding Major", "Beat the game using only Jax on Medium difficulty or higher.", 10,
            trigger =   cheat_protection() &&
                        p2_active_state() == 0x00 &&
                        settings_difficulty() >= 0x02 && // Normal difficulty or higher
                        training_mode_flag() == 0x00 && 
                        once(game_current_arcade_fight() == 0x00 && game_state() == 0x07 && prev(game_state() == 0x04)) &&
                        p1_current_character() == characters["Jax"] &&
                        never(p1_current_character() != characters["Jax"] && p1_has_won_round()) &&
                        trigger_when(game_beaten())
)

achievement("Masked Menace", "Beat the game using only Mileena on Medium difficulty or higher.", 10,
            trigger =   cheat_protection() &&
                        p2_active_state() == 0x00 &&
                        settings_difficulty() >= 0x02 && // Normal difficulty or higher
                        training_mode_flag() == 0x00 && 
                        once(game_current_arcade_fight() == 0x00 && game_state() == 0x07 && prev(game_state() == 0x04)) &&
                        p1_current_character() == characters["Mileena"] &&
                        never(p1_current_character() != characters["Mileena"] && p1_has_won_round()) &&
                        trigger_when(game_beaten())
)

achievement("Yo Mamma", "Beat the game using only Baraka on Medium difficulty or higher.", 10,
            trigger =   cheat_protection() &&
                        p2_active_state() == 0x00 &&
                        settings_difficulty() >= 0x02 && // Normal difficulty or higher
                        training_mode_flag() == 0x00 && 
                        once(game_current_arcade_fight() == 0x00 && game_state() == 0x07 && prev(game_state() == 0x04)) &&
                        p1_current_character() == characters["Baraka"] &&
                        never(p1_current_character() != characters["Baraka"] && p1_has_won_round()) &&
                        trigger_when(game_beaten())
)

achievement("Hunter of the Lin Kuei", "Beat the game using only Scorpion on Medium difficulty or higher.", 10,
            trigger =   cheat_protection() &&
                        p2_active_state() == 0x00 &&
                        settings_difficulty() >= 0x02 && // Normal difficulty or higher
                        training_mode_flag() == 0x00 && 
                        once(game_current_arcade_fight() == 0x00 && game_state() == 0x07 && prev(game_state() == 0x04)) &&
                        p1_current_character() == characters["Scorpion"] &&
                        never(p1_current_character() != characters["Scorpion"] && p1_has_won_round()) &&
                        trigger_when(game_beaten())
)

achievement("Stormbearer of the Realms", "Beat the game using only Raiden on Medium difficulty or higher.", 10,
            trigger =   cheat_protection() &&
                        p2_active_state() == 0x00 &&
                        settings_difficulty() >= 0x02 && // Normal difficulty or higher
                        training_mode_flag() == 0x00 && 
                        once(game_current_arcade_fight() == 0x00 && game_state() == 0x07 && prev(game_state() == 0x04)) &&
                        p1_current_character() == characters["Raiden"] &&
                        never(p1_current_character() != characters["Raiden"] && p1_has_won_round()) &&
                        trigger_when(game_beaten())
)

// =========================================
//                Fatalities              
// =========================================

achievement("Going for a Bath", "Perform the Dead Pool Stage Fatality.", 4,
            trigger =   cheat_protection() &&
                        p2_active_state() == 0x00 &&
                        p1_health() > 0x00 &&
                        match_finishing_move_type_1() == 0xff && prev(match_finishing_move_type_1() == 0x00)
)

achievement("Acupuncture Therapy", "Perform the Kombat Tomb Stage Fatality.", 4,
            trigger =   cheat_protection() &&
                        p2_active_state() == 0x00 &&
                        p1_health() > 0x00 &&
                        match_finishing_move_type_1() == 0xff && prev(match_finishing_move_type_1() == 0x08)
)

achievement("Free Fallin'", "Perform the Pit II Stage Fatality.", 4,
            trigger =   cheat_protection() &&
                        p2_active_state() == 0x00 &&
                        p1_health() > 0x00 &&
                        match_finishing_move_type_1() == 0xff && prev(match_finishing_move_type_1() == 0x06)
)

achievement("That's One Way to Say Goodbye", "Perform a Fatality as any character.", 3,
            trigger =   cheat_protection() &&
                        p2_active_state() == 0x00 &&
                        p1_health() > 0x00 &&
                        match_finishing_move_type_1() == 0xff && __ornext(prev(match_finishing_move_type_1() == 0x01) || prev(match_finishing_move_type_1() == 0x02) || prev(match_finishing_move_type_1() == 0x03))
)

achievement("Wanna Be Friends?", "Perform a Friendship as any character.", 3,
            trigger =   cheat_protection() &&
                        p2_active_state() == 0x00 &&
                        p1_health() > 0x00 &&
                        match_finishing_move_type_1() == 0xff && prev(match_finishing_move_type_1() == 0x07)
)

achievement("Awww, What a Cutie", "Perform a Babality as any character.", 3,
            trigger =   cheat_protection() &&
                        p2_active_state() == 0x00 &&
                        p1_health() > 0x00 &&
                        match_finishing_move_type_1() == 0xff && prev(match_finishing_move_type_1() == 0x05)
)

achievement("I'm the Better You", "As Shang Tsung, morph into your opponent and perform a fatality against them.", 4,
            trigger =   cheat_protection() &&
                        p2_active_state() == 0x00 &&
                        p1_health() > 0x00 &&
                        p1_current_character() == characters["Shang Tsung"] &&
                        p1_current_character_sprite() == p2_current_character_sprite() &&
                        p2_current_character_sprite() != 0x06 &&    // Exception for Shang Tsung himself (for obvious reasons lmao)
                        match_finishing_move_type_1() == 0xff && __ornext(prev(match_finishing_move_type_1() == 0x01) || prev(match_finishing_move_type_1() == 0x02) || prev(match_finishing_move_type_1() == 0x03))
)

// =========================================
//                Challenges              
// =========================================

achievement("Kitana's BFF", "Find and defeat Jade.", 10,
            trigger =   cheat_protection() &&
                        p2_active_state() == 0x00 &&
                        p2_current_character_sprite() == 0x10 &&
                        p1_rounds_won() == 0x02 && prev(p1_rounds_won() == 0x01)
)

achievement("Smoke and Mirrors", "Find and defeat Smoke.", 10,
            trigger =   cheat_protection() &&
                        p2_active_state() == 0x00 &&
                        p2_current_character_sprite() == 0x0e &&
                        p1_rounds_won() == 0x02 && prev(p1_rounds_won() == 0x01)
)

achievement("Tobias Boon", "Find and defeat Noob Saibot.", 25,
            trigger =   cheat_protection() &&
                        p2_active_state() == 0x00 &&
                        p2_current_character_sprite() == 0x0f &&
                        p1_rounds_won() == 0x02 && prev(p1_rounds_won() == 0x01)
)

achievement("Flawless Kitty", "Achieve a Flawless Victory against Kintaro on Medium difficulty or higher.", 10,
            trigger =   cheat_protection() &&
                        p2_active_state() == 0x00 &&
                        settings_difficulty() >= 0x02 &&
                        p2_current_character_sprite() == 0x0c &&
                        p1_flawless_victory_counter() == 0x01 && prev(p1_flawless_victory_counter() == 0x00)
)

achievement("Flawless Emperor", "Achieve a Flawless Victory against Shao Kahn on Medium difficulty or higher.", 10,
            trigger =   cheat_protection() &&
                        p2_active_state() == 0x00 &&
                        settings_difficulty() >= 0x02 &&
                        p2_current_character_sprite() == 0x0d &&
                        p1_flawless_victory_counter() == 0x01 && prev(p1_flawless_victory_counter() == 0x00)
)

achievement("Double Flawless", "Achieve a Double Flawless Victory on Medium difficulty or higher.", 10,
            trigger =   cheat_protection() &&
                        p2_active_state() == 0x00 &&
                        settings_difficulty() >= 0x02 &&
                        p1_flawless_victory_counter() == 0x02 && prev(p1_flawless_victory_counter() == 0x01)
)

// =========================================
//                 Combos              
// =========================================

achievement("Practice Makes Perfect", "Access the training mode by pressing \"→ + START\" at the main menu screen. All combo achievements listed below allow the use of P2 in training mode.", 1,
            trigger =   p2_active_state() == 0x00 &&
                        training_mode_flag() == 0x01 && prev(training_mode_flag() == 0x00)
)

achievement("Fancy Schmoves", "Perform a 4-hit combo as Liu Kang using the Air Fireball.", 5,
            trigger =   sweep_spam_protection() &&
                        never(p1_current_character() != characters["Liu Kang"]) &&
                        never(p1_hits_in_a_combo() == 0x00) &&
                        never(match_round() > prev(match_round())) &&
                        once(p1_moves() == 0x0004 && p1_moves() != prev(p1_moves())) &&
                        repeated(4, p1_hits_in_a_combo() > prev(p1_hits_in_a_combo()))
)

achievement("Gotta Put Them Legs to Work", "Perform a 5-hit combo as Kung Lao using the Diving Kick.", 5,
            trigger =   sweep_spam_protection() &&
                        never(p1_current_character() != characters["Kung Lao"]) &&
                        never(p1_hits_in_a_combo() == 0x00 && p1_moves() != 0x020d) &&
                        never(match_round() > prev(match_round())) &&
                        once(p1_moves() == 0x020d && p1_moves() != prev(p1_moves())) &&
                        repeated(5, p1_hits_in_a_combo() > prev(p1_hits_in_a_combo()))
)

achievement("Nutcracker", "Perform a 6-hit combo as Johnny Cage using no more than 2 Split Punches and 1 Drop-Kick.", 5,
            trigger =   sweep_spam_protection() &&
                        never(p1_current_character() != characters["Johnny Cage"]) &&
                        never(p1_hits_in_a_combo() == 0x00) &&
                        never(match_round() > prev(match_round())) &&
                        never(repeated(3, p1_moves() == 0x010a && p1_moves() != prev(p1_moves()))) &&
                        never(repeated(2, p1_moves() == 0x010f && p1_moves() != prev(p1_moves()))) &&
                        repeated(2, p1_moves() == 0x010a && p1_moves() != prev(p1_moves())) &&
                        once(p1_moves() == 0x010f && p1_moves() != prev(p1_moves())) &&
                        repeated(6, p1_hits_in_a_combo() > prev(p1_hits_in_a_combo()))
)

achievement("Ewww, That's Yucky", "Perform a 4-hit combo as Reptile using Forceball, Acid Spit and Slide.", 5,
            trigger =   sweep_spam_protection() &&
                        never(p1_current_character() != characters["Reptile"]) &&
                        never(p1_hits_in_a_combo() == 0x00 && p1_moves() != 0x061b) &&
                        never(match_round() > prev(match_round())) &&
                        once(p1_moves() == 0x0012 && p1_moves() != prev(p1_moves())) &&
                        once(p1_moves() == 0x061b && p1_moves() != prev(p1_moves())) &&
                        once(p1_moves() == 0x020c && p1_moves() != prev(p1_moves())) &&
                        repeated(4, p1_hits_in_a_combo() > prev(p1_hits_in_a_combo()))
)

achievement("Cha-Cha Slide", "Perform a 4-hit combo as Sub-Zero using Ground Freeze, Slide and an Uppercut.", 5,
            trigger =   sweep_spam_protection() &&
                        never(p1_current_character() != characters["Sub-Zero"]) &&
                        never(p1_hits_in_a_combo() == 0x00) &&
                        never(match_round() > prev(match_round())) &&
                        once(p1_moves() == 0x0604 && p1_moves() != prev(p1_moves())) &&
                        once(p1_moves() == 0x020c && p1_moves() != prev(p1_moves())) &&
                        once(p1_moves() == 0x0107 && p1_moves() != prev(p1_moves())) &&
                        repeated(4, p1_hits_in_a_combo() > prev(p1_hits_in_a_combo()))
)

achievement("Shang Fun", "Perform a 4-hit combo as Shang Tsung using Three Flaming Skulls.", 4,
            trigger =   sweep_spam_protection() &&
                        never(p1_current_character() != characters["Shang Tsung"]) &&
                        never(p1_hits_in_a_combo() == 0x00) &&
                        never(match_round() > prev(match_round())) &&
                        once(p1_moves() == 0x000e && p1_moves() != prev(p1_moves())) &&
                        repeated(4, p1_hits_in_a_combo() > prev(p1_hits_in_a_combo()))
)

achievement("Telekinetic Powers, Woah!", "Perform a 5-hit combo as Kitana starting with a Fan Lift and using a Fan Throw.", 5,
            trigger =   sweep_spam_protection() &&
                        never(p1_current_character() != characters["Kitana"]) &&
                        never(p1_hits_in_a_combo() == 0x00 && p1_moves() != 0x012c) &&
                        never(match_round() > prev(match_round())) &&
                        once(p1_moves() == 0x012c && p1_hits_in_a_combo() == 0x00) &&
                        once(p1_moves() == 0x0009 && p1_moves() != prev(p1_moves())) &&
                        repeated(5, p1_hits_in_a_combo() > prev(p1_hits_in_a_combo()))
)

achievement("Gotcha!", "Perform a 3-hit combo as Jax using the Back Breaker.", 5,
            trigger =   sweep_spam_protection() &&
                        never(p1_current_character() != characters["Jax"]) &&
                        never(p1_hits_in_a_combo() == 0x00) &&
                        never(match_round() > prev(match_round())) &&
                        repeated(2, p1_hits_in_a_combo() > prev(p1_hits_in_a_combo())) && 
                        p1_moves() == 0x0109 && p1_moves() != prev(p1_moves())
)

achievement("Keep Rollin', Rollin', Rollin'", "Perform a 6-hit combo as Mileena using Two Sai Throws and a Ground Roll.", 10,
            trigger =   sweep_spam_protection() &&
                        never(p1_current_character() != characters["Mileena"]) &&
                        never(p1_hits_in_a_combo() == 0x00) &&
                        never(match_round() > prev(match_round())) &&
                        once(p1_moves() == 0x020e && p1_moves() != prev(p1_moves())) &&
                        repeated(2, p1_moves() == 0x000b && p1_moves() != prev(p1_moves())) &&
                        repeated(6, p1_hits_in_a_combo() > prev(p1_hits_in_a_combo()))
)

achievement("Slice and Dice", "Perform a 4-hit combo as Baraka using Two Blade Swipes and Blade Fury.", 5,
            trigger =   sweep_spam_protection() &&
                        never(p1_current_character() != characters["Baraka"]) &&
                        never(p1_hits_in_a_combo() == 0x00) &&
                        never(match_round() > prev(match_round())) &&
                        once(p1_moves() == 0x011d && p1_moves() != prev(p1_moves())) &&
                        repeated(2, p1_moves() == 0x011e && p1_moves() != prev(p1_moves())) &&
                        repeated(4, p1_hits_in_a_combo() > prev(p1_hits_in_a_combo()))
)

achievement("GET OVER HERE!", "Perform a 4-hit combo as Scorpion using Teleport and Spear.", 5,
            trigger =   sweep_spam_protection() &&
                        never(p1_current_character() != characters["Scorpion"]) &&
                        never(p1_hits_in_a_combo() == 0x00) &&
                        never(match_round() > prev(match_round())) &&
                        once(p1_moves() == 0x0011 && p1_moves() != prev(p1_moves())) &&
                        once(p1_moves() == 0x020a && p1_moves() != prev(p1_moves())) &&
                        repeated(11, p1_hits_in_a_combo() > prev(p1_hits_in_a_combo())) // Added +8 to the hits_in_a_combo value because the Spear counts 8 extra hits for some reason (lol)
)

achievement("LADY MARMALADE!", "Perform a 4-hit combo as Raiden using Electric Grab and Torpedo.", 5,
            trigger =   sweep_spam_protection() &&
                        never(p1_current_character() != characters["Raiden"]) &&
                        never(p1_hits_in_a_combo() == 0x00 && p1_moves() != 0x0403 && prev(p1_hits_in_a_combo() > 0x00)) &&
                        never(match_round() > prev(match_round())) &&
                        once(p1_moves() == 0x0209 && p1_moves() != prev(p1_moves())) &&
                        once(p1_moves() == 0x0403 && p1_moves() != prev(p1_moves())) &&
                        repeated(2, p1_hits_in_a_combo() > prev(p1_hits_in_a_combo())) && // Only looking for 2 hits_in_a_combo value because the Electric Grab and Torpedo don't count hits (seriously wtf is up with this game)
                        p1_moves() == 0x0602 && prev(p1_moves() == 0x0209) 
)

achievement("The Final Challenge", "Perform a 6-hit combo as Shang Tsung morphing into Scorpion and Kitana, utilizing Spear, Fan Lift and Fan Throw.", 10,
            trigger =   sweep_spam_protection() &&
                        never(p1_current_character() != characters["Shang Tsung"]) &&
                        never(p1_hits_in_a_combo() == 0x00 && (prev(p1_hits_in_a_combo() > 0x00) || p1_current_character_sprite() == 0x06)) &&
                        training_mode_flag() == 0x01 &&
                        once(p1_current_character_sprite() == 0x0a && prev(p1_current_character_sprite() == 0x06)) &&
                        trigger_when(
                                    once(p1_current_character_sprite() == 0x0a && p1_moves() == 0x0011 && p1_moves() != prev(p1_moves())) &&
                                    once(p1_current_character_sprite() == 0x04 && p1_moves() == 0x0009 && p1_moves() != prev(p1_moves())) &&
                                    once(p1_current_character_sprite() == 0x04 && p1_moves() == 0x012c && p1_moves() != prev(p1_moves())) &&
                                    repeated(13, p1_hits_in_a_combo() > prev(p1_hits_in_a_combo()))
                        )
)