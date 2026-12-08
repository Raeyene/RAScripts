// Contra
// #ID = 25091

// Game and System

function demo_flag() => byte(0x002094)
function in_game() => byte(0x002000)
function current_stage() => byte(0x002020)
function current_screen() => byte(0x002022)
function credits_screen() => byte(0x002308)
function screen_clear_flag() => byte(0x00218b)

// Player Stats and Controls

function fire_button() => byte(0x002061)
function jump_button() => byte(0x002063)

function player_hp() => byte(0x0022C9)
function falcons_collected() => byte(0x002030)
function current_equipped_weapon() => byte(0x002032)
function high_score() => tbyte_be(0x002036)
function continues() => byte(0x002021)
function invincibility_frames() => byte(0x00231E)

// Utility Function

function player_scoring() {
    logic_hits = []
    for i in range(1,2048) {
        array_push(logic_hits, high_score() - prev(high_score()) >= i)
    }
    array_push(logic_hits, always_false())
    return logic_hits                                                 // Ended up not using this, as it reaches the character limit. It was worth a try :')
}

// =========================================
//               Progression              
// =========================================

achievement("Jungle Blitz", "Complete Stage 01: Asphalt Jungle.", 2, type = "progression",
            trigger =   in_game() == 0x01 &&
                        current_stage() == 0x01 && prev(current_stage() == 0x00)
)

achievement("Tunnel Strike", "Complete Stage 02: 1st Underpass.", 2, type = "progression",
            trigger =   in_game() == 0x01 &&
                        current_stage() == 0x02 && prev(current_stage() == 0x01)
)

achievement("Killgate Alpha", "Complete Stage 03: Homicide Censor No. 1.", 2, type = "progression",
            trigger =   in_game() == 0x01 &&
                        current_stage() == 0x03 && prev(current_stage() == 0x02)
)

achievement("Inferno Drop", "Complete Stage 04: Hell Fall.", 3, type = "progression",
            trigger =   in_game() == 0x01 &&
                        current_stage() == 0x04 && prev(current_stage() == 0x03)
)

achievement("Steel Run", "Complete Stage 05: 2nd Underpass.", 4, type = "progression",
            trigger =   in_game() == 0x01 &&
                        current_stage() == 0x05 && prev(current_stage() == 0x04)
)

achievement("Killgate Beta", "Complete Stage 06: Homicide Censor No. 2.", 5, type = "progression",
            trigger =   in_game() == 0x01 &&
                        current_stage() == 0x06 && prev(current_stage() == 0x05)
)

achievement("Frozen Siege", "Complete Stage 07: Tundra Area.", 5, type = "progression",
            trigger =   in_game() == 0x01 &&
                        current_stage() == 0x07 && prev(current_stage() == 0x06)
)

achievement("Power Surge", "Complete Stage 08: Energy Zone.", 5, type = "progression",
            trigger =   in_game() == 0x01 &&
                        current_stage() == 0x09 && prev(current_stage() == 0x07)
)

achievement("Xeno Nest", "Complete Stage 09: Alien Zone.", 5, type = "progression",
            trigger =   in_game() == 0x01 &&
                        current_stage() == 0x0a && prev(current_stage() == 0x09)
)

achievement("The Breathing Hollow", "Complete Stage 10: Cavern.", 5, type = "progression",
            trigger =   in_game() == 0x01 &&
                        current_stage() == 0x0b && prev(current_stage() == 0x0a)
)

achievement("Abyss Dive", "Complete Stage 11: 1st Under Maze.", 5, type = "progression",
            trigger =   in_game() == 0x01 &&
                        current_stage() == 0x0c && prev(current_stage() == 0x0b)
)

achievement("Killgate Gamma", "Complete Stage 12: Homicide Censor No. 3.", 5, type = "progression",
            trigger =   in_game() == 0x01 &&
                        current_stage() == 0x0d && prev(current_stage() == 0x0c)
)

achievement("Lava Storm", "Complete Stage 13: Magma Area.", 5, type = "progression",
            trigger =   in_game() == 0x01 &&
                        current_stage() == 0x0e && prev(current_stage() == 0x0d)
)

achievement("Iron Labyrinth", "Complete Stage 14: 2nd Under Maze.", 5, type = "progression",
            trigger =   in_game() == 0x01 &&
                        current_stage() == 0x0f && prev(current_stage() == 0x0e)
)

achievement("Killgate Delta", "Complete Stage 15: Homicide Censor No. 4.", 5, type = "progression",
            trigger =   in_game() == 0x01 &&
                        current_stage() == 0x10 && prev(current_stage() == 0x0f)
)

achievement("The Last Descent", "Complete Stage 16: Underground Fall.", 5, type = "progression",
            trigger =   in_game() == 0x01 &&
                        current_stage() == 0x11 && prev(current_stage() == 0x10)
)

