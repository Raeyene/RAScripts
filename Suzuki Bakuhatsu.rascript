// Suzuki Bakuhatsu
// #ID = 21999

// Screen
function results_screen_animation() => dword(0x0648DC)

// Bomb Info
function bomb_clear_check() => dword(0x0648EC)
function bomb_rank_jukebox() => byte(0x653a1)
function bomb_rank_bentou() => byte(0x653a0)
function bomb_rank_gundam() => byte(0x653a2)
function bomb_rank_engine() => byte(0x65399)
function bomb_rank_ocean() => byte(0x653a4)
function bomb_rank_kotatsu() => byte(0x653a3)
function bomb_rank_doorknob() => byte(0x6539b)
function bomb_rank_shadow() => byte(0x6539c)
function bomb_rank_ito() => byte(0x6539d)

function bomb_puzzle_id() => byte(0x07F458)


function bomb_puzzle_id() => byte(0x07F458)
        BOMB_GUN = 0x01
        BOMB_GATE = 0x02
        BOMB_ORANGE = 0x03
        BOMB_MOON = 0x04
        BOMB_PINBALL = 0x05
        BOMB_CASSETTE = 0x06
        BOMB_LIGHTBULB = 0x07
        BOMB_RIKA = 0x08
        BOMB_ENGINE = 0x09
        BOMB_DOORKNOB = 0x0b
        BOMB_SHADOW = 0x0c
        BOMB_WOMAN = 0x0d
        BOMB_PHONE = 0x0e
        BOMB_COFFEE = 0x0f
        BOMB_BENTOU = 0x10
        BOMB_JUKEBOX = 0x11
        BOMB_GUNDAM = 0x12
        BOMB_KOTATSU = 0x13
        BOMB_OCEAN = 0x14

// Settings and Statistics
function remaining_time() => dword(0x07F47C)
function difficulty() => byte(0x0651DC)
function number_of_clears() => dword(0x0651E0)
function total_level() => dword(0x0651E4)
function tool_actions_for_100_percent() => dword(0x07F464)
function puzzle_completion_percentage() => dword(0x07F468)


function is_normal(total_clears_address) {
    return(
            (difficulty() == 0x00 && dword(total_clears_address) >= 0x02)
            ||
            (difficulty() == 0x01 && dword(total_clears_address) == 0x01)
    )
}

function is_hard(total_clears_address) {
    return(
            (difficulty() == 0x01 && dword(total_clears_address) >= 0x02) 
            ||
            (difficulty() == 0x02 && dword(total_clears_address) >= 0x01)
    )
}

// =========================================
//               Progression              
// =========================================

achievement("No More Requests", "P.M.09:23: Playing with the band and soon distracted by a noise from across the room, Suzuki finds and disarms a bomb in a jukebox. Play it again!", 5,
            trigger =   bomb_puzzle_id() == BOMB_JUKEBOX &&
                        results_screen_animation() == 0x06 && 
                        bomb_clear_check() == 0x03 && prev(bomb_clear_check()) == 0x02    
)

achievement("Something Smells Funny", "P.M.03:16: At the hospital with an injury, Suzuki finds and disarms a bomb in her bento box. I'll do my best.", 5,
            trigger =   bomb_puzzle_id() == BOMB_BENTOU &&
                        results_screen_animation() == 0x06 && 
                        bomb_clear_check() == 0x03 && prev(bomb_clear_check()) == 0x02    
)

achievement("Janken Pro", "A.M.11:39: Looking out the window and presented with a game of Rock, Paper, Scissors, Suzuki finds and disarms a bomb in a \"Gunder\". Choki!", 5,
            trigger =   bomb_puzzle_id() == BOMB_GUNDAM &&
                        results_screen_animation() == 0x06 && 
                        bomb_clear_check() == 0x03 && prev(bomb_clear_check()) == 0x02    
)

achievement("Let's Start the Show", "P.M.07:43: Put on stage in front of a crowd, Suzuki finds and disarms a bomb in an engine. Firing on all cylinders!", 10,
            trigger =   bomb_puzzle_id() == BOMB_ENGINE &&
                        results_screen_animation() == 0x06 && 
                        bomb_clear_check() == 0x03 && prev(bomb_clear_check()) == 0x02    
)

achievement("Deep Sea Diving", "P.M.01:18: Swallowed by the waves, Suzuki finds and disarms a bomb in the ocean. Deep breaths.", 10,
            trigger =   bomb_puzzle_id() == BOMB_OCEAN &&
                        results_screen_animation() == 0x06 && 
                        bomb_clear_check() == 0x03 && prev(bomb_clear_check()) == 0x02    
)

achievement("Space Odyssey", "P.M.05:54: Crawling underneath to investigate an issue, Suzuki finds and disarms a bomb under her kotatsu. Ahh, that feels better.", 5,
            trigger =   bomb_puzzle_id() == BOMB_KOTATSU &&
                        results_screen_animation() == 0x06 && 
                        bomb_clear_check() == 0x03 && prev(bomb_clear_check()) == 0x02    
)

achievement("Locksmith", "A.M.00:00: Locked in an empty room, Suzuki finds and disarms a bomb in the doorknob. Who are you?", 5,
            trigger =   bomb_puzzle_id() == BOMB_DOORKNOB &&
                        results_screen_animation() == 0x06 && 
                        bomb_clear_check() == 0x03 && prev(bomb_clear_check()) == 0x02    
)

achievement("Look Behind You", "A.M.06:27: Posing for photos, Suzuki finds and disarms a bomb in her own shadow. Trust no one.", 5,
            trigger =   bomb_puzzle_id() == BOMB_SHADOW &&
                        results_screen_animation() == 0x06 && 
                        bomb_clear_check() == 0x03 && prev(bomb_clear_check()) == 0x02    
)

achievement("I Am Ito", "Disarm the final bomb. Please, will you help me?", 10, type="win_condition",
            trigger =   bomb_puzzle_id() == BOMB_WOMAN &&
                        results_screen_animation() == 0x06 && 
                        bomb_clear_check() == 0x03 && prev(bomb_clear_check()) == 0x02    
)

// =========================================
//               Challenges              
// =========================================

// Had to do a last minute change for these challenges and check for the level clear amounts in the logic, due to NG+ existing and being annoying. If you're wondering, that's what the dword values are for! :3

achievement("Special Agent: Jukebox", "Receive an SA Rank on the Jukebox bomb on Normal or higher.", 5,
            trigger =   bomb_puzzle_id() == BOMB_JUKEBOX &&
                        bomb_rank_jukebox() == 0x00 &&
                        (difficulty() + dword(0x065294)) >= 0x02 && 
                        results_screen_animation() == 0x06 && 
                        bomb_clear_check() == 0x03 && prev(bomb_clear_check()) == 0x02    
)

achievement("Special Agent: Bentou Box", "Receive an SA Rank on the Bentou Box bomb on Normal or higher.", 5,
            trigger =   bomb_puzzle_id() == BOMB_BENTOU &&
                        bomb_rank_bentou() == 0x00 &&
                        (difficulty() + dword(0x065290)) >= 0x02 && 
                        results_screen_animation() == 0x06 && 
                        bomb_clear_check() == 0x03 && prev(bomb_clear_check()) == 0x02    
)

achievement("Special Agent: Gundam", "Receive an SA Rank on the Gundam fight on Normal or higher.", 5,
            trigger =   bomb_puzzle_id() == BOMB_GUNDAM &&
                        bomb_rank_gundam() == 0x00 &&
                        (difficulty() + dword(0x065298)) >= 0x02 && 
                        results_screen_animation() == 0x06 && 
                        bomb_clear_check() == 0x03 && prev(bomb_clear_check()) == 0x02    
)

achievement("Special Agent: Engine", "Receive an SA Rank on the Engine bomb on Normal or higher.", 25,
            trigger =   bomb_puzzle_id() == BOMB_ENGINE &&
                        bomb_rank_engine() == 0x00 &&
                        (difficulty() + dword(0x065274)) >= 0x02 && 
                        results_screen_animation() == 0x06 && 
                        bomb_clear_check() == 0x03 && prev(bomb_clear_check()) == 0x02    
)

achievement("Special Agent: Ocean", "Receive an SA Rank on the Ocean bomb on Normal or higher.", 25,
            trigger =   bomb_puzzle_id() == BOMB_OCEAN &&
                        bomb_rank_ocean() == 0x00 &&
                        (difficulty() + dword(0x0652a0)) >= 0x02 && 
                        results_screen_animation() == 0x06 && 
                        bomb_clear_check() == 0x03 && prev(bomb_clear_check()) == 0x02    
)

achievement("Special Agent: Kotatsu", "Receive an SA Rank on the Kotatsu bomb on Normal or higher.", 10,
            trigger =   bomb_puzzle_id() == BOMB_KOTATSU &&
                        bomb_rank_kotatsu() == 0x00 &&
                        (difficulty() + dword(0x06529c)) >= 0x02 && 
                        results_screen_animation() == 0x06 && 
                        bomb_clear_check() == 0x03 && prev(bomb_clear_check()) == 0x02    
)

achievement("Special Agent: Doorknob", "Receive an SA Rank on the Doorknob bomb on Normal or higher.", 10,
            trigger =   bomb_puzzle_id() == BOMB_DOORKNOB &&
                        bomb_rank_doorknob() == 0x00 &&
                        (difficulty() + dword(0x06527c)) >= 0x02 &&  
                        results_screen_animation() == 0x06 && 
                        bomb_clear_check() == 0x03 && prev(bomb_clear_check()) == 0x02    
)

achievement("Special Agent: Shadow", "Receive an SA Rank on the Shadow bomb on Normal or higher.", 10,
            trigger =   bomb_puzzle_id() == BOMB_SHADOW &&
                        bomb_rank_shadow() == 0x00 &&
                        (difficulty() + dword(0x065280)) >= 0x02 &&
                        results_screen_animation() == 0x06 && 
                        bomb_clear_check() == 0x03 && prev(bomb_clear_check()) == 0x02    
)

achievement("Special Agent: Ito", "Receive an SA Rank on the final bomb on Normal or higher.", 10,
            trigger =   bomb_puzzle_id() == BOMB_WOMAN &&
                        bomb_rank_ito() == 0x00 &&
                        (difficulty() + dword(0x065284)) >= 0x02 && 
                        results_screen_animation() == 0x06 && 
                        bomb_clear_check() == 0x03 && prev(bomb_clear_check()) == 0x02    
)

// =========================================
//               Leaderboards              
// =========================================

function leaderboard_bomb_easy(bmb_title, bomb_desc, bmb, total_clears_address) {
    leaderboard(format("{0} - Time Attack (Easy)", bmb_title), format("Highest time left when clearing the {0} level on Easy difficulty.", bomb_desc),
                start = difficulty() == 0x00 && dword(total_clears_address) == 0x01 && bomb_puzzle_id() == bmb && results_screen_animation() == 0x06 && bomb_clear_check() == 0x03 && prev(bomb_clear_check()) == 0x02,
                cancel = always_false(),
                submit = always_true(),
                value = remaining_time(),
                format = "FRAMES", lower_is_better=false)
}

function leaderboard_bomb_normal(bmb_title, bomb_desc, bmb, total_clears_address) {
    leaderboard(format("{0} - Time Attack (Normal)", bmb_title), format("Highest time left when clearing the {0} level on Normal difficulty.", bomb_desc),
                start = is_normal(total_clears_address) && bomb_puzzle_id() == bmb && results_screen_animation() == 0x06 && bomb_clear_check() == 0x03 && prev(bomb_clear_check()) == 0x02,
                cancel = always_false(),
                submit = always_true(),
                value = remaining_time(),
                format = "FRAMES", lower_is_better=false)
}

function leaderboard_bomb_hard(bmb_title, bomb_desc, bmb, total_clears_address) {
    leaderboard(format("{0} - Time Attack (Hard)", bmb_title), format("Highest time left when clearing the {0} level on Hard difficulty.", bomb_desc),
                start = is_hard(total_clears_address) && bomb_puzzle_id() == bmb && results_screen_animation() == 0x06 && bomb_clear_check() == 0x03 && prev(bomb_clear_check()) == 0x02,
                cancel = always_false(),
                submit = always_true(),
                value = remaining_time(),
                format = "FRAMES", lower_is_better=false)
}

leaderboard_bomb_easy("Gun Bomb", "\"Gun\"", BOMB_GUN, 0x065254)
leaderboard_bomb_easy("Railroad Gate Bomb", "\"Railroad Gate\"", BOMB_GATE, 0x065258)
leaderboard_bomb_easy("Orange Bomb", "\"Orange\"", BOMB_ORANGE, 0x06525c)
leaderboard_bomb_easy("Moon Bomb", "\"Moon\"", BOMB_MOON, 0x065260)
leaderboard_bomb_easy("Pinball Machine Bomb", "\"Pinball Machine\"", BOMB_PINBALL, 0x065264)
leaderboard_bomb_easy("Cassette Tape Bomb", "\"Cassette Tape\"", BOMB_CASSETTE, 0x065268)
leaderboard_bomb_easy("Lightbulb Bomb", "\"Lightbulb\"", BOMB_LIGHTBULB, 0x06526c)
leaderboard_bomb_easy("Kawai Rika Bomb", "\"Kawai Rika\"", BOMB_RIKA, 0x065270)
leaderboard_bomb_easy("Engine Bomb", "\"Engine\"", BOMB_ENGINE, 0x065274)
leaderboard_bomb_easy("Doorknob Bomb", "\"Doorknob\"", BOMB_DOORKNOB, 0x06527c)
leaderboard_bomb_easy("Shadow Bomb", "\"Shadow\"", BOMB_SHADOW, 0x065280)
leaderboard_bomb_easy("Ito Bomb", "\"Ito\"", BOMB_WOMAN, 0x065284)
leaderboard_bomb_easy("Mobile Phone Bomb", "\"Mobile Phone\"", BOMB_PHONE, 0x065288)
leaderboard_bomb_easy("Ice Coffee Bomb", "\"Ice Coffee\"", BOMB_COFFEE, 0x06528c)
leaderboard_bomb_easy("Bentou Box Bomb", "\"Bentou Box\"", BOMB_BENTOU, 0x065290)
leaderboard_bomb_easy("Jukebox Bomb", "\"Jukebox\"", BOMB_JUKEBOX, 0x065294)
leaderboard_bomb_easy("Gundam Fight", "\"Gundam\"", BOMB_GUNDAM, 0x065298)
leaderboard_bomb_easy("Kotatsu Bomb", "\"Kotatsu\"", BOMB_KOTATSU, 0x06529c)
leaderboard_bomb_easy("Ocean Bomb", "\"Ocean\"", BOMB_OCEAN, 0x0652a0)

leaderboard_bomb_normal("Gun Bomb", "\"Gun\"", BOMB_GUN, 0x065254)
leaderboard_bomb_normal("Railroad Gate Bomb", "\"Railroad Gate\"", BOMB_GATE, 0x065258)
leaderboard_bomb_normal("Orange Bomb", "\"Orange\"", BOMB_ORANGE, 0x06525c)
leaderboard_bomb_normal("Moon Bomb", "\"Moon\"", BOMB_MOON, 0x065260)
leaderboard_bomb_normal("Pinball Machine Bomb", "\"Pinball Machine\"", BOMB_PINBALL, 0x065264)
leaderboard_bomb_normal("Cassette Tape Bomb", "\"Cassette Tape\"", BOMB_CASSETTE, 0x065268)
leaderboard_bomb_normal("Lightbulb Bomb", "\"Lightbulb\"", BOMB_LIGHTBULB, 0x06526c)
leaderboard_bomb_normal("Kawai Rika Bomb", "\"Kawai Rika\"", BOMB_RIKA, 0x065270)
leaderboard_bomb_normal("Engine Bomb", "\"Engine\"", BOMB_ENGINE, 0x065274)
leaderboard_bomb_normal("Doorknob Bomb", "\"Doorknob\"", BOMB_DOORKNOB, 0x06527c)
leaderboard_bomb_normal("Shadow Bomb", "\"Shadow\"", BOMB_SHADOW, 0x065280)
leaderboard_bomb_normal("Ito Bomb", "\"Ito\"", BOMB_WOMAN, 0x065284)
leaderboard_bomb_normal("Mobile Phone Bomb", "\"Mobile Phone\"", BOMB_PHONE, 0x065288)
leaderboard_bomb_normal("Ice Coffee Bomb", "\"Ice Coffee\"", BOMB_COFFEE, 0x06528c)
leaderboard_bomb_normal("Bentou Box Bomb", "\"Bentou Box\"", BOMB_BENTOU, 0x065290)
leaderboard_bomb_normal("Jukebox Bomb", "\"Jukebox\"", BOMB_JUKEBOX, 0x065294)
leaderboard_bomb_normal("Gundam Fight", "\"Gundam\"", BOMB_GUNDAM, 0x065298)
leaderboard_bomb_normal("Kotatsu Bomb", "\"Kotatsu\"", BOMB_KOTATSU, 0x06529c)
leaderboard_bomb_normal("Ocean Bomb", "\"Ocean\"", BOMB_OCEAN, 0x0652a0)

leaderboard_bomb_hard("Gun Bomb", "\"Gun\"", BOMB_GUN, 0x065254)
leaderboard_bomb_hard("Railroad Gate Bomb", "\"Railroad Gate\"", BOMB_GATE, 0x065258)
leaderboard_bomb_hard("Orange Bomb", "\"Orange\"", BOMB_ORANGE, 0x06525c)
leaderboard_bomb_hard("Moon Bomb", "\"Moon\"", BOMB_MOON, 0x065260)
leaderboard_bomb_hard("Pinball Machine Bomb", "\"Pinball Machine\"", BOMB_PINBALL, 0x065264)
leaderboard_bomb_hard("Cassette Tape Bomb", "\"Cassette Tape\"", BOMB_CASSETTE, 0x065268)
leaderboard_bomb_hard("Lightbulb Bomb", "\"Lightbulb\"", BOMB_LIGHTBULB, 0x06526c)
leaderboard_bomb_hard("Kawai Rika Bomb", "\"Kawai Rika\"", BOMB_RIKA, 0x065270)
leaderboard_bomb_hard("Engine Bomb", "\"Engine\"", BOMB_ENGINE, 0x065274)
leaderboard_bomb_hard("Doorknob Bomb", "\"Doorknob\"", BOMB_DOORKNOB, 0x06527c)
leaderboard_bomb_hard("Shadow Bomb", "\"Shadow\"", BOMB_SHADOW, 0x065280)
leaderboard_bomb_hard("Ito Bomb", "\"Ito\"", BOMB_WOMAN, 0x065284)
leaderboard_bomb_hard("Mobile Phone Bomb", "\"Mobile Phone\"", BOMB_PHONE, 0x065288)
leaderboard_bomb_hard("Ice Coffee Bomb", "\"Ice Coffee\"", BOMB_COFFEE, 0x06528c)
leaderboard_bomb_hard("Bentou Box Bomb", "\"Bentou Box\"", BOMB_BENTOU, 0x065290)
leaderboard_bomb_hard("Jukebox Bomb", "\"Jukebox\"", BOMB_JUKEBOX, 0x065294)
leaderboard_bomb_hard("Gundam Fight", "\"Gundam\"", BOMB_GUNDAM, 0x065298)
leaderboard_bomb_hard("Kotatsu Bomb", "\"Kotatsu\"", BOMB_KOTATSU, 0x06529c)
leaderboard_bomb_hard("Ocean Bomb", "\"Ocean\"", BOMB_OCEAN, 0x0652a0)