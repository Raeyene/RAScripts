// Akatsuki Blitzkampf Ausf. Achse
// #ID = 17891

// General Data

function p1_flags() => byte(0x196070)
function p1_flag_active() => bit1(0x196070)
function p1_flag_char_selected() => bit2(0x196070)
function p1_flag_continue() => bit3(0x196070)
function p1_flag_game_over() => bit4(0x196070)

function p2_flags() => byte(0x19635C)
function p2_flag_active() => bit1(0x19635C)
function p2_flag_inactive() => bit0(0x19635C)

function game_mode() => byte(0x196C3C) 
    ARCADE_MODE = 0x01
    PRACTICE_MODE = 0x07

function game_state() => byte(0x196C48)
    CHARACTER_SELECT = 0x02
    CHARACTER_INTRO = 0x08

function current_stage() => dword(0x1960C4)
function arcade_match_timer() => dword(0x196c64)
function arcade_tip_win() => bit5(0x196c53)

function arcade_run_time() => dword(0x1960bc)
function arcade_score() => dword(0x1960A8)
function demo_flag() => dword(0x196C4C)
function game_difficulty() => dword(0x196C84)
function current_arcade_match() => dword(0x196C8C)
function settings_dipswitches() => byte(0x19E3D8)
function settings_internal_difficulty() => byte(0x19E3DC)
function settings_cpu_round() => byte(0x19E3DD)
function settings_vs_round() => byte(0x19E3DE)
function settings_round_time() => byte(0x19E3DF)


// Player Data

function p1_pointer() => tbyte(0x19818C)
function p1_current_character() => dword(tbyte(0x19818C) + 0x0c)
    character = {
    "Murakumo": 0x01,
    "Mycale": 0x02,
    "Akatsuki": 0x03,
    "Sai": 0x04,
    "Fritz": 0x05,
    "Kanae": 0x06,
    "Elektrosoldat": 0x07,
    "Marilyn Sue": 0x08,
    "Anonym": 0x09,
    "Wei": 0x0a,
    "Blitztank": 0x0b,
    "Adler": 0x0c,
    "Perfecti": 0x0d
}
function p1_active() => dword(tbyte(0x19818C) + 0x30)
function p1_rounds_won() => dword(tbyte(0x19818C) + 0x38)

function p1_move_id() => dword(tbyte(0x19818C) + 0x60)

    // Akatsuki
    MOVE_NINGEN_HAKUBOU_A = 0x83
    MOVE_NINGEN_HAKUBOU_B = 0x84
    MOVE_NINGEN_HAKUBOU_C = 0x85
    MOVE_EX_DENKOUDAN_GROUND = 0x9b
    MOVE_EX_DENKOUDAN_AIR = 0x9c

    // Mycale
    MOVE_MJOLNIR_A = 0x80
    MOVE_MJOLNIR_B = 0x81
    MOVE_MJOLNIR_C = 0x82
    MOVE_FREYJA_A = 0x83
    MOVE_FREYJA_B = 0x84
    MOVE_FREYJA_C = 0x85
    MOVE_JORMUNGANDR = 0x97

    // Sai
    MOVE_HONSHIN_SOUCHUU_A = 0x87
    MOVE_HONSHIN_SOUCHUU_B = 0x88
    MOVE_HONSHIN_SOUCHUU_C = 0x89
    MOVE_EX_HONSHIN_SOUCHUU = 0x9b

    // Kanae
    MOVE_EX_GOKURAKUCHOU = 0x98

    // Fritz
    MOVE_HISSATSU_KIRIKOMI_TOUHOU = 0x99 

    // Marilyn Sue
    MOVE_YIERSAN_SHOU_A = 0x80
    MOVE_YIERSAN_SHOU_B = 0x8b
    MOVE_YIERSAN_SHOU_C = 0x8e
    MOVE_YIERSAN_LAUNCHER = 0x89
    MOVE_ZESSHOU_KUUCHUU_HYAKUSHOUKEN = 0x9c

    // Wei
    MOVE_RENSEI_KAKI = 0x92
    MOVE_EX_ZANSHU = 0x9b

    // Anonym
    MOVE_EX_TRINITAS = 0x9a

    // Elektrosoldat
    MOVE_FLAK_TRITT_A = 0x89
    MOVE_FLAK_TRITT_B = 0x8a
    MOVE_FLAK_TRITT_C = 0x8b
    MOVE_EX_FLAK_TRITT = 0x9b

    // Adler
    MOVE_BLITZ_BOMB_A = 0x80
    MOVE_BLITZ_BOMB_B = 0x81
    MOVE_BLITZ_BOMB_C = 0x82
    MOVE_EX_BLITZ_BOMB = 0x9c

    // Blitztank
    MOVE_B_MINE_A = 0x83
    MOVE_B_MINE_B = 0x84
    MOVE_B_MINE_C = 0x85
    MOVE_EX_B_MINE = 0x9c

    // Murakumo
    MOVE_TEKKOUZAN_A = 0x93
    MOVE_TEKKOUZAN_B = 0x94
    MOVE_TEKKOUZAN_C = 0x95
    MOVE_EX_DENKOUDAN = 0x90
    MOVE_EX_TEKKOUZAN = 0x96

    // Perfecti
    MOVE_EX_GLEIPNIR = 0x9e
    MOVE_EX_STERNBRECHER = 0x9c
    MOVE_EX_AIR_STERNBRECHER = 0x9d