achievement("Scorched Path", "Complete Stage 17: Magma Area.", 5, type = "progression",
            trigger =   in_game() == 0x01 &&
                        current_stage() == 0x12 && prev(current_stage() == 0x11)
)

achievement("Final Strike", "Complete Stage 18: Underground Fortress.", 5, type = "progression",
            trigger =   in_game() == 0x01 &&
                        current_stage() == 0x13 && prev(current_stage() == 0x12)
)

achievement("Core Meltdown", "Complete Stage 19: Vicious Space.", 10, type = "win_condition",
            trigger =   in_game() == 0x01 &&
                        current_stage() == 0x13 && 
                        current_screen() == 0x07 &&
                        screen_clear_flag() == 0xff && prev(screen_clear_flag() != 0xff)
)

// =========================================
//        Miscellaneous & Challenges              
// =========================================

achievement("Laser Focused", "Score 50 kills with the Laser Gun without dying. Main bosses from each level don't count towards the total.", 4,
            trigger =   in_game() == 0x01 &&
                        unless(current_equipped_weapon() != 0x01) && 
                        unless(current_stage() == 0x01 || current_stage() == 0x04 || current_stage() == 0x0b || current_stage() == 0x0e) &&
                        unless(screen_clear_flag() == 0xff) &&
                        (
                            (
                                never(continues() < prev(continues())) || 
                                (always_false())
                            )
                        ) &&
                        measured(tally(50, high_score() > prev(high_score())))
)

achievement("Playing with Fire", "Score 50 kills with the Fire Gun without dying. Main bosses from each level don't count towards the total.", 4,
            trigger =   in_game() == 0x01 &&
                        unless(current_equipped_weapon() != 0x02) && 
                        unless(current_stage() == 0x01 || current_stage() == 0x04 || current_stage() == 0x0b || current_stage() == 0x0e) &&
                        unless(screen_clear_flag() == 0xff) &&
                        (
                            (
                                never(continues() < prev(continues())) || 
                                (always_false())
                            )
                        ) &&
                        measured(tally(50, high_score() > prev(high_score())))
)

achievement("Rear Guard", "Score 50 kills with the Rear Gun without dying. Main bosses from each level don't count towards the total.", 4,
            trigger =   in_game() == 0x01 &&
                        unless(current_equipped_weapon() != 0x05) && 
                        unless(current_stage() == 0x01 || current_stage() == 0x04 || current_stage() == 0x0b || current_stage() == 0x0e) &&
                        unless(screen_clear_flag() == 0xff) &&
                        (
                            (
                                never(continues() < prev(continues())) || 
                                (always_false())
                            )
                        ) &&
                        measured(tally(50, high_score() > prev(high_score())))
)

achievement("1UPsmanship", "Obtain 50k points and get an extra life.", 5,
            trigger =   in_game() == 0x01 &&
                        high_score() != 0 &&
                        continues() > prev(continues())
)

achievement("Full Throttle", "Collect 4 Power-Up Falcons in a single life to achieve the maximum movement and bullet speed.", 5,
            trigger =   in_game() == 0x01 &&
                        measured(falcons_collected() == 0x04) && prev(falcons_collected() == 0x03)
)

achievement("Six Deep and Still Standing", "Finish Stages 01 through 06 without using a continue.", 10,
            trigger =   in_game() == 0x01 &&
                        never(continues() < prev(continues())) &&
                        once((continues() == 0x03 && prev(continues() != 0x03)) && current_stage() == 0x00) &&
                        trigger_when(current_stage() == 0x06 && prev(current_stage() == 0x05))
)

achievement("Blitzkrieg Rush", "Beat the game in under 23 minutes.", 50,
            trigger =   in_game() == 0x01 &&
                        never(continues() == 0x00) &&
                        once((continues() == 0x03 && prev(continues() != 0x03)) && current_stage() == 0x00) &&
                        never(tally(82800, once(continues() == 0x03 && prev(continues() == 0x00)) && always_true())) &&
                        trigger_when(
                                        current_stage() == 0x13 && 
                                        current_screen() == 0x07 &&
                                        screen_clear_flag() == 0xff && prev(screen_clear_flag() != 0xff)
                                    )
)

// =========================================
//               Leaderboards              
// =========================================

leaderboard("Full Game Run (RTA)", "Fastest clear time for a full game run.",
           start =  continues() == 0x03 && prev(continues() != 0x03),
           cancel = continues() == 0x00 && prev(continues() == 0x01),
           submit = in_game() == 0x01 &&
                    current_stage() == 0x13 && 
                    current_screen() == 0x07 &&
                    screen_clear_flag() == 0xff && prev(screen_clear_flag() != 0xff),
           value =  always_true(),
           format = "FRAMES", lower_is_better=true)