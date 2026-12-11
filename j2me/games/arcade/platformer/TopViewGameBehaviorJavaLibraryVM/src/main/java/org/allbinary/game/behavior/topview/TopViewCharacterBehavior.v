// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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
// jpackage org.allbinary.game.behavior.topview

// jclass TopViewCharacterBehavior extends Object
__global TopViewCharacterBehavior__sinit = i64(0)
fn TopViewCharacterBehavior__clinit() i64 {
    if (TopViewCharacterBehavior__sinit != 0) {
        return 0
    }
    TopViewCharacterBehavior__sinit = 1
    Object__clinit()
    return 0
}
fn TopViewCharacterBehavior__initFields(this i64) i64 {
    return 0
}
fn TopViewCharacterBehavior__init_0(this i64) i64 {
    Object__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return TopViewCharacterBehavior__initFields(this)
}
fn TopViewCharacterBehavior__new_0() i64 {
    TopViewCharacterBehavior__clinit()
    this := i64(jnew(jcid_TopViewCharacterBehavior, jsize_TopViewCharacterBehavior))
    TopViewCharacterBehavior__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return this
}
fn TopViewCharacterBehavior__m_terrainEvent_6__pOOIIAO(this i64, p_layer i64, p_direction i64, p_x i64, p_y i64, p_geographicMapInterfaceArray i64, p_geographicMapCellPosition i64) i64 {
    mut l_layer := i64(p_layer)
    mut l_direction := i64(p_direction)
    mut l_x := i64(p_x)
    mut l_y := i64(p_y)
    mut l_geographicMapInterfaceArray := i64(p_geographicMapInterfaceArray)
    mut l_geographicMapCellPosition := i64(p_geographicMapCellPosition)
    return 0
}
fn TopViewCharacterBehavior__m_terrainMove_4__pOAII(this i64, p_layer i64, p_geographicMapInterfaceArray i64, p_x i64, p_y i64) i64 {
    mut l_layer := i64(p_layer)
    mut l_geographicMapInterfaceArray := i64(p_geographicMapInterfaceArray)
    mut l_x := i64(p_x)
    mut l_y := i64(p_y)
    return 0
}
fn TopViewCharacterBehavior__m_hasSolidBlock_2__pAA(this i64, p_geographicMapInterfaceArray i64, p_geographicMapCellTypeArray i64) i64 {
    mut l_geographicMapInterfaceArray := i64(p_geographicMapInterfaceArray)
    mut l_geographicMapCellTypeArray := i64(p_geographicMapCellTypeArray)
        mut l_size := i64(jr_alen(l_geographicMapInterfaceArray))
        mut l_basicTopViewGeographicMapCellTypeFactory := i64(0)
        {
            mut l_index := i64(0)
            mut jfirst_N70375 := true
            for {
                if (!jfirst_N70375) {
                    l_index = ji(l_index + 1)
                }
                jfirst_N70375 = false
                if (!jt(jb(l_index < l_size))) {
                    break
                }
            l_basicTopViewGeographicMapCellTypeFactory = jm_getGeographicMapCellTypeFactory_0(jr_aget(l_geographicMapInterfaceArray, l_index))
            if (jexc != 0) {
    break
    }
            if jt(jm_isType_1__hO(jgetf_BLOCK_CELL_TYPE(l_basicTopViewGeographicMapCellTypeFactory), jr_aget(l_geographicMapCellTypeArray, l_index))) {
                return 1
            }
            }
        }
        if (jexc != 0) {
    return 0
    }
        return 0
}

