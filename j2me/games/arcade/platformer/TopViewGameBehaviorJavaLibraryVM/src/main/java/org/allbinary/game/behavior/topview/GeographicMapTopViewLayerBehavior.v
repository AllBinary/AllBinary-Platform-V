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

// jclass GeographicMapTopViewLayerBehavior extends TopViewGameLayerBehavior
__global GeographicMapTopViewLayerBehavior__sinit = i64(0)
fn GeographicMapTopViewLayerBehavior__clinit() i64 {
    if (GeographicMapTopViewLayerBehavior__sinit != 0) {
        return 0
    }
    GeographicMapTopViewLayerBehavior__sinit = 1
    TopViewGameLayerBehavior__clinit()
    return 0
}
fn GeographicMapTopViewLayerBehavior__initFields(this i64) i64 {
    return 0
}
fn GeographicMapTopViewLayerBehavior__init_1(this i64, p_maxGravityActionIndex i64) i64 {
    mut l_maxGravityActionIndex := i64(p_maxGravityActionIndex)
        TopViewGameLayerBehavior__init_1(this, l_maxGravityActionIndex)
        if (jexc != 0) {
    return 0
    }
        GeographicMapTopViewLayerBehavior__initFields(this)
    return 0
}
fn GeographicMapTopViewLayerBehavior__new_1(p_maxGravityActionIndex i64) i64 {
    GeographicMapTopViewLayerBehavior__clinit()
    this := i64(jnew(jcid_GeographicMapTopViewLayerBehavior, jsize_GeographicMapTopViewLayerBehavior))
    GeographicMapTopViewLayerBehavior__init_1(this, p_maxGravityActionIndex)
    if (jexc != 0) {
        return 0
    }
    return this
}
fn GeographicMapTopViewLayerBehavior__m_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6__pAAOOII(this i64, p_geographicMapInterfaceArray i64, p_geographicMapCellTypeArray i64, p_velocityProperties i64, p_layer i64, p_x i64, p_y i64) i64 {
    mut l_geographicMapInterfaceArray := i64(p_geographicMapInterfaceArray)
    mut l_geographicMapCellTypeArray := i64(p_geographicMapCellTypeArray)
    mut l_velocityProperties := i64(p_velocityProperties)
    mut l_layer := i64(p_layer)
    mut l_x := i64(p_x)
    mut l_y := i64(p_y)
        return SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
}
fn GeographicMapTopViewLayerBehavior__m_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5__pAAOOO(this i64, p_geographicMapInterfaceArray i64, p_geographicMapCellTypeArray i64, p_geographicMapCellPosition i64, p_velocityProperties i64, p_layer i64) i64 {
    mut l_geographicMapInterfaceArray := i64(p_geographicMapInterfaceArray)
    mut l_geographicMapCellTypeArray := i64(p_geographicMapCellTypeArray)
    mut l_geographicMapCellPosition := i64(p_geographicMapCellPosition)
    mut l_velocityProperties := i64(p_velocityProperties)
    mut l_layer := i64(p_layer)
        return SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
}
fn GeographicMapTopViewLayerBehavior__m_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5__pAAOOO(this i64, p_geographicMapInterfaceArray i64, p_geographicMapCellTypeArray i64, p_geographicMapCellPositionList i64, p_velocityProperties i64, p_layer i64) i64 {
    mut l_geographicMapInterfaceArray := i64(p_geographicMapInterfaceArray)
    mut l_geographicMapCellTypeArray := i64(p_geographicMapCellTypeArray)
    mut l_geographicMapCellPositionList := i64(p_geographicMapCellPositionList)
    mut l_velocityProperties := i64(p_velocityProperties)
    mut l_layer := i64(p_layer)
        return SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
}
fn GeographicMapTopViewLayerBehavior__m_gravity_4__pOAAO(this i64, p_velocityProperties i64, p_geographicMapInterfaceArray i64, p_geographicMapCellTypeArray i64, p_geographicMapCellPosition i64) i64 {
    mut l_velocityProperties := i64(p_velocityProperties)
    mut l_geographicMapInterfaceArray := i64(p_geographicMapInterfaceArray)
    mut l_geographicMapCellTypeArray := i64(p_geographicMapCellTypeArray)
    mut l_geographicMapCellPosition := i64(p_geographicMapCellPosition)
    return 0
}
fn GeographicMapTopViewLayerBehavior__m_left_4__pAAOO(this i64, p_geographicMapInterfaceArray i64, p_geographicMapCellTypeArray i64, p_velocityProperties i64, p_layer i64) i64 {
    mut l_geographicMapInterfaceArray := i64(p_geographicMapInterfaceArray)
    mut l_geographicMapCellTypeArray := i64(p_geographicMapCellTypeArray)
    mut l_velocityProperties := i64(p_velocityProperties)
    mut l_layer := i64(p_layer)
    return 0
}
fn GeographicMapTopViewLayerBehavior__m_move_6__pAAOOII(this i64, p_geographicMapInterfaceArray i64, p_geographicMapCellTypeArray i64, p_velocityProperties i64, p_layer i64, p_x i64, p_y i64) i64 {
    mut l_geographicMapInterfaceArray := i64(p_geographicMapInterfaceArray)
    mut l_geographicMapCellTypeArray := i64(p_geographicMapCellTypeArray)
    mut l_velocityProperties := i64(p_velocityProperties)
    mut l_layer := i64(p_layer)
    mut l_x := i64(p_x)
    mut l_y := i64(p_y)
        return 0
}
fn GeographicMapTopViewLayerBehavior__m_moveAndLand_7__pAAOOOII(this i64, p_geographicMapInterfaceArray i64, p_geographicMapCellTypeArray i64, p_geographicMapCellPosition i64, p_velocityProperties i64, p_layer i64, p_x i64, p_y i64) i64 {
    mut l_geographicMapInterfaceArray := i64(p_geographicMapInterfaceArray)
    mut l_geographicMapCellTypeArray := i64(p_geographicMapCellTypeArray)
    mut l_geographicMapCellPosition := i64(p_geographicMapCellPosition)
    mut l_velocityProperties := i64(p_velocityProperties)
    mut l_layer := i64(p_layer)
    mut l_x := i64(p_x)
    mut l_y := i64(p_y)
    return 0
}
fn GeographicMapTopViewLayerBehavior__m_right_4__pAAOO(this i64, p_geographicMapInterfaceArray i64, p_geographicMapCellTypeArray i64, p_velocityProperties i64, p_layer i64) i64 {
    mut l_geographicMapInterfaceArray := i64(p_geographicMapInterfaceArray)
    mut l_geographicMapCellTypeArray := i64(p_geographicMapCellTypeArray)
    mut l_velocityProperties := i64(p_velocityProperties)
    mut l_layer := i64(p_layer)
    return 0
}
fn GeographicMapTopViewLayerBehavior__m_hasSolidBlock_2__pAA(this i64, p_geographicMapInterfaceArray i64, p_geographicMapCellTypeArray i64) i64 {
    mut l_geographicMapInterfaceArray := i64(p_geographicMapInterfaceArray)
    mut l_geographicMapCellTypeArray := i64(p_geographicMapCellTypeArray)
        mut l_size := i64(jr_alen(l_geographicMapInterfaceArray))
        mut l_basicTopViewGeographicMapCellTypeFactory := i64(0)
        {
            mut l_index := i64(0)
            mut jfirst_N72557 := true
            for {
                if (!jfirst_N72557) {
                    l_index = ji(l_index + 1)
                }
                jfirst_N72557 = false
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
fn GeographicMapTopViewLayerBehavior__m_isOffMap_2__pAA(this i64, p_geographicMapInterfaceArray i64, p_geographicMapCellTypeArray i64) i64 {
    mut l_geographicMapInterfaceArray := i64(p_geographicMapInterfaceArray)
    mut l_geographicMapCellTypeArray := i64(p_geographicMapCellTypeArray)
        mut l_size := i64(jr_alen(l_geographicMapInterfaceArray))
        mut l_basicTopViewGeographicMapCellTypeFactory := i64(0)
        {
            mut l_index := i64(0)
            mut jfirst_N72922 := true
            for {
                if (!jfirst_N72922) {
                    l_index = ji(l_index + 1)
                }
                jfirst_N72922 = false
                if (!jt(jb(l_index < l_size))) {
                    break
                }
            l_basicTopViewGeographicMapCellTypeFactory = jm_getGeographicMapCellTypeFactory_0(jr_aget(l_geographicMapInterfaceArray, l_index))
            if (jexc != 0) {
    break
    }
            if jt(jm_isType_1__hO(jgetf_OFF_MAP_CELL_TYPE(l_basicTopViewGeographicMapCellTypeFactory), jr_aget(l_geographicMapCellTypeArray, l_index))) {
                return 1
            }
            }
        }
        if (jexc != 0) {
    return 0
    }
        return 0
}