function p1_health() => dword(tbyte(0x19818C) + 0x90)
function p1_hits_combo() => dword(tbyte(0x19818C) + 0x148)
function p1_super_move() => bit0(tbyte(0x19818C) + 0x1c6)
function p1_anonym_bullets() => byte(tbyte(0x19818C) + 0x1b4)
function p1_wei_super_flag() => bit7(tbyte(0x19818C) + 0x1e8)
function p1_adler_super_flag() => bit5(tbyte(0x19818C) + 0x1e9)
function p1_projectile_active() => bit0(tbyte(0x19818C) + 0x1d4)
function p1_projectile_negative_edge_active() => bit1(tbyte(0x19818C) + 0x1d4)
function p1_projectile_charge_A() => dword(tbyte(0x19818C) + 0x960)
function p1_projectile_charge_BC_super() => dword(tbyte(0x19818C) + 0xa50)
function p1_reflector() => bit0(tbyte(0x19818C) + 0x1bf)


function p2_pointer() => tbyte(0x199488)
function p2_active() => dword(tbyte(0x199488) + 0x30)
function p2_rounds_won() => dword(tbyte(0x199488) + 0x38)
function p2_health() => dword(tbyte(0x199488) + 0x90)
function p2_current_character() => dword(tbyte(0x199488) + 0x0c)
function p2_super_bar() => dword(tbyte(0x199488) + 0xa8)

// Utility Functions

function default_settings() {
    return (
            settings_internal_difficulty() == 0x02 &&
            settings_cpu_round() == 0x01 &&
            settings_round_time() == 0x02
    )
}

function run_start() {
    return (
            game_mode() == ARCADE_MODE &&
            p1_pointer() != 0x00 &&
            p2_pointer() != 0x00 &&
            current_stage() == 0x00 &&
            p1_rounds_won() == 0x00 &&
            p2_rounds_won() == 0x00 &&
            p2_health() == 0x3840 && prev(p2_health()) != 0x3840
    )
}

function game_beaten() {
    return (
            current_stage() == 0x0a && prev(current_stage()) == 0x09
    )
}

function p1_has_won_round() => p1_rounds_won() > prev(p1_rounds_won())


// =========================================
//               Progression              
// =========================================

function achiev_beat_game_char(title, char, points) {
    achievement(title, format("Beat the game playing as {0} on Normal or higher and using default settings.", char), points, type="win_condition",
                trigger =   default_settings() && // Default settings
                            game_mode() == ARCADE_MODE &&
                            __ornext(game_difficulty() == 0x02 || game_difficulty() == 0x03) && // Normal or Hard (can't do >= due to practice mode being 0x07)
                            __ornext(p1_flag_active() == 0x01 || p1_flag_continue() == 0x01) && // P1 is human and playing
                            p2_flag_inactive() == 0x01 && // P2 is CPU
                            once(run_start() && p1_current_character() == character[char]) && // Hitcount held for the achievement trigger at the start of the run
                            trigger_when(game_beaten()) && // Won against last opponent
                            never(p1_pointer() != 0x00 && p2_pointer() != 0x00 && p1_health() == 0x3840 && p2_health() == 0x3840 && p1_current_character() != character[char]) && // Reset if selecting a different character (through P2 calling in or smth)
                            never(game_state() == CHARACTER_SELECT) && // Reset if in character select (because of pointer shenanigans)
                            never(p2_flag_active() == 0x01) && // Reset if P2 active
                            never(p1_flag_game_over() == 0x01) // Reset if game over
    )
}

achiev_beat_game_char("Cryo Soldier", "Akatsuki", 10)
achiev_beat_game_char("Arcane Witch", "Mycale", 10)
achiev_beat_game_char("Data Hunter", "Sai", 10)
achiev_beat_game_char("Secret Agent", "Kanae", 10)
achiev_beat_game_char("Field Surgeon", "Fritz", 10)
achiev_beat_game_char("Mafia Assassin", "Marilyn Sue", 10)
achiev_beat_game_char("Martial Artist", "Wei", 10)
achiev_beat_game_char("Sacred Purifier", "Anonym", 10)
achiev_beat_game_char("Blitzkrieg Enforcer", "Elektrosoldat", 10)
achiev_beat_game_char("Maniac Scientist", "Adler", 10)
achiev_beat_game_char("War Weapon", "Blitztank", 10)
achiev_beat_game_char("Command Officer", "Murakumo", 10)
achiev_beat_game_char("Immortal Queen", "Perfecti", 10)


// =========================================
//               Super Moves              
// =========================================

function achiev_super_moves_char(title, char, pronoun, points) {
    achievement(title, format("Playing as {0}, defeat an oponent by using {1} Super Move during an Arcade Match.", char, pronoun), points,
                trigger =   game_mode() == ARCADE_MODE &&
                            p1_flag_active() == 0x01 &&
                            p2_flag_inactive() == 0x01 &&
                            p1_pointer() != 0x00 && 
                            p1_current_character() == character[char] &&
                            p1_super_move() == 0x01 &&
                            p2_health() == 0x00 && prev(p2_health()) > 0x00
    )
}

achiev_super_moves_char("Kamikaze", "Akatsuki", "his", 3)
achiev_super_moves_char("Jormungandr", "Mycale", "her", 3)
achiev_super_moves_char("Kyougan", "Sai", "his", 3)
achiev_super_moves_char("Rasetsuten", "Kanae", "her", 5)
achiev_super_moves_char("Hissatsu Kirikomi Touhou", "Fritz", "his", 3)
achiev_super_moves_char("Zesshou Kuuchuu Hyakushouken", "Marilyn Sue", "her", 3)
achiev_super_moves_char("Blitzbombe", "Elektrosoldat", "his", 3)
achiev_super_moves_char("Ground Gjallarhorn", "Blitztank", "his", 3)
achiev_super_moves_char("Hakkou Ichiu", "Murakumo", "his", 3)
achiev_super_moves_char("Air Gjallarhorn", "Perfecti", "her", 3)


achievement("Renshin Kankyo", "Playing as Wei, defeat an opponent while under the effects of his Super Move during an Arcade Match.", 3,
            trigger =       game_mode() == ARCADE_MODE &&
                            p1_flag_active() == 0x01 &&
                            p2_flag_inactive() == 0x01 &&
                            p1_pointer() != 0x00 && 
                            p1_current_character() == character["Wei"] &&
                            once(p1_wei_super_flag() == 0x01 && prev(p1_adler_super_flag()) == 0x00) &&
                            trigger_when(p2_health() == 0x00 && prev(p2_health()) > 0x00) &&
                            never(p1_wei_super_flag() == 0x00)
)

achievement("Blitzgeist", "Playing as Adler, defeat an opponent while his Super Move is active in an Arcade Match.", 3,
            trigger =       game_mode() == ARCADE_MODE &&
                            p1_flag_active() == 0x01 &&
                            p2_flag_inactive() == 0x01 &&
                            p1_pointer() != 0x00 && 
                            p1_current_character() == character["Adler"] &&
                            once(p1_adler_super_flag() == 0x01 && prev(p1_adler_super_flag()) == 0x00) &&
                            trigger_when(p2_health() == 0x00 && prev(p2_health()) > 0x00) &&
                            never(p1_adler_super_flag() == 0x00)
)

achievement("Tetragrammaton", "Playing as Anonym, get revived by her Super Move and win the round during an Arcade Match.", 5,
            trigger =       game_mode() == ARCADE_MODE &&
                            p1_flag_active() == 0x01 &&
                            p2_flag_inactive() == 0x01 &&
                            p1_pointer() != 0x00 && 
                            p1_current_character() == character["Anonym"] &&
                            once(p1_super_move() == 0x01 && p1_health() > prev(p1_health())) &&
                            never(p2_rounds_won() > prev(p2_rounds_won())) &&
                            trigger_when(p2_health() == 0x00 && prev(p2_health()) > 0x00)
)


// =========================================
//                  Combos              
// =========================================

achievement("Revived War Demon", "Perform a 16-hit combo with Akatsuki using a Ningen Hakubou cancel into EX Denkoudan.", 5,
            trigger =       p1_flag_active() == 0x01 &&
                            p1_pointer() != 0x00 && 
                            p1_current_character() == character["Akatsuki"] &&
                            once(p1_move_id() == MOVE_NINGEN_HAKUBOU_A || p1_move_id() == MOVE_NINGEN_HAKUBOU_B || p1_move_id() == MOVE_NINGEN_HAKUBOU_C) &&
                            once(p1_move_id() == MOVE_EX_DENKOUDAN_AIR || p1_move_id() == MOVE_EX_DENKOUDAN_GROUND) &&
                            p1_hits_combo() >= 16 && 
                            p1_hits_combo() > prev(p1_hits_combo()) &&
                            never(p1_hits_combo() == 0)
)

achievement("Reincarnation Witch", "Perform a 26-hit combo with Mycale using both a Mjolnir and a Freyja cancel into Jörmungandr.", 5,
            trigger =       p1_flag_active() == 0x01 &&
                            p1_pointer() != 0x00 && 
                            p1_current_character() == character["Mycale"] &&
                            once(
                                __ornext(
                                        p1_move_id() == MOVE_MJOLNIR_A || 
                                        p1_move_id() == MOVE_MJOLNIR_B || 
                                        p1_move_id() == MOVE_MJOLNIR_C
                                        ) && 
                                p1_projectile_negative_edge_active() == 0x01
                                ) &&
                            once(p1_move_id() == MOVE_FREYJA_A || p1_move_id() == MOVE_FREYJA_B || p1_move_id() == MOVE_FREYJA_C) &&
                            once(p1_move_id() == MOVE_JORMUNGANDR) &&
                            p1_hits_combo() >= 26 &&
                            p1_hits_combo() > prev(p1_hits_combo()) &&
                            never(p1_projectile_negative_edge_active() == 0x00 && p1_hits_combo() == 0)
)

achievement("Wicked Eye Agent", "Perform a 13-hit combo with Sai using a Honshin Souchuu twice and cancelling the second into EX Honshin Souchuu.", 5,
            trigger =       p1_flag_active() == 0x01 &&
                            p1_pointer() != 0x00 && 
                            p1_current_character() == character["Sai"] &&
                            tally(2,
                                    __ornext(p1_move_id() == MOVE_HONSHIN_SOUCHUU_A  || p1_move_id() == MOVE_HONSHIN_SOUCHUU_B || p1_move_id() == MOVE_HONSHIN_SOUCHUU_C) && 
                                    p1_move_id() != prev(p1_move_id())
                                ) &&
                            once(p1_move_id() == MOVE_EX_HONSHIN_SOUCHUU) &&
                            p1_hits_combo() >= 13 && 
                            p1_hits_combo() > prev(p1_hits_combo()) &&
                            never(p1_hits_combo() == 0)
)

achievement("Empty-handed Nonaggressive Defense", "Perform a 9-hit combo with Kanae using EX Gokurakuchou.", 5,
            trigger =       p1_flag_active() == 0x01 &&
                            p1_pointer() != 0x00 && 
                            p1_current_character() == character["Kanae"] &&
                            once(p1_move_id() == MOVE_EX_GOKURAKUCHOU && p1_hits_combo() > prev(p1_hits_combo())) &&
                            p1_hits_combo() >= 9 && 
                            p1_hits_combo() > prev(p1_hits_combo()) &&
                            never(p1_hits_combo() == 0)
)

achievement("Higan Swordsman", "Perform a 15-hit combo with Fritz using Hissatsu Kirikomi Touhou.", 4,
            trigger =       p1_flag_active() == 0x01 &&
                            p1_pointer() != 0x00 && 
                            p1_current_character() == character["Fritz"] &&
                            once(p1_move_id() == MOVE_HISSATSU_KIRIKOMI_TOUHOU) &&
                            p1_hits_combo() >= 15 &&
                            p1_hits_combo() > prev(p1_hits_combo()) &&
                            never(p1_hits_combo() == 0)
)

achievement("The Alluring Princess of Murder", "Perform a 116-hit combo as Marilyn Sue using a Yi'ersan Shou twice and cancelling the second into Zesshou Kuuchuu Hyakushouken.", 5,
            trigger =       p1_flag_active() == 0x01 &&
                            p1_pointer() != 0x00 && 
                            p1_current_character() == character["Marilyn Sue"] &&
                            tally(2,
                                    __ornext(p1_move_id() == MOVE_YIERSAN_SHOU_A || p1_move_id() == MOVE_YIERSAN_SHOU_B || p1_move_id() == MOVE_YIERSAN_SHOU_C) && 
                                    p1_move_id() != prev(p1_move_id())
                                ) &&
                            once(p1_move_id() == MOVE_ZESSHOU_KUUCHUU_HYAKUSHOUKEN) &&
                            p1_hits_combo() >= 116 &&
                            p1_hits_combo() > prev(p1_hits_combo()) &&
                            never(p1_hits_combo() == 0)
)

achievement("Xinyi Liuhe Quan of Revenge", "Perform a 13-hit combo as Wei using a Rensei Kaki cancel into EX Zanshu.", 5,
            trigger =       p1_flag_active() == 0x01 &&
                            p1_pointer() != 0x00 && 
                            p1_current_character() == character["Wei"] &&
                            once(p1_move_id() == MOVE_RENSEI_KAKI) &&
                            once(p1_move_id() == MOVE_EX_ZANSHU) &&
                            p1_hits_combo() >= 13 &&
                            p1_hits_combo() > prev(p1_hits_combo()) &&
                            never(p1_hits_combo() == 0)
)

achievement("Armed Officer of the Inquisition", "Perform a 16-hit combo with Anonym using all 6 bullets and EX Trinitas.", 5,
            trigger =       p1_flag_active() == 0x01 &&
                            p1_pointer() != 0x00 && 
                            p1_current_character() == character["Anonym"] &&
                            once(p1_anonym_bullets() == 0x00 && prev(p1_anonym_bullets()) > 0x00) &&
                            once(p1_move_id() == MOVE_EX_TRINITAS) &&
                            p1_hits_combo() >= 16 &&
                            p1_hits_combo() > prev(p1_hits_combo()) &&
                            never(p1_hits_combo() == 0)
)

achievement("Third Reich's Nightmare", "Perform a 18-hit combo with Elektrosoldat using a Flak Tritt cancel into EX Flak Tritt.", 5,
            trigger =       p1_flag_active() == 0x01 &&
                            p1_pointer() != 0x00 && 
                            p1_current_character() == character["Elektrosoldat"] &&
                            once(p1_move_id() == MOVE_FLAK_TRITT_A || p1_move_id() == MOVE_FLAK_TRITT_B || p1_move_id() == MOVE_FLAK_TRITT_C) &&
                            once(p1_move_id() == MOVE_EX_FLAK_TRITT) &&
                            p1_hits_combo() >= 18 &&
                            p1_hits_combo() > prev(p1_hits_combo()) &&
                            never(p1_hits_combo() == 0)
)

achievement("Ahnenerbe's God of Death", "Perform a 23-hit combo with Adler using a Blitz Bomb cancel into EX Blitz Bomb.", 5,
            trigger =       p1_flag_active() == 0x01 &&
                            p1_pointer() != 0x00 && 
                            p1_current_character() == character["Adler"] &&
                            once(p1_move_id() == MOVE_BLITZ_BOMB_A || p1_move_id() == MOVE_BLITZ_BOMB_B || p1_move_id() == MOVE_BLITZ_BOMB_C) &&
                            once(p1_move_id() == MOVE_EX_BLITZ_BOMB) &&
                            p1_hits_combo() >= 23 &&
                            p1_hits_combo() > prev(p1_hits_combo()) &&
                            never(p1_hits_combo() == 0)
)

achievement("Forbidden Decisive Weapon", "Perform a 16-hit combo as Blitztank using a B-Mine cancel into EX B-Mine three times.", 4,
            trigger =       p1_flag_active() == 0x01 &&
                            p1_pointer() != 0x00 && 
                            p1_current_character() == character["Blitztank"] &&
                            tally(3,
                                    __ornext(p1_move_id() == MOVE_B_MINE_A || p1_move_id() == MOVE_B_MINE_B || p1_move_id() == MOVE_B_MINE_C) && 
                                    p1_move_id() != prev(p1_move_id())
                                ) &&
                            tally(3,
                                    p1_move_id() == MOVE_EX_B_MINE && 
                                    p1_move_id() != prev(p1_move_id())
                                ) &&
                            p1_hits_combo() >= 16 &&
                            p1_hits_combo() > prev(p1_hits_combo()) &&
                            never(p1_hits_combo() == 0)
)

achievement("The Advent of the God Incarnate", "Perform a 14-hit combo as Murakumo using both a Tekkouzan cancel into EX Denkoudan, and a Tekkouzan cancel into EX Tekkouzan.", 5,
            trigger =       p1_flag_active() == 0x01 &&
                            p1_pointer() != 0x00 && 
                            p1_current_character() == character["Murakumo"] &&
                            tally(2,
                                    __ornext(p1_move_id() == MOVE_TEKKOUZAN_A || p1_move_id() == MOVE_TEKKOUZAN_B || p1_move_id() == MOVE_TEKKOUZAN_C) && 
                                    p1_move_id() != prev(p1_move_id())
                                ) &&
                            once(p1_move_id() == MOVE_EX_DENKOUDAN) &&
                            once(p1_move_id() == MOVE_EX_TEKKOUZAN) &&
                            p1_hits_combo() >= 14 &&
                            p1_hits_combo() > prev(p1_hits_combo()) &&
                            never(p1_hits_combo() == 0)
)

achievement("The One Who Knows the Truth", "Perform a 14-hit combo as Perfecti using both EX Gleipnir and EX Sternbrecher.", 5,
            trigger =       p1_flag_active() == 0x01 &&
                            p1_pointer() != 0x00 && 
                            p1_current_character() == character["Perfecti"] &&
                            once(p1_move_id() == MOVE_EX_GLEIPNIR) &&
                            once(p1_move_id() == MOVE_EX_STERNBRECHER || p1_move_id() == MOVE_EX_AIR_STERNBRECHER) &&
                            p1_hits_combo() >= 14 &&
                            p1_hits_combo() > prev(p1_hits_combo()) &&
                            never(p1_hits_combo() == 0)
)


// =========================================
//               Miscellaneous               
// =========================================

achievement("The Perfect One's Touch of Death", "Perform a 100% combo as Perfecti.", 5,
            trigger =       p1_flag_active() == 0x01 &&
                            p1_pointer() != 0x00 && 
                            p1_current_character() == character["Perfecti"] &&
                            once(p1_projectile_charge_A() == 0x00 && prev(p1_projectile_charge_A()) > 0x00) &&
                            once(p1_projectile_charge_BC_super() == 0x00 && prev(p1_projectile_charge_BC_super()) > 0x00) &&
                            trigger_when(p2_health() == 0x00 && prev(p2_health()) > 0x00) &&
                            never(p1_hits_combo() == 0 && p2_health() < 0x3840)
)

achievement("Tactical Win", "Win a round against your opponent without taking damage.", 3,
            trigger =       (
                                p1_flag_active() == 0x01 &&
                                p1_pointer() != 0x00 &&
                                game_mode() == ARCADE_MODE &&
                                p2_current_character() != character["Anonym"] &&
                                p1_health() == 0x3840 &&
                                p2_health() == 0x00 && prev(p2_health()) > 0
                            ) ||                                                        // There is an alt in case you achieve a perfect against Anonym while she has a lvl 3 super, which would trigger the cheevo incorrectly
                            (
                                p1_flag_active() == 0x01 &&
                                p1_pointer() != 0x00 &&
                                game_mode() == ARCADE_MODE &&
                                p2_current_character() == character["Anonym"] &&
                                p1_health() == 0x3840 &&
                                p2_super_bar() < 0x7530 &&
                                p2_health() == 0x00 && prev(p2_health()) > 0
                            )
)

achievement("Tactical Strategy", "Win a round against your opponent by dealing chip damage.", 3,
            trigger =       p1_flag_active() == 0x01 &&
                            p1_pointer() != 0x00 &&
                            game_mode() == ARCADE_MODE &&
                            arcade_tip_win() == 0x01 && prev(arcade_tip_win()) == 0x00
)

achievement("Tactical Reflection", "During an Arcade Mode playthrough, parry 5 hits using the Reflector.", 4,
            trigger =       unless(p1_flag_active() == 0x00) &&
                            unless(p2_flag_active() == 0x01) &&
                            unless(p1_pointer() == 0x00) &&
                            unless(game_mode() != ARCADE_MODE) &&
                            unless(p1_projectile_active() == 0x01) &&
                            measured(tally(5, 
                                            __ornext(p1_move_id() == 0x014 || p1_move_id() == 0x15 || p1_move_id() == 0x16) &&
                                            arcade_score() > prev(arcade_score())
                                          )
                                    ) &&
                            disable_when(repeated(2,
                                                    __ornext(p1_move_id() == 0x014 || p1_move_id() == 0x15 || p1_move_id() == 0x16) &&
                                                    arcade_score() > prev(arcade_score())
                                                 ),
                                        __ornext(p1_move_id() != 0x014 && p1_move_id() != 0x15 && p1_move_id() != 0x16)
                                        ) &&
                            
                            (   
                                always_false() || never(game_state() == CHARACTER_SELECT)
                            )
)

achievement("Tactical Rolling", "During an Arcade Mode playthrough, recover 5 times from a hit using a Recovery Roll.", 4,
            trigger =       unless(p1_flag_active() == 0x00) &&
                            unless(p2_flag_active() == 0x01) &&
                            unless(p1_pointer() == 0x00) &&
                            unless(game_mode() != ARCADE_MODE) &&
                            measured(tally(5, 
                                            p1_move_id() == 0xe7 && prev(p1_move_id()) != 0xe7  
                                          )
                                    ) &&
                            (   
                                always_false() || never(game_state() == CHARACTER_SELECT)
                            )
)

achievement("Neither a God nor a Machine", "Finish Arcade Mode on Hard difficulty with default settings.", 25,
            trigger =       default_settings() &&
                            game_mode() == ARCADE_MODE &&
                            game_difficulty() == 0x03 &&
                            __ornext(p1_flag_active() == 0x01 || p1_flag_continue() == 0x01) &&
                            p2_flag_inactive() == 0x01 &&
                            trigger_when(game_beaten())
)

achievement("ABK 1CC", "Finish Arcade Mode without using a continue on default settings.", 25,
            trigger =       default_settings() &&
                            game_mode() == ARCADE_MODE &&
                            __ornext(game_difficulty() == 0x02 || game_difficulty() == 0x03) &&
                            p1_flag_active() == 0x01 &&
                            p2_flag_inactive() == 0x01 &&
                            once(run_start()) &&
                            trigger_when(game_beaten()) &&
                            never(p1_flag_continue() == 0x01) &&
                            never(game_state() == CHARACTER_SELECT) &&
                            never(p2_flag_active() == 0x01) &&
                            never(p1_flag_game_over() == 0x01)
)

// =========================================
//               Leaderboards              
// =========================================

function leaderboard_ta(char) {
    leaderboard(format("{0} - Time Attack (IGT)", char), format("Fastest clear time playing as {0} on Normal or Hard difficulty and using default settings. Time submits after the character's ending.", char),
                start =     default_settings() &&
                            game_mode() == ARCADE_MODE &&
                            __ornext(game_difficulty() == 0x02 || game_difficulty() == 0x03) &&
                            p1_current_character() == character[char] &&
                            current_stage() == 0xa &&
                            game_state() == 0x0b && prev(game_state()) != 0x0b,
                cancel =    always_false(),
                submit =    always_true(),
                value =     arcade_run_time() / 60,
                format =    "FRAMES", lower_is_better=true
    )    
}

leaderboard_ta("Akatsuki")
leaderboard_ta("Mycale")
leaderboard_ta("Sai")
leaderboard_ta("Kanae")
leaderboard_ta("Fritz")
leaderboard_ta("Marilyn Sue")
leaderboard_ta("Wei")
leaderboard_ta("Anonym")
leaderboard_ta("Elektrosoldat")
leaderboard_ta("Adler")
leaderboard_ta("Blitztank")
leaderboard_ta("Murakumo")
leaderboard_ta("Perfecti")


function leaderboard_score(char) {
    leaderboard(format("{0} - Score Ranking", char), format("Highest score achieved while playing as {0} on Normal or Hard difficulty and using default settings. Score submits after the character's ending.", char),
                start =     default_settings() &&
                            game_mode() == ARCADE_MODE &&
                            __ornext(game_difficulty() == 0x02 || game_difficulty() == 0x03) &&
                            p1_current_character() == character[char] &&
                            current_stage() == 0xa &&
                            game_state() == 0x0b && prev(game_state()) != 0x0b,
                cancel =    always_false(),
                submit =    always_true(),
                value =     arcade_score(),
                format =    "SCORE", lower_is_better=false
    )    
}

leaderboard_score("Akatsuki")
leaderboard_score("Mycale")
leaderboard_score("Sai")
leaderboard_score("Kanae")
leaderboard_score("Fritz")
leaderboard_score("Marilyn Sue")
leaderboard_score("Wei")
leaderboard_score("Anonym")
leaderboard_score("Elektrosoldat")
leaderboard_score("Adler")
leaderboard_score("Blitztank")
leaderboard_score("Murakumo")
leaderboard_score("Perfecti")
