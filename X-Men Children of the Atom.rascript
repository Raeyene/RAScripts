// X-Men: Children of the Atom
// #ID = 17834

// General Data

function game_state() => byte(0x03BD58)
function arcade_ladder() => byte(0x03D1BA)
function background_ids() => byte(0x03BDE7)
function current_round_count() => byte(0x03BD59)
function round_timer() => word(0x03BD60)
function first_attack_flag() => byte(0x03BD6D)
function akuma_defeated_flag() => byte(0x03BDA4)

// Settings

function setting_credits() => byte(0x03C13B)
function setting_difficulty() => byte(0x03D210)
function setting_demo_sound() => byte(0x03D211)
function setting_sound_mode() => byte(0x03D212)
function setting_continue() => byte(0x03D213)
function setting_maxround() => byte(0x03D216)
function setting_time_count_speed() => byte(0x03D217)
function setting_damage_level() => byte(0x03D218)
function setting_join_in() => byte(0x03D21B)
function setting_event() => byte(0x03D27E)

// Player Data

function p1_active() => bit0(0x03BDD9)
function p1_state_flag() => byte(0x03B55B)
function p1_current_character() => byte(0x03B5AC)
characters = {
    "Wolverine": 0x00,
    "Psylocke": 0x02,
    "Colossus": 0x04,
    "Cyclops": 0x06,
    "Storm": 0x08,
    "Iceman": 0x0A,
    "Spiral": 0x0C,
    "Silver Samurai": 0x0E,
    "Omega Red": 0x10,
    "Sentinel": 0x12,
    "Juggernaut": 0x14,
    "Magneto": 0x16,
    "Akuma": 0x18
}
function p1_moves() => word(0x03B5AE)
function p1_hit_combo() => byte(0x03B668)
function last_move_type_hit_on_p2() => byte(0x03B66B)
function p1_hyperx_landed() => byte(0x03B68E)
function p1_health() => byte(0x03B6E8)
function p1_xcharge() => byte(0x03B6EC)
function p1_rounds_won() => byte(0x03BD5A)
function p2_active() => bit1(0x03BDD9)
function p2_current_character() => byte(0x03B9AC)
function p2_health() => byte(0x03BAE8)
function p2_xcharge() => byte(0x03BAEC)
function p2_moves() => word(0x03B9AE)
function p2_hits_taken_in_round() => word(0x03BD82)
function p2_rounds_won() => byte(0x03BD5B)


// Utility Functions

function run_start() {
    return(
            p1_active() == 0x01 &&
            p2_active() == 0x00 &&
            arcade_ladder() == 0x00 &&
            background_ids() == 0x0c
    )
}

function game_beaten() {
    return(
            arcade_ladder() == 0x08 && prev(arcade_ladder()) == 0x07
    )
}

function p1_has_won_round() => p1_rounds_won() > prev(p1_rounds_won())
function p2_has_won_round() => p2_rounds_won() > prev(p2_rounds_won())

function p1_not_boss_character() { 
    return(
            p1_current_character() != characters["Magneto"] &&      // someone made a hack where the boss characters are playable and it hashes the same as the base game,
            p1_current_character() != characters["Juggernaut"]      // which means this needs to exist as protection against that 
    )                                                                                                   
}   


// =========================================
//               Progression              
// =========================================

function cheevo_beat_game_char(title, char, points) {
    achievement(title, format("Beat the game using only {0}, with Max Rounds set to 3. Any other settings are allowed except for Sudden Death.", char), points, type = "win_condition",
                trigger =   once(run_start() && p1_current_character() == characters[char]) &&
                            p1_current_character() == characters[char] &&
                            trigger_when(game_beaten()) &&
                            never(setting_maxround() == 0x00) &&
                            never(setting_event() != 0x00) &&
                            never(p2_active() == 0x01) &&
                            never(p1_current_character() != characters[char] && p1_has_won_round()) &&
                            never(background_ids() == 0x0d)
    )
}

cheevo_beat_game_char("Earth's Divine Retribution", "Storm", 10)
cheevo_beat_game_char("Leader for Mutantkind", "Cyclops", 10)
cheevo_beat_game_char("Broken Heart, Strengthened Claws", "Wolverine", 10)
cheevo_beat_game_char("Living to Kill", "Omega Red", 10)
cheevo_beat_game_char("Begin Termination", "Sentinel", 10)
cheevo_beat_game_char("Arctic Showboat", "Iceman", 10)
cheevo_beat_game_char("Humanity's Protector", "Colossus", 10)
cheevo_beat_game_char("Another Day for Betsy", "Psylocke", 10)
cheevo_beat_game_char("For the Yashida", "Silver Samurai", 10)
cheevo_beat_game_char("Peak Ratings", "Spiral", 10)
cheevo_beat_game_char("Raging Demon", "Akuma", 10)


// =========================================
//               Challenges              
// =========================================

function cheevo_hyper_x(title, char, points) {
    achievement(title, format("Land 5 Hyper-X attacks or finishes while playing as {0} across 5 different rounds in a single playthrough.", char), points,
                trigger =   measured(tally(5,
                                            p1_active() == 0x01 &&
                                            p2_active() == 0x00 &&
                                            p1_current_character() == characters[char] && 
                                            p1_hyperx_landed() > prev(p1_hyperx_landed())
                                          )
                                    ) &&
                            disable_when(repeated(2,
                                                    p1_active() == 0x01 &&
                                                    p2_active() == 0x00 &&
                                                    p1_current_character() == characters[char] && 
                                                    p1_hyperx_landed() > prev(p1_hyperx_landed())
                                                 ), 
                                        current_round_count() != prev(current_round_count())
                                        ) &&
                            never(p2_active() == 0x01) &&
                            never(p1_current_character() != characters[char] && p1_has_won_round()) &&
                            never(background_ids() == 0x0d)
    )
}

cheevo_hyper_x("Lightning Storm", "Storm", 5)
cheevo_hyper_x("Mega Optic Blast", "Cyclops", 5)
cheevo_hyper_x("Berserker Barrage", "Wolverine", 5)
cheevo_hyper_x("Omega Destroyer", "Omega Red", 5)
cheevo_hyper_x("Plasma Storm", "Sentinel", 5)
cheevo_hyper_x("Artic Attack", "Iceman", 5)
cheevo_hyper_x("Super Dive", "Colossus", 5)
cheevo_hyper_x("Psy-Thrust", "Psylocke", 5)
cheevo_hyper_x("Lightning Katana", "Silver Samurai", 5)
cheevo_hyper_x("Metamorphosis", "Spiral", 5)
cheevo_hyper_x("Messatsu Gou Shouryuu", "Akuma", 5)

achievement("Today's Weather Looks Stormy", "Win a round by performing Storm's Hail Storm.", 4,
            trigger =   p1_active() == 0x01 &&
                        p2_active() == 0x00 &&
                        p1_current_character() == characters["Storm"] && 
                        p1_moves() == 0x262e &&
                        p1_health() != 0x00 &&
                        p2_health() == 0x00 && 
                        p2_health() != prev(p2_health())
)

achievement("Getting Close and Personal", "Win a match against Juggernaut by only using normal attacks and throws. Damage modifiers, less than 3 Max Rounds and Sudden Death are not allowed.", 10,
            trigger =   p1_active() == 0x01 &&
                        p2_active() == 0x00 &&
                        setting_event() == 0x00 &&
                        setting_damage_level() <= 0x03 &&
                        setting_maxround() >= 0x01 &&
                        p1_not_boss_character() &&
                        once(
                            arcade_ladder() == 0x06 && 
                            p1_rounds_won() == 0x00 && 
                            p2_rounds_won() == 0x00 && 
                            game_state() == 0x02 && 
                            game_state() != prev(game_state())
                            ) &&
                        trigger_when(p1_rounds_won() > p2_rounds_won() && game_state() == 0x0e) &&
                        never(p1_rounds_won() < p2_rounds_won() && game_state() == 0x0e) &&
                        never(__ornext(last_move_type_hit_on_p2() == 0x10 || last_move_type_hit_on_p2() == 0x20))
)

achievement("No Room for Breathing", "Win a round against Magneto before he casts his Force Field X-Ability. Damage modifiers and Sudden Death are not allowed.", 10,
            trigger =   p1_active() == 0x01 &&
                        p2_active() == 0x00 &&
                        setting_event() == 0x00 &&
                        setting_damage_level() <= 0x03 &&
                        p1_not_boss_character() &&
                        once(arcade_ladder() == 0x07 && game_state() == 0x02 && game_state() != prev(game_state())) &&
                        trigger_when(p1_has_won_round()) &&  
                        never(p2_moves() == 0x062e) &&
                        never(p2_has_won_round())
)

achievement("Offense Is the Only Way", "Finish Arcade Mode with the \"Event\" configuration set to Sudden Death and \"Continue\" set to Off, otherwise default settings.", 10,
            trigger =   p1_active() == 0x01 &&
                        p2_active() == 0x00 &&
                        setting_difficulty() >= 0x03 &&
                        setting_event() == 0x02 &&
                        setting_maxround() == 0x01 &&
                        setting_continue() == 0x01 &&
                        p1_not_boss_character() &&
                        once(run_start()) &&
                        trigger_when(game_beaten()) &&
                        never(background_ids() == 0x0d)
)

achievement("Uncanny X-Men", "Finish Arcade Mode on the Hardest difficulty with Max Rounds set to 3 and no Sudden Death.", 25,
            trigger =   p1_active() == 0x01 &&
                        p2_active() == 0x00 &&
                        setting_difficulty() == 0x07 &&
                        setting_maxround() == 0x01 &&
                        setting_event() == 0x00 &&
                        p1_not_boss_character() &&
                        once(run_start()) &&
                        trigger_when(game_beaten()) &&
                        never(background_ids() == 0x0d)
)

achievement("Neither Human nor Mutant", "Find and defeat Akuma during an Arcade Mode playthrough.", 50,
            trigger =   p1_active() == 0x01 &&
                        p2_active() == 0x00 &&
                        p1_not_boss_character() &&
                        p1_rounds_won() > p2_rounds_won() &&
                        akuma_defeated_flag() == 0x01 && prev(akuma_defeated_flag()) == 0x00
)


// =========================================
//               Miscellaneous              
// =========================================

achievement("Bad Manners", "Hit your opponent while they're still laying on the ground after a round victory.", 1,
            trigger =   p1_active() == 0x01 &&
                        p2_active() == 0x00 &&
                        p1_not_boss_character() &&
                        __ornext(game_state() == 0x08 || game_state() == 0x0a) &&
                        p2_hits_taken_in_round() > prev(p2_hits_taken_in_round())      
)

achievement("Impecable Fighter", "Win a round against any opponent without taking damage.", 3,
            trigger =   p1_active() == 0x01 &&
                        p2_active() == 0x00 &&
                        p1_not_boss_character() &&
                        p1_health() == 0x8f &&
                        p2_health() == 0x00 &&
                        p2_health() != prev(p2_health())
 
)

achievement("Technical Prowess", "Perform a Tech Hit.", 2,
            trigger =   p1_active() == 0x01 &&
                        p2_active() == 0x00 &&
                        game_state() == 0x04 &&
                        disable_when(repeated(5,
                                                game_state() == 0x04 && p1_xcharge() == prev(p1_xcharge())
                                             ), 
                                        game_state() == 0x04 && p1_xcharge() < prev(p1_xcharge())
                                    ) &&
                        (
                            p1_current_character() == characters["Sentinel"] && p1_moves() == 0x0016 ||
                            p1_current_character() == characters["Akuma"] && p1_moves() == 0x0402 ||
                            p1_current_character() == characters["Iceman"] && p1_moves() == 0x0416 ||
                            p1_current_character() == characters["Psylocke"] && p1_moves() == 0x0416 ||
                            p1_current_character() == characters["Storm"] && p1_moves() == 0x0416 ||
                            p1_current_character() == characters["Omega Red"] && p1_moves() == 0x0816 ||
                            p1_current_character() == characters["Spiral"] && p1_moves() == 0x082e ||
                            p1_current_character() == characters["Wolverine"] && p1_moves() == 0x0c16 ||
                            p1_current_character() == characters["Cyclops"] && p1_moves() == 0x1416 ||
                            p1_current_character() == characters["Colossus"] && p1_moves() == 0x2016 ||
                            p1_current_character() == characters["Silver Samurai"] && p1_moves() == 0x222e
                        )
)

// =========================================
//               Rich Presence              
// =========================================

CharLookup = {
    0x00: "Wolverine",
    0x02: "Psylocke",
    0x04: "Colossus",
    0x06: "Cyclops",
    0x08: "Storm",
    0x0a: "Iceman",
    0x0c: "Spiral",
    0x0e: "Silver Samurai",
    0x10: "Omega Red",
    0x12: "Sentinel",
    0x14: "Juggernaut",
    0x16: "Magneto",
    0x18: "Akuma",
}

DiffLookup = {
    0x00: "Easiest",
    0x01: "Very Easy",
    0x02: "Easy",
    0x03: "Medium",
    0x04: "Medium Hard",
    0x05: "Hard",
    0x06: "Very Hard",
    0x07: "Hardest",
}
StreakLookup = {
    0x01: "st",
    0x02: "nd",
    0x03: "rd",
}

// Menus
rich_presence_conditional_display(
    arcade_ladder() == 0x08,
    "Watching {0}'s Ending",
    rich_presence_lookup("Char", p1_current_character(), CharLookup)
)
rich_presence_conditional_display(
    p1_active() + p2_active() == 0x00 &&
    background_ids() == 0x0d,
    "Main Menu"
)
rich_presence_conditional_display(
    p1_active() + p2_active() == 0x00 &&
    background_ids() == 0x0c,
    "Options Menu"
)
rich_presence_conditional_display(
    p1_active() + p2_active() >= 0x01 &&
    (
        (background_ids() == 0x0c && game_state() == 0x00) ||
        (arcade_ladder() > 0x00 && current_round_count() > 0x00 && game_state() == 0x00)
    ),
    "Character Select / Battle Introduction"
)
rich_presence_conditional_display(
    p1_active() + p2_active() >= 0x01 &&
    p1_rounds_won() > p2_rounds_won() &&
    game_state() == 0x0e &&
    arcade_ladder() != 0x00,
    "{0} is celebrating their {1}{2} victory!",
    rich_presence_lookup("Char", p1_current_character(), CharLookup),
    rich_presence_value("Number", arcade_ladder()),
    rich_presence_lookup("Streak", arcade_ladder(), StreakLookup, "th")
)
rich_presence_conditional_display(
    p1_active() + p2_active() == 0x00 &&
    p1_rounds_won() < p2_rounds_won() &&
    game_state() >= 0x06 && 
    game_state() <= 0x0e,
    "Continue?"
)


// Demo and Gameplay
rich_presence_conditional_display(
    p1_active() + p2_active() == 0x00 &&
    game_state() == 0x04,
    "Demonstration"
)
rich_presence_conditional_display(
    p1_active() + p2_active() == 0x01 &&
    game_state() <= 0x0c &&
    game_state() != 0x00,
    "Battle #{0} ▹ {1} vs. {2} ▹ {3} Difficulty",
    rich_presence_value("Number", arcade_ladder() + 1),
    rich_presence_lookup("Char", p1_current_character(), CharLookup),
    rich_presence_lookup("Char", p2_current_character(), CharLookup),
    rich_presence_lookup("Diff", setting_difficulty(), DiffLookup)
)
rich_presence_conditional_display(
    p1_active() + p2_active() == 0x02 &&
    game_state() <= 0x0e &&
    game_state() != 0x00,
    "Versus Battle ▹ {0} vs. {1}",
    rich_presence_lookup("Char", p1_current_character(), CharLookup),
    rich_presence_lookup("Char", p2_current_character(), CharLookup)
)


// Default
rich_presence_display("Loading...")