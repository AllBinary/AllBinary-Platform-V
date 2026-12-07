//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
// 
// By agreeing to this license you and any business entity you represent are
// legally bound to the AllBinary Open License Version 1 legal agreement.
// 
// You may obtain the AllBinary Open License Version 1 legal agreement from
// AllBinary or the root directory of AllBinary's AllBinary Platform repository.
// 
// Created By: Travis Berthelot
//  
// Generated Code Do Not Modify
// jpackage org.allbinary.game.input

// jclass GameInputProcessorUtil extends Object
__global GameInputProcessorUtil__sinit = i64(0)
fn GameInputProcessorUtil__clinit() i64 {
    if (GameInputProcessorUtil__sinit != 0) {
        return 0
    }
    GameInputProcessorUtil__sinit = 1
    Object__clinit()
    return 0
}
fn GameInputProcessorUtil__initFields(this i64) i64 {
    return 0
}
fn GameInputProcessorUtil__init_0(this i64) i64 {
    Object__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return GameInputProcessorUtil__initFields(this)
}
fn GameInputProcessorUtil__new_0() i64 {
    GameInputProcessorUtil__clinit()
    this := i64(jnew(jcid_GameInputProcessorUtil, jsize_GameInputProcessorUtil))
    GameInputProcessorUtil__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return this
}
fn GameInputProcessorUtil__s_init_1__pA(p_inputProcessorArray i64) i64 {
    GameInputProcessorUtil__clinit()
    mut l_inputProcessorArray := i64(p_inputProcessorArray)
        mut l_noInputProcessor := i64(GameInputProcessor__s_getInstance_0())
        if (jexc != 0) {
    return 0
    }
        mut l_total := i64(jgetf_MAX(InputFactory__s_getInstance_0()))
        if (jexc != 0) {
    return 0
    }
        {
            mut l_index := i64(0)
            mut jfirst_N66597 := true
            for {
                if (!jfirst_N66597) {
                    l_index = ji(l_index + 1)
                }
                jfirst_N66597 = false
                if (!jt(jb(l_index < l_total))) {
                    break
                }
            mut l_inputProcessorCanBeNull := i64(jr_aget(l_inputProcessorArray, l_index))
            if (jexc != 0) {
    break
    }
            if jt(jb(l_inputProcessorCanBeNull == 0)) {
                jr_aset(l_inputProcessorArray, l_index, l_noInputProcessor)
                if (jexc != 0) {
    break
    }
            }
            }
        }
        if (jexc != 0) {
    return 0
    }
    return 0
}

