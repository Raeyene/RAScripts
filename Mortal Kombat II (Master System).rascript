// Mortal Kombat II
// #ID = 10738

// Game and System
function music_ids() => byte(0x00CA)
function screen_ids() => word(0x0363)
function credits_left() => byte(0x040B)
function setting_difficulty() => byte(0x0422)
function current_ladder_match() => byte(0x0433)


// Player Data
function p1_current_character() => byte(0x042E)
characters = {
    "Liu Kang": 0x01,
    "Kitana": 0x04,
    "Mileena": 0x05,
    "Shang Tsung": 0x06,
    "Sub-Zero": 0x08,
    "Reptile": 0x09,
    "Scorpion": 0x0A,
    "Jax": 0x0B,
    "Kintaro": 0x0C,
    "Shao Kahn": 0x0D,
    "Smoke": 0x0E,
    "Jade": 0x10
}
function p1_current_character_sprite() => byte(0x062B)
function p1_state() => byte(0x04FD)
function p1_health() => byte(0x0488)
function p1_active_check() => dword(0x0326)
function p1_rounds_won() => byte(0x0410)
function p1_consecutive_wins() => byte(0x0411)
function p1_flawless_victory_counter() => byte(0x0420)

function p2_current_character() => byte(0x0432)
function p2_state() => byte(0x04FF)
function p2_health() => byte(0x048A)
function p2_active_check() => dword(0x0332)
function p2_rounds_won() => byte(0x0412)
function p2_consecutive_wins() => byte(0x0413)


// Utility Functions
function p1_has_won_round() => __ornext(p1_rounds_won() > prev(p1_rounds_won()) || p1_consecutive_wins() > prev(p1_consecutive_wins()))
function p1_has_won_match() => p1_rounds_won() == 0x01 && p1_consecutive_wins() > prev(p1_consecutive_wins())

function run_start() {
    return(
            p1_active_check() == 0xbab9b8bb && 
            p2_active_check() == 0xb5b4b7b6 &&
            current_ladder_match() == 0x00 && 
            p1_rounds_won() == 0x00 && 
            p2_rounds_won() == 0x00 && 
            p1_health() == 0x47 && prev(p1_health()) == 0x00
    )
}

function game_beaten() => current_ladder_match() == 0x0a && p1_has_won_match()


// =========================================
//                Progression              
// =========================================

achievement("Outworld Champion", "Defeat Shao Kahn and become the new Mortal Kombat champion!", 5, type="win_condition",
            trigger =   game_beaten()
)

function cheevo_beat_game_char(title, char, points) {
    achievement(title, format("Beat the game playing only as {0}.", char), points,
                trigger =   once(run_start() && p1_current_character() == characters[char]) &&
                            p1_current_character() == characters[char] &&
                            trigger_when(current_ladder_match() == 0x0a && p1_has_won_match()) &&
                            never(p1_current_character() != characters[char] && p1_has_won_round()) &&
                            never(p2_active_check() == 0xbab9b8bb) &&
                            never(screen_ids() == 0x86c6)
    )
}

cheevo_beat_game_char("Shaolin Monk", "Liu Kang", 10)
cheevo_beat_game_char("Successor of Bi-Han", "Sub-Zero", 10)
cheevo_beat_game_char("Daughter of the Emperor", "Kitana", 10)
cheevo_beat_game_char("Reptilian Bodyguard", "Reptile", 10)
cheevo_beat_game_char("Evil Sorcerer", "Shang Tsung", 10)
cheevo_beat_game_char("Grotesque Assassin", "Mileena", 10)
cheevo_beat_game_char("Spectre from Hell", "Scorpion", 10)
cheevo_beat_game_char("Duty Ready Major", "Jax", 10)


// =========================================
//                 Fatalities              
// =========================================

achievement("Pinned to the Ceiling", "Perform a Stage Fatality as any character.", 3,
            trigger =   p1_active_check() == 0xbab9b8bb &&
                        p2_active_check() == 0xb5b4b7b6 &&
                        p2_health() == 0x00 &&
                        p2_state() == 0x8e &&
                        music_ids() == 0x20 &&
                        music_ids() != prev(music_ids())
)

function cheevo_fatality_char(title, char, points) {
    achievement(title, format("Perform {0}'s Fatality.", char), points,
                trigger =   p1_current_character() == characters[char] &&
                            p1_active_check() == 0xbab9b8bb &&
                            p2_active_check() == 0xb5b4b7b6 &&
                            p2_health() == 0x00 &&
                            p2_state() != 0x8e &&
                            music_ids() == 0x20 &&
                            music_ids() != prev(music_ids())
    )
}

cheevo_fatality_char("Dragon Morph", "Liu Kang", 3)
cheevo_fatality_char("Deep Freeze", "Sub-Zero", 3)
cheevo_fatality_char("Time for a Kiss", "Kitana", 3)
cheevo_fatality_char("Reptilian Meal", "Reptile", 3)
cheevo_fatality_char("Soul Absorption", "Shang Tsung", 3)
cheevo_fatality_char("Skin Shredding", "Mileena", 3)
cheevo_fatality_char("Burning to the Ground", "Scorpion", 3)
cheevo_fatality_char("Ragdollin' Around", "Jax", 3)


// =========================================
//                 Challenges              
// =========================================

achievement("Kuai Liang's Buddy", "Find and defeat Smoke.", 5,
            trigger =   p1_active_check() == 0xbab9b8bb &&
                        p2_current_character() == 0x0e &&
                        p1_health() != 0x00 &&
                        p1_has_won_match()
)

achievement("Kahn's Trusted Servant", "Find and defeat Jade.", 5,
            trigger =   p1_active_check() == 0xbab9b8bb &&
                        p2_current_character() == 0x10 &&
                        p1_health() != 0x00 &&
                        p1_has_won_match()
)

achievement("Besting the Beast", "Achieve a Flawless Victory against Kintaro.", 10,
            trigger =   p1_active_check() == 0xbab9b8bb &&
                        p2_active_check() == 0xb5b4b7b6 &&
                        p2_current_character() == 0x0c &&
                        p1_health() == 0x47 &&
                        p2_health() == 0x00 && prev(p2_health()) != 0x00
)

achievement("Besting the Emperor", "Achieve a Flawless Victory against Shao Kahn.", 10,
            trigger =   p1_active_check() == 0xbab9b8bb &&
                        p2_active_check() == 0xb5b4b7b6 &&
                        p2_current_character() == 0x0d &&
                        p1_health() == 0x47 &&
                        p2_health() == 0x00 && prev(p2_health()) != 0x00            
)

achievement("I'm the Best!", "Achieve a Double Flawless Victory against any opponent.", 10,
            trigger =   p1_active_check() == 0xbab9b8bb &&
                        p2_active_check() == 0xb5b4b7b6 &&
                        measured(tally(2,
                                        p1_health() == 0x47 && p2_health() == 0x00 && prev(p2_health()) != 0x00
                                      )
                                ) &&
                        never(p1_flawless_victory_counter() < prev(p1_flawless_victory_counter()))
)

achievement("Tough Kombatant", "Finish the game on Hard difficulty.", 25,
            trigger =   once(run_start() && setting_difficulty() == 0x02) &&
                        trigger_when(game_beaten()) &&
                        never(p2_active_check() == 0xbab9b8bb) &&
                        never(screen_ids() == 0x86c6)
)

achievement("Shao Kahn's Rule Is Over", "Finish the game without losing a credit on Normal difficulty or higher.", 25,
            trigger =   once(run_start() && setting_difficulty() >= 0x01) &&
                        trigger_when(game_beaten()) &&
                        never(credits_left() < prev(credits_left())) &&
                        never(p2_active_check() == 0xbab9b8bb) &&
                        never(screen_ids() == 0x86c6)
)


// =========================================
//               Rich Presence              
// =========================================

CharLookup = {
    0x01: "Liu Kang",
    0x04: "Kitana",
    0x05: "Mileena",
    0x06: "Shang Tsung",
    0x08: "Sub-Zero",
    0x09: "Reptile",
    0x0a: "Scorpion",
    0x0b: "Jax",
    0x0c: "Kintaro",
    0x0d: "Shao Kahn",
    0x0e: "Smoke",
    0x10: "Jade",
}

DiffLookup = {
    0x00: "Easy",
    0x01: "Normal",
    0x02: "Hard",
}

// Battleplan (due to conditional priority it needs to be put here)
rich_presence_conditional_display(
    (
        once(screen_ids() == 0x92c5) 
        ||
        once(current_ladder_match() > prev(current_ladder_match()))
    ) &&
    never(screen_ids() != 0x0000 && screen_ids() != 0x5762 && screen_ids() != prev(screen_ids())),
    "Viewing the battleplan"
)

// Gameplay P1 Active
rich_presence_conditional_display(
    p1_active_check() == 0xbab9b8bb &&
    p2_active_check() == 0xb5b4b7b6 &&
    once(screen_ids() == 0xc280) &&
    never(screen_ids() != 0x0000 && screen_ids() != 0x5762 && screen_ids() != prev(screen_ids())),
    "Battle #{0} ▹ {1} vs. {2} ▹ {3} Difficulty",
    rich_presence_value("Number", current_ladder_match() + 1),
    rich_presence_lookup("Char", p1_current_character(), CharLookup),
    rich_presence_lookup("Char", p2_current_character(), CharLookup),
    rich_presence_lookup("Diff", setting_difficulty(), DiffLookup)
)

// Gameplay P2 Active
rich_presence_conditional_display(
    p1_active_check() == 0xb5b4b7b6 &&
    p2_active_check() == 0xbab9b8bb &&
    once(screen_ids() == 0xc280) &&
    never(screen_ids() != 0x0000 && screen_ids() != 0x5762 && screen_ids() != prev(screen_ids())), 
    "Battle #{0} ▹ {1} vs. {2} ▹ {3} Difficulty",
    rich_presence_value("Number", current_ladder_match() + 1),
    rich_presence_lookup("Char", p2_current_character(), CharLookup),
    rich_presence_lookup("Char", p1_current_character(), CharLookup),
    rich_presence_lookup("Diff", setting_difficulty(), DiffLookup)
)

// Special Battle P1 (Jade or Smoke)
rich_presence_conditional_display(
    p1_active_check() == 0xbab9b8bb && 
    __ornext(p2_current_character() == 0x0e || p2_current_character() == 0x10),
    "Special Battle ▹ {0} vs. {1} ▹ {2} Difficulty",
    rich_presence_lookup("Char", p1_current_character(), CharLookup),
    rich_presence_lookup("Char", p2_current_character(), CharLookup),
    rich_presence_lookup("Diff", setting_difficulty(), DiffLookup)
)

// Special Battle P2 (Jade or Smoke)
rich_presence_conditional_display(
    p2_active_check() == 0xbab9b8bb &&
    __ornext(p1_current_character() == 0x0e || p1_current_character() == 0x10),
    "Special Battle ▹ {0} vs. {1} ▹ {2} Difficulty",
    rich_presence_lookup("Char", p1_current_character(), CharLookup),
    rich_presence_lookup("Char", p2_current_character(), CharLookup),
    rich_presence_lookup("Diff", setting_difficulty(), DiffLookup)
)

// Gameplay P1 vs. P2
rich_presence_conditional_display(
    music_ids() == 0x10, 
    "P2 has entered the tournament!"
)
rich_presence_conditional_display(
    (
        p1_active_check() == 0xbab9b8bb &&
        p2_active_check() == 0xbab9b8bb
    )
    ||
    (
        screen_ids() == 0x9bca || screen_ids() == 0x9c0a
    ),
    "Versus Battle ▹ {0} vs. {1}",
    rich_presence_lookup("Char", p2_current_character(), CharLookup),
    rich_presence_lookup("Char", p1_current_character(), CharLookup)
)

// Specific Screens
rich_presence_conditional_display(
    once(screen_ids() == 0xb9a1 || screen_ids() == 0xb8e5 || music_ids() == 0x16) &&
    never(screen_ids() != 0x0000 && screen_ids() != 0x5762 && screen_ids() != prev(screen_ids())), 
    "Character select"
)
rich_presence_conditional_display(
    once(screen_ids() == 0xb845 || screen_ids() == 0xb885 || screen_ids() == 0xb8a5) &&
    never(screen_ids() != 0x0000 && screen_ids() != 0x5762 && screen_ids() != prev(screen_ids())), 
    "Initial logos and intro"
)
rich_presence_conditional_display(
    once(screen_ids() == 0x86c6) &&
    never(screen_ids() != 0x0000 && screen_ids() != 0x5762 && screen_ids() != prev(screen_ids())),
    "Title screen"
)
rich_presence_conditional_display(
    current_ladder_match() == 0x0b, 
    "Viewing {0}'s Ending",
    rich_presence_lookup("Char", p1_current_character(), CharLookup)
)
rich_presence_conditional_display(
    p1_active_check() == 0xb5b4b7b6 &&
    p2_active_check() == 0xb5b4b7b6,
    "Watching the demo"
)

// Default
rich_presence_display("Navigating menus")
