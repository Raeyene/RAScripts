// OneChanbara: Bikini Zombie Slayers
// #ID = 34614

// =========================================
//             MEMORY ADDRESSES              
// =========================================


// General Stuff

function serial_code() => dword_be(0x000000)

settings_difficulty = {
    "US": dword_be(0x362b6c),
    "JP": dword_be(0x31866c)
}

current_chapter = {
    "US": dword_be(0x362b68),
    "JP": dword_be(0x318668)
}

total_playtime ={
    "US": dword_be(0x362b7c),
    "JP": dword_be(0x31867c)
}

game_mode = {
    "US": dword_be(0x362b38),
    "JP": dword_be(0x318638)
}

chapter_clear_animation = {
    "US": dword_be(0x38daa4),
    "JP": dword_be(0x3304a4)
}

ingame_flag = {
    "US": byte(0x3b5d75),
    "JP": byte(0x35847d)
}


// Collectables (Rings)


ring_ammo_inv = {
    "US": dword_be(0x40984c),
    "JP": dword_be(0x3ab51c)
}

ring_ammo_save = {
    "US": dword_be(0x409904),
    "JP": dword_be(0x3ab5d4)
}

ring_range_inv = {
    "US": dword_be(0x409854),
    "JP": dword_be(0x3ab524)   
}

ring_range_save = {
    "US": dword_be(0x40990c),
    "JP": dword_be(0x3ab5dc)   
}

ring_violent_rampage_inv = {
    "US": dword_be(0x40985c),
    "JP": dword_be(0x3ab52c)   
}

ring_violent_rampage_save = {
    "US": dword_be(0x409914),
    "JP": dword_be(0x3ab5e4)   
}

ring_ecstasy_in_pain_inv = {
    "US": dword_be(0x40981c),
    "JP": dword_be(0x3ab4ec)   
}

ring_ecstasy_in_pain_save = {
    "US": dword_be(0x4098d4),
    "JP": dword_be(0x3ab5a4)   
}

ring_splatter_control_inv = {
    "US": dword_be(0x40986c),
    "JP": dword_be(0x3ab53c)   
}

ring_splatter_control_save = {
    "US": dword_be(0x409924),
    "JP": dword_be(0x3ab5f4)   
}

ring_sparkling_sword_inv = {
    "US": dword_be(0x409874),
    "JP": dword_be(0x3ab544)   
}

ring_sparkling_sword_save = {
    "US": dword_be(0x40992c),
    "JP": dword_be(0x3ab5fc)   
}

ring_lithe_inv = {
    "US": dword_be(0x40988c),
    "JP": dword_be(0x3ab55c)   
}

ring_lithe_save = {
    "US": dword_be(0x409944),
    "JP": dword_be(0x3ab614)   
}

ring_provoke_inv = {
    "US": dword_be(0x409894),
    "JP": dword_be(0x3ab564)   
}

ring_provoke_save = {
    "US": dword_be(0x40994c),
    "JP": dword_be(0x3ab61c)   
}

ring_double_rampage_inv = {
    "US": dword_be(0x409884),
    "JP": dword_be(0x3ab554)   
}

ring_double_rampage_save = {
    "US": dword_be(0x40993c),
    "JP": dword_be(0x3ab60c)   
}

ring_rampage_inv = {
    "US": dword_be(0x40987c),
    "JP": dword_be(0x3ab54c)   
}

ring_rampage_save = {
    "US": dword_be(0x409934),
    "JP": dword_be(0x3ab604)   
}

// Quests

all_story_quests = {
    "US": sum_of(range(0x363144, 0x363157), address => bitcount(address)),
    "JP": sum_of(range(0x318c44, 0x318c57), address => bitcount(address))
}

quests_survival = {
    "US": bit0(0x36315b) + bit1(0x36315b) + bit2(0x36315b),
    "JP": bit0(0x318c5b) + bit1(0x318c5b) + bit2(0x318c5b)
}

quests_reiko_ch1 = {
    "US": bit0(0x36314d) + bit1(0x36314d) + bit2(0x36314d) + bit3(0x36314d) + bit4(0x36314d),
    "JP": bit0(0x318c4d) + bit1(0x318c4d) + bit2(0x318c4d) + bit3(0x318c4d) + bit4(0x318c4d)
}

quests_reiko_ch2 = {
    "US": bit5(0x36314d) + bit6(0x36314d) + bit7(0x36314d) + bit0(0x36314c) + bit1(0x36314c),
    "JP": bit5(0x318c4d) + bit6(0x318c4d) + bit7(0x318c4d) + bit0(0x318c4c) + bit1(0x318c4c)
}

quests_reiko_ch3 = {
    "US": bit2(0x36314c) + bit3(0x36314c) + bit4(0x36314c) + bit5(0x36314c) + bit6(0x36314c),
    "JP": bit2(0x318c4c) + bit3(0x318c4c) + bit4(0x318c4c) + bit5(0x318c4c) + bit6(0x318c4c)
}

