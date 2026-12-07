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
// jpackage org.allbinary.game.configuration.feature

// jclass GameFeatureCanvas extends Canvas
__global GameFeatureCanvas__sinit = i64(0)
fn GameFeatureCanvas__clinit() i64 {
    if (GameFeatureCanvas__sinit != 0) {
        return 0
    }
    GameFeatureCanvas__sinit = 1
    Canvas__clinit()
    return 0
}
fn GameFeatureCanvas__initFields(this i64) i64 {
    return 0
}
fn GameFeatureCanvas__init_0(this i64) i64 {
    Canvas__init_0(this)
    if (jexc != 0) {
        return 0
    }
    GameFeatureCanvas__initFields(this)
    return 0
}
fn GameFeatureCanvas__new_0() i64 {
    GameFeatureCanvas__clinit()
    this := i64(jnew(jcid_GameFeatureCanvas, jsize_GameFeatureCanvas))
    GameFeatureCanvas__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return this
}
fn GameFeatureCanvas__m_paint_1__pO(this i64, p_graphics i64) i64 {
    mut l_graphics := i64(p_graphics)
    return 0
}