quests_reiko_ch4 = {
    "US": bit7(0x36314c) + bit0(0x363153) + bit1(0x363153) + bit2(0x363153) + bit3(0x363153),
    "JP": bit7(0x318c4c) + bit0(0x318c53) + bit1(0x318c53) + bit2(0x318c53) + bit3(0x318c53)
}

quests_reiko_ch5 = {
    "US": bit4(0x363153) + bit5(0x363153) + bit6(0x363153) + bit7(0x363153) + bit0(0x363152),
    "JP": bit4(0x318c53) + bit5(0x318c53) + bit6(0x318c53) + bit7(0x318c53) + bit0(0x318c52)
}

quests_reiko_ch6 = {
    "US": bit1(0x363152) + bit2(0x363152) + bit3(0x363152) + bit4(0x363152) + bit5(0x363152),
    "JP": bit1(0x318c52) + bit2(0x318c52) + bit3(0x318c52) + bit4(0x318c52) + bit5(0x318c52)
}

quests_reiko_ch7 = {
    "US": bit6(0x363152) + bit7(0x363152) + bit0(0x363151) + bit1(0x363151) + bit2(0x363151),
    "JP": bit6(0x318c52) + bit7(0x318c52) + bit0(0x318c51) + bit1(0x318c51) + bit2(0x318c51)
}

quests_reiko_ch8 = {
    "US": bit3(0x363151) + bit4(0x363151) + bit5(0x363151) + bit6(0x363151) + bit7(0x363151),
    "JP": bit3(0x318c51) + bit4(0x318c51) + bit5(0x318c51) + bit6(0x318c51) + bit7(0x318c51)
}

quests_misery_ch1 = {
    "US": bit0(0x363150) + bit1(0x363150) + bit2(0x363150) + bit3(0x363150) + bit4(0x363150),
    "JP": bit0(0x318c50) + bit1(0x318c50) + bit2(0x318c50) + bit3(0x318c50) + bit4(0x318c50)
}

quests_misery_ch2 = {
    "US": bit5(0x363150) + bit6(0x363150) + bit7(0x363150) + bit0(0x363157) + bit1(0x363157),
    "JP": bit5(0x318c50) + bit6(0x318c50) + bit7(0x318c50) + bit0(0x318c57) + bit1(0x318c57)
}

quests_misery_ch3 = {
    "US": bit2(0x363157) + bit3(0x363157) + bit4(0x363157) + bit5(0x363157) + bit6(0x363157),
    "JP": bit2(0x318c57) + bit3(0x318c57) + bit4(0x318c57) + bit5(0x318c57) + bit6(0x318c57)
}

quests_misery_ch4 = {
    "US": bit7(0x363157) + bit0(0x363156) + bit1(0x363156) + bit2(0x363156) + bit3(0x363156),
    "JP": bit7(0x318c57) + bit0(0x318c56) + bit1(0x318c56) + bit2(0x318c56) + bit3(0x318c56)
}

quests_misery_ch5 = {
    "US": bit4(0x363156) + bit5(0x363156) + bit6(0x363156) + bit7(0x363156) + bit0(0x363155),
    "JP": bit4(0x318c56) + bit5(0x318c56) + bit6(0x318c56) + bit7(0x318c56) + bit0(0x318c55)
}

quests_misery_ch6 = {
    "US": bit1(0x363155) + bit2(0x363155) + bit3(0x363155) + bit4(0x363155) + bit5(0x363155),
    "JP": bit1(0x318c55) + bit2(0x318c55) + bit3(0x318c55) + bit4(0x318c55) + bit5(0x318c55)
}

quests_misery_ch7 = {
    "US": bit6(0x363155) + bit7(0x363155) + bit0(0x363154) + bit1(0x363154) + bit2(0x363154),
    "JP": bit6(0x318c55) + bit7(0x318c55) + bit0(0x318c54) + bit1(0x318c54) + bit2(0x318c54)
}

quests_misery_ch8 = {
    "US": bit3(0x363154) + bit4(0x363154) + bit5(0x363154) + bit6(0x363154) + bit7(0x363154),
    "JP": bit3(0x318c54) + bit4(0x318c54) + bit5(0x318c54) + bit6(0x318c54) + bit7(0x318c54)
}

// =========================================
//            UTILITY FUNCTIONS              
// =========================================


function region_check(region) {
    if region == "US" return __ornext(serial_code() == 0x524f4e45 || serial_code() == 0x524f4e50)
    else if region == "JP" return serial_code() == 0x524f4e4a
}

// =========================================
//                Progression              
// =========================================

function achiev_basic_progression(title, numb, stg, char, pts, chpt) {
    achievement(title, format("Clear Chapter {0}: \"{1}\" in {2}'s Story on EASY or NORMAL.", numb, stg, char), pts,
                trigger =   any_of(["US", "JP"], region => 
                            region_check(region) &&
                            prev(total_playtime[region]) != 0x00 &&
                            __ornext(settings_difficulty[region] == 0x00 || settings_difficulty[region] == 0x01) &&
                            game_mode[region] == 0x00 &&
                            ingame_flag[region] == 0x01 &&
                            current_chapter[region] == chpt &&
                            chapter_clear_animation[region] == 0x03 && prev(chapter_clear_animation[region]) == 0x02
                )
        )
}

achiev_basic_progression("Deus Ex Machina", "1", "Deus Ex Machina", "Reiko", 3, 0x10)
achiev_basic_progression("Seeker of Truth", "2", "Seeker of Truth", "Reiko", 4, 0x11)
achiev_basic_progression("High Priority Capture", "3", "High Priority Capture", "Reiko", 5, 0x12)
achiev_basic_progression("Warped Cellular Evolution", "4", "Warped Cellular Evolution", "Reiko", 5, 0x13)
achiev_basic_progression("An Aspect of Humanity", "5", "An Aspect of Humanity", "Reiko", 5, 0x14)
achiev_basic_progression("Successor to the Bane", "6", "Successor to the Bane", "Reiko", 5, 0x15)
achiev_basic_progression("Time Limit", "7", "Time Limit", "Reiko", 5, 0x16)

achievement("The Missing Piece", "Clear Chapter 8: \"The Missing Piece\" in Reiko's Story on EASY or NORMAL.", 10, type = "win_condition",
                trigger =   any_of(["US", "JP"], region => 
                            region_check(region) &&
                            prev(total_playtime[region]) != 0x00 &&
                            __ornext(settings_difficulty[region] == 0x00 || settings_difficulty[region] == 0x01) &&
                            game_mode[region] == 0x00 &&
                            ingame_flag[region] == 0x01 &&
                            current_chapter[region] == 0x17 &&
                            chapter_clear_animation[region] == 0x03 && prev(chapter_clear_animation[region]) == 0x02
            )
)


achiev_basic_progression("Blood Revival", "1", "Blood Revival", "Misery", 3, 0x18)
achiev_basic_progression("Insane Blade", "2", "Insane Blade", "Misery", 4, 0x19)
achiev_basic_progression("Intermingling Red Rivers", "3", "Intermingling Red Rivers", "Misery", 5, 0x1a)
achiev_basic_progression("The Taste of Blood", "4", "The Taste of Blood", "Misery", 5, 0x1b)
achiev_basic_progression("Seal of Baneful Blood", "5", "Seal of Baneful Blood", "Misery", 5, 0x1c)
achiev_basic_progression("Baneful Hunter", "6", "Baneful Hunter", "Misery", 5, 0x1d)
achiev_basic_progression("The Worst Half-breed", "7", "The Worst Half-breed", "Misery", 5, 0x1e)

achievement("The Humanity Livestock Plan", "Clear Chapter 8: \"The Humanity Livestock Plan\" in Misery's Story on EASY or NORMAL.", 10, type = "win_condition",
                trigger =   any_of(["US", "JP"], region => 
                            region_check(region) &&
                            prev(total_playtime[region]) != 0x00 &&
                            __ornext(settings_difficulty[region] == 0x00 || settings_difficulty[region] == 0x01) &&
                            game_mode[region] == 0x00 &&
                            ingame_flag[region] == 0x01 &&
                            current_chapter[region] == 0x1f &&
                            chapter_clear_animation[region] == 0x03 && prev(chapter_clear_animation[region]) == 0x02
            )
)


// =========================================
//            Harder Difficulties              
// =========================================

achievement("The Unknown Beauty", "Clear Reiko's Story on HARD.", 25,
                trigger =   any_of(["US", "JP"], region => 
                            region_check(region) &&
                            prev(total_playtime[region]) != 0x00 &&
                            settings_difficulty[region] == 0x02 &&
                            game_mode[region] == 0x00 &&
                            ingame_flag[region] == 0x01 &&
                            current_chapter[region] == 0x17 &&
                            chapter_clear_animation[region] == 0x03 && prev(chapter_clear_animation[region]) == 0x02
            )
)

achievement("Scientifically-Created", "Clear Reiko's Story on VIOLENT.", 25,
                trigger =   any_of(["US", "JP"], region => 
                            region_check(region) &&
                            prev(total_playtime[region]) != 0x00 &&
                            settings_difficulty[region] == 0x03 &&
                            game_mode[region] == 0x00 &&
                            ingame_flag[region] == 0x01 &&
                            current_chapter[region] == 0x17 &&
                            chapter_clear_animation[region] == 0x03 && prev(chapter_clear_animation[region]) == 0x02
            )
)

achievement("Cloned to Perfection", "Clear Reiko's Story on BERSERK.", 25,
                trigger =   any_of(["US", "JP"], region => 
                            region_check(region) &&
                            prev(total_playtime[region]) != 0x00 &&
                            settings_difficulty[region] == 0x04 &&
                            game_mode[region] == 0x00 &&
                            ingame_flag[region] == 0x01 &&
                            current_chapter[region] == 0x17 &&
                            chapter_clear_animation[region] == 0x03 && prev(chapter_clear_animation[region]) == 0x02
            )
)

achievement("Baneful Bloodlust", "Clear Misery's Story on HARD.", 25,
                trigger =   any_of(["US", "JP"], region => 
                            region_check(region) &&
                            prev(total_playtime[region]) != 0x00 &&
                            settings_difficulty[region] == 0x02 &&
                            game_mode[region] == 0x00 &&
                            ingame_flag[region] == 0x01 &&
                            current_chapter[region] == 0x1f &&
                            chapter_clear_animation[region] == 0x03 && prev(chapter_clear_animation[region]) == 0x02
            )
)

achievement("Shared Interests", "Clear Misery's Story on VIOLENT.", 25,
                trigger =   any_of(["US", "JP"], region => 
                            region_check(region) &&
                            prev(total_playtime[region]) != 0x00 &&
                            settings_difficulty[region] == 0x03 &&
                            game_mode[region] == 0x00 &&
                            ingame_flag[region] == 0x01 &&
                            current_chapter[region] == 0x1f &&
                            chapter_clear_animation[region] == 0x03 && prev(chapter_clear_animation[region]) == 0x02
            )
)

achievement("Unrelenting Desire", "Clear Misery's Story on BERSERK.", 25,
                trigger =   any_of(["US", "JP"], region => 
                            region_check(region) &&
                            prev(total_playtime[region]) != 0x00 &&
                            settings_difficulty[region] == 0x04 &&
                            game_mode[region] == 0x00 &&
                            ingame_flag[region] == 0x01 &&
                            current_chapter[region] == 0x1f &&
                            chapter_clear_animation[region] == 0x03 && prev(chapter_clear_animation[region]) == 0x02
            )
)

// =========================================
//                  Rings              
// =========================================

achievement("More Firepower!", "Collect the Ammo Ring in Chapter 1 of Reiko's Story.", 2,
                trigger =   any_of(["US", "JP"], region => 
                            region_check(region) &&
                            prev(total_playtime[region]) != 0x00 &&
                            game_mode[region] == 0x00 &&
                            ingame_flag[region] == 0x01 &&
                            ring_ammo_inv[region] == 0x01 && prev(ring_ammo_inv[region]) == 0x00 &&
                            ring_ammo_save[region] == 0x00
            )
)

achievement("Cut Right Through", "Collect the Range Ring in Chapter 3 of Reiko's Story.", 3,
                trigger =   any_of(["US", "JP"], region => 
                            region_check(region) &&
                            prev(total_playtime[region]) != 0x00 &&
                            game_mode[region] == 0x00 &&
                            ingame_flag[region] == 0x01 &&
                            ring_range_inv[region] == 0x01 && prev(ring_range_inv[region]) == 0x00 &&
                            ring_range_save[region] == 0x00
            )
)

achievement("Enraging!", "Collect the Violent Rampage Ring in Chapter 5 of Reiko's Story.", 4,
                trigger =   any_of(["US", "JP"], region => 
                            region_check(region) &&
                            prev(total_playtime[region]) != 0x00 &&
                            game_mode[region] == 0x00 &&
                            ingame_flag[region] == 0x01 &&
                            ring_violent_rampage_inv[region] == 0x01 && prev(ring_violent_rampage_inv[region]) == 0x00 &&
                            ring_violent_rampage_save[region] == 0x00
            )
)

achievement("Backup Plan", "Collect the Ecstasy-In-Pain Ring in Chapter 7 of Reiko's Story.", 5,
                trigger =   any_of(["US", "JP"], region => 
                            region_check(region) &&
                            prev(total_playtime[region]) != 0x00 &&
                            game_mode[region] == 0x00 &&
                            ingame_flag[region] == 0x01 &&
                            ring_ecstasy_in_pain_inv[region] == 0x01 && prev(ring_ecstasy_in_pain_inv[region]) == 0x00 &&
                            ring_ecstasy_in_pain_save[region] == 0x00
            )
)

achievement("Controlled Bloodlust", "Collect the Splatter Control Ring in Chapter 1 of Misery's Story.", 2,
                trigger =   any_of(["US", "JP"], region => 
                            region_check(region) &&
                            prev(total_playtime[region]) != 0x00 &&
                            game_mode[region] == 0x00 &&
                            ingame_flag[region] == 0x01 &&
                            ring_splatter_control_inv[region] == 0x01 && prev(ring_splatter_control_inv[region]) == 0x00 &&
                            ring_splatter_control_save[region] == 0x00
            )
)

achievement("So Shiny", "Collect the Sparkling Sword Ring in Chapter 3 of Misery's Story.", 3,
                trigger =   any_of(["US", "JP"], region => 
                            region_check(region) &&
                            prev(total_playtime[region]) != 0x00 &&
                            game_mode[region] == 0x00 &&
                            ingame_flag[region] == 0x01 &&
                            ring_sparkling_sword_inv[region] == 0x01 && prev(ring_sparkling_sword_inv[region]) == 0x00 &&
                            ring_sparkling_sword_save[region] == 0x00
            )
)

achievement("Frame Data!", "Collect the Lithe Ring in Chapter 5 of Misery's Story.", 4,
                trigger =   any_of(["US", "JP"], region => 
                            region_check(region) &&
                            prev(total_playtime[region]) != 0x00 &&
                            game_mode[region] == 0x00 &&
                            ingame_flag[region] == 0x01 &&
                            ring_lithe_inv[region] == 0x01 && prev(ring_lithe_inv[region]) == 0x00 &&
                            ring_lithe_save[region] == 0x00
            )
)

achievement("U Mad?", "Collect the Provoke Ring in Chapter 7 of Misery's Story.", 5,
                trigger =   any_of(["US", "JP"], region => 
                            region_check(region) &&
                            prev(total_playtime[region]) != 0x00 &&
                            game_mode[region] == 0x00 &&
                            ingame_flag[region] == 0x01 &&
                            ring_provoke_inv[region] == 0x01 && prev(ring_provoke_inv[region]) == 0x00 &&
                            ring_provoke_save[region] == 0x00
            )
)

// OLD VERSION OF THE LOGIC
// achievement("True Power", "Collect the Rampage Ring by completing all of the Survival Quests.", 10,
//                 trigger =   any_of(["US", "JP"], region => 
//                             region_check(region) &&
//                             prev(total_playtime[region]) != 0x00 &&
//                             game_mode[region] == 0x02 &&
//                             ((ring_rampage_save[region] / ring_rampage_save[region]) + quests_survival[region]) == 4 && prev((ring_rampage_save[region] / ring_rampage_save[region]) + quests_survival[region]) == 3
//             )
// )

achievement("True Power", "Collect the Rampage Ring by completing all of the Survival Quests.", 10,
                trigger =   any_of(["US", "JP"], region => 
                            region_check(region) &&
                            prev(total_playtime[region]) != 0x00 &&
                            game_mode[region] == 0x02 &&
                            (
                                prev(ring_rampage_save[region] + quests_survival[region]) != 0 &&
                                ((ring_rampage_save[region] / ring_rampage_save[region]) + quests_survival[region]) != prev((ring_rampage_save[region] / ring_rampage_save[region]) + quests_survival[region]) &&
                                ((ring_rampage_save[region] / ring_rampage_save[region]) + quests_survival[region]) == 4
                            )            
            )
)

// OLD VERSION OF THE LOGIC
// achievement("Unleashed", "Collect the Double Rampage Ring by completing all of the Story Quests.", 10,
//                 trigger =   any_of(["US", "JP"], region => 
//                             region_check(region) &&
//                             prev(total_playtime[region]) != 0x00 &&
//                             game_mode[region] == 0x01 &&
//                             ((ring_double_rampage_save[region] / ring_double_rampage_save[region]) + all_story_quests[region]) == 161 && prev((ring_double_rampage_save[region] / ring_double_rampage_save[region]) + all_story_quests[region]) == 160
//             )
// )


achievement("Unleashed", "Collect the Double Rampage Ring by completing all of the Story Quests.", 10,
                trigger =   any_of(["US", "JP"], region => 
                            region_check(region) &&
                            prev(total_playtime[region]) != 0x00 &&
                            game_mode[region] == 0x01 &&
                            (
                                prev(ring_double_rampage_save[region] + all_story_quests[region]) != 0 &&
                                ((ring_double_rampage_save[region] / ring_double_rampage_save[region]) + all_story_quests[region]) != prev((ring_double_rampage_save[region] / ring_double_rampage_save[region]) + all_story_quests[region]) &&
                                ((ring_double_rampage_save[region] / ring_double_rampage_save[region]) + all_story_quests[region]) == 161
                            )
            )
)


// =========================================
//                  Quests              
// =========================================

function achiev_quests(title, char, numb, chpt, pts) {
    achievement(title, format("Complete all of {0}'s Quests in Chapter {1}.", char, numb), pts,
                trigger =   any_of(["US", "JP"], region => 
                            region_check(region) &&
                            prev(total_playtime[region]) != 0x00 &&
                            game_mode[region] == 0x01 &&
                            ingame_flag[region] == 0x01 &&
                            chpt[region] == 5 && prev(chpt[region]) < 5
                )
        )
}

achiev_quests("Cool Clone", "Reiko", "1", quests_reiko_ch1, 10)
achiev_quests("Truth Be Known", "Reiko", "2", quests_reiko_ch2, 10)
achiev_quests("Attention Seeker", "Reiko", "3", quests_reiko_ch3, 10)
achiev_quests("Selective Type", "Reiko", "4", quests_reiko_ch4, 10)
achiev_quests("It's Human Nature", "Reiko", "5", quests_reiko_ch5, 10)
achiev_quests("Next in Line", "Reiko", "6", quests_reiko_ch6, 10)
achiev_quests("Time Out", "Reiko", "7", quests_reiko_ch7, 10)
achiev_quests("Glasses Fetish", "Reiko", "8", quests_reiko_ch8, 10)
achiev_quests("Only a Bit Thirsty", "Misery", "1", quests_misery_ch1, 10)
achiev_quests("It's More Fun That Way", "Misery", "2", quests_misery_ch2, 10)
achiev_quests("Let It Wash Over You", "Misery", "3", quests_misery_ch3, 10)
achiev_quests("More...", "Misery", "4", quests_misery_ch4, 10)
achiev_quests("Unbreakable", "Misery", "5", quests_misery_ch5, 10)
achiev_quests("Tasty", "Misery", "6", quests_misery_ch6, 10)
achiev_quests("I'm the Worst", "Misery", "7", quests_misery_ch7, 10)
achiev_quests("I Like 'Em a Little Crazy", "Misery", "8", quests_misery_ch8, 10)


// =========================================
//               Misc Cheevos              
// =========================================

achievement("Proposal Ensured", "Max out a ring level for the first time.", 5,
                trigger =   (
                                region_check("US") &&
                                prev(total_playtime["US"]) != 0x00 &&
                                ingame_flag["US"] == 0x01 && 
                                (
                                    (prev(dword_be(0x409810)) != 0x00 && dword_be(0x409810) > prev(dword_be(0x409810)) && dword_be(0x409810) == 0x00057e40) || // Power Ring
                                    (prev(dword_be(0x409818)) != 0x00 && dword_be(0x409818) > prev(dword_be(0x409818)) && dword_be(0x409818) == 0x00057e40) || // Shield Ring
                                    (prev(dword_be(0x409820)) != 0x00 && dword_be(0x409820) > prev(dword_be(0x409820)) && dword_be(0x409820) == 0x00041eb0) || // Ecstasy-In-Pain
                                    (prev(dword_be(0x409828)) != 0x00 && dword_be(0x409828) > prev(dword_be(0x409828)) && dword_be(0x409828) == 0x00041eb0) || // Heightened Ecstasy
                                    (prev(dword_be(0x409830)) != 0x00 && dword_be(0x409830) > prev(dword_be(0x409830)) && dword_be(0x409830) == 0x00057e40) || // Foresight 
                                    (prev(dword_be(0x409838)) != 0x00 && dword_be(0x409838) > prev(dword_be(0x409838)) && dword_be(0x409838) == 0x00057e40) || // Experience
                                    (prev(dword_be(0x409840)) != 0x00 && dword_be(0x409840) > prev(dword_be(0x409840)) && dword_be(0x409840) == 0x0004ce78) || // Blood Orb
                                    (prev(dword_be(0x409848)) != 0x00 && dword_be(0x409848) > prev(dword_be(0x409848)) && dword_be(0x409848) == 0x00041eb0) || // Item Lover's
                                    (prev(dword_be(0x409850)) != 0x00 && dword_be(0x409850) > prev(dword_be(0x409850)) && dword_be(0x409850) == 0x00057e40) || // Ammo
                                    (prev(dword_be(0x409858)) != 0x00 && dword_be(0x409858) > prev(dword_be(0x409858)) && dword_be(0x409858) == 0x00057e40) || // Range
                                    (prev(dword_be(0x409860)) != 0x00 && dword_be(0x409860) > prev(dword_be(0x409860)) && dword_be(0x409860) == 0x00100590) || // Violent Rampage
                                    (prev(dword_be(0x409868)) != 0x00 && dword_be(0x409868) > prev(dword_be(0x409868)) && dword_be(0x409868) == 0x0004ce78) || // Special Skill
                                    (prev(dword_be(0x409870)) != 0x00 && dword_be(0x409870) > prev(dword_be(0x409870)) && dword_be(0x409870) == 0x00057e40) || // Splatter Control
                                    (prev(dword_be(0x409878)) != 0x00 && dword_be(0x409878) > prev(dword_be(0x409878)) && dword_be(0x409878) == 0x00057e40) || // Sparkling Sword
                                    (prev(dword_be(0x409890)) != 0x00 && dword_be(0x409890) > prev(dword_be(0x409890)) && dword_be(0x409890) == 0x0004ce78) || // Lithe
                                    (prev(dword_be(0x409898)) != 0x00 && dword_be(0x409898) > prev(dword_be(0x409898)) && dword_be(0x409898) == 0x00041eb0)    // Provoke
                                )
                            ) 
                            ||
                            (
                                region_check("JP") &&
                                prev(total_playtime["JP"]) != 0x00 &&
                                ingame_flag["JP"] == 0x01 && 
                                (
                                    (prev(dword_be(0x409810 - 0x5e330)) != 0x00 && dword_be(0x409810 - 0x5e330) > prev(dword_be(0x409810 - 0x5e330)) && dword_be(0x409810 - 0x5e330) == 0x00057e40) ||
                                    (prev(dword_be(0x409818 - 0x5e330)) != 0x00 && dword_be(0x409818 - 0x5e330) > prev(dword_be(0x409818 - 0x5e330)) && dword_be(0x409818 - 0x5e330) == 0x00057e40) ||
                                    (prev(dword_be(0x409820 - 0x5e330)) != 0x00 && dword_be(0x409820 - 0x5e330) > prev(dword_be(0x409820 - 0x5e330)) && dword_be(0x409820 - 0x5e330) == 0x00041eb0) ||
                                    (prev(dword_be(0x409828 - 0x5e330)) != 0x00 && dword_be(0x409828 - 0x5e330) > prev(dword_be(0x409828 - 0x5e330)) && dword_be(0x409828 - 0x5e330) == 0x00041eb0) ||
                                    (prev(dword_be(0x409830 - 0x5e330)) != 0x00 && dword_be(0x409830 - 0x5e330) > prev(dword_be(0x409830 - 0x5e330)) && dword_be(0x409830 - 0x5e330) == 0x00057e40) ||
                                    (prev(dword_be(0x409838 - 0x5e330)) != 0x00 && dword_be(0x409838 - 0x5e330) > prev(dword_be(0x409838 - 0x5e330)) && dword_be(0x409838 - 0x5e330) == 0x00057e40) ||
                                    (prev(dword_be(0x409840 - 0x5e330)) != 0x00 && dword_be(0x409840 - 0x5e330) > prev(dword_be(0x409840 - 0x5e330)) && dword_be(0x409840 - 0x5e330) == 0x0004ce78) ||
                                    (prev(dword_be(0x409848 - 0x5e330)) != 0x00 && dword_be(0x409848 - 0x5e330) > prev(dword_be(0x409848 - 0x5e330)) && dword_be(0x409848 - 0x5e330) == 0x00041eb0) ||
                                    (prev(dword_be(0x409850 - 0x5e330)) != 0x00 && dword_be(0x409850 - 0x5e330) > prev(dword_be(0x409850 - 0x5e330)) && dword_be(0x409850 - 0x5e330) == 0x00057e40) ||
                                    (prev(dword_be(0x409858 - 0x5e330)) != 0x00 && dword_be(0x409858 - 0x5e330) > prev(dword_be(0x409858 - 0x5e330)) && dword_be(0x409858 - 0x5e330) == 0x00057e40) ||
                                    (prev(dword_be(0x409860 - 0x5e330)) != 0x00 && dword_be(0x409860 - 0x5e330) > prev(dword_be(0x409860 - 0x5e330)) && dword_be(0x409860 - 0x5e330) == 0x00100590) ||
                                    (prev(dword_be(0x409868 - 0x5e330)) != 0x00 && dword_be(0x409868 - 0x5e330) > prev(dword_be(0x409868 - 0x5e330)) && dword_be(0x409868 - 0x5e330) == 0x0004ce78) ||
                                    (prev(dword_be(0x409870 - 0x5e330)) != 0x00 && dword_be(0x409870 - 0x5e330) > prev(dword_be(0x409870 - 0x5e330)) && dword_be(0x409870 - 0x5e330) == 0x00057e40) ||
                                    (prev(dword_be(0x409878 - 0x5e330)) != 0x00 && dword_be(0x409878 - 0x5e330) > prev(dword_be(0x409878 - 0x5e330)) && dword_be(0x409878 - 0x5e330) == 0x00057e40) ||
                                    (prev(dword_be(0x409890 - 0x5e330)) != 0x00 && dword_be(0x409890 - 0x5e330) > prev(dword_be(0x409890 - 0x5e330)) && dword_be(0x409890 - 0x5e330) == 0x0004ce78) ||
                                    (prev(dword_be(0x409898 - 0x5e330)) != 0x00 && dword_be(0x409898 - 0x5e330) > prev(dword_be(0x409898 - 0x5e330)) && dword_be(0x409898 - 0x5e330) == 0x00041eb0)
                                )
                            )
)

achievement("Running Through My Veins", "Max out a character skill for the first time.", 5,
                trigger =   (
                                region_check("US") &&
                                prev(total_playtime["US"]) != 0x00 &&
                                ingame_flag["US"] == 0x01 && 
                                (
                                    (dword_be(0x40029c) < prev(dword_be(0x40029c)) && dword_be(0x4002a0) != 0x00 && dword_be(0x4002a0) > prev(dword_be(0x4002a0)) && dword_be(0x4002a0) == 0x78) ||
                                    (dword_be(0x40029c) < prev(dword_be(0x40029c)) && dword_be(0x4002a4) != 0x00 && dword_be(0x4002a4) > prev(dword_be(0x4002a4)) && dword_be(0x4002a4) == 0x78) ||
                                    (dword_be(0x40029c) < prev(dword_be(0x40029c)) && dword_be(0x4002a8) != 0x00 && dword_be(0x4002a8) > prev(dword_be(0x4002a8)) && dword_be(0x4002a8) == 0x78) ||
                                    (dword_be(0x40029c) < prev(dword_be(0x40029c)) && dword_be(0x4002ac) != 0x00 && dword_be(0x4002ac) > prev(dword_be(0x4002ac)) && dword_be(0x4002ac) == 0x78) ||
                                    (dword_be(0x4095e0) < prev(dword_be(0x4095e0)) && dword_be(0x4095e4) != 0x00 && dword_be(0x4095e4) > prev(dword_be(0x4095e4)) && dword_be(0x4095e4) == 0x78) ||
                                    (dword_be(0x4095e0) < prev(dword_be(0x4095e0)) && dword_be(0x4095e8) != 0x00 && dword_be(0x4095e8) > prev(dword_be(0x4095e8)) && dword_be(0x4095e8) == 0x78) ||
                                    (dword_be(0x4095e0) < prev(dword_be(0x4095e0)) && dword_be(0x4095ec) != 0x00 && dword_be(0x4095ec) > prev(dword_be(0x4095ec)) && dword_be(0x4095ec) == 0x78) ||
                                    (dword_be(0x4095e0) < prev(dword_be(0x4095e0)) && dword_be(0x4095f0) != 0x00 && dword_be(0x4095f0) > prev(dword_be(0x4095f0)) && dword_be(0x4095f0) == 0x78)
                                )
                            ) 
                            ||
                            (
                                region_check("JP") &&
                                prev(total_playtime["JP"]) != 0x00 &&
                                ingame_flag["JP"] == 0x01 && 
                                (
                                    (dword_be(0x3a1f6c) < prev(dword_be(0x3a1f6c)) && dword_be(0x3a1f70) != 0x00 && dword_be(0x3a1f70) > prev(dword_be(0x3a1f70)) && dword_be(0x3a1f70) == 0x78) ||
                                    (dword_be(0x3a1f6c) < prev(dword_be(0x3a1f6c)) && dword_be(0x3a1f74) != 0x00 && dword_be(0x3a1f74) > prev(dword_be(0x3a1f74)) && dword_be(0x3a1f74) == 0x78) ||
                                    (dword_be(0x3a1f6c) < prev(dword_be(0x3a1f6c)) && dword_be(0x3a1f78) != 0x00 && dword_be(0x3a1f78) > prev(dword_be(0x3a1f78)) && dword_be(0x3a1f78) == 0x78) ||
                                    (dword_be(0x3a1f6c) < prev(dword_be(0x3a1f6c)) && dword_be(0x3a1f7c) != 0x00 && dword_be(0x3a1f7c) > prev(dword_be(0x3a1f7c)) && dword_be(0x3a1f7c) == 0x78) ||
                                    (dword_be(0x3ab2b0) < prev(dword_be(0x3ab2b0)) && dword_be(0x3ab2b4) != 0x00 && dword_be(0x3ab2b4) > prev(dword_be(0x3ab2b4)) && dword_be(0x3ab2b4) == 0x78) ||
                                    (dword_be(0x3ab2b0) < prev(dword_be(0x3ab2b0)) && dword_be(0x3ab2b8) != 0x00 && dword_be(0x3ab2b8) > prev(dword_be(0x3ab2b8)) && dword_be(0x3ab2b8) == 0x78) ||
                                    (dword_be(0x3ab2b0) < prev(dword_be(0x3ab2b0)) && dword_be(0x3ab2bc) != 0x00 && dword_be(0x3ab2bc) > prev(dword_be(0x3ab2bc)) && dword_be(0x3ab2bc) == 0x78) ||
                                    (dword_be(0x3ab2b0) < prev(dword_be(0x3ab2b0)) && dword_be(0x3ab2c0) != 0x00 && dword_be(0x3ab2c0) > prev(dword_be(0x3ab2c0)) && dword_be(0x3ab2c0) == 0x78)
                                )
                            )
)