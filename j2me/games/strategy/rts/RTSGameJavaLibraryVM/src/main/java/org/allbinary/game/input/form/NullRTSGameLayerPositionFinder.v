// 
// AllBinary Open License Version 1 
// Copyright (c) 2003 AllBinary 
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
// jpackage org.allbinary.game.input.form

// jclass NullRTSGameLayerPositionFinder extends Object implements LayerPositionFinderInterface
__global NullRTSGameLayerPositionFinder__sinit = i64(0)
__global NullRTSGameLayerPositionFinder__sv_instance = i64(0)
fn NullRTSGameLayerPositionFinder__sget_instance() i64 {
    NullRTSGameLayerPositionFinder__clinit()
    return NullRTSGameLayerPositionFinder__sv_instance
}
fn NullRTSGameLayerPositionFinder__sset_instance(v i64) i64 {
    NullRTSGameLayerPositionFinder__clinit()
    NullRTSGameLayerPositionFinder__sv_instance = v
    return v
}
fn NullRTSGameLayerPositionFinder__clinit() i64 {
    if (NullRTSGameLayerPositionFinder__sinit != 0) {
        return 0
    }
    NullRTSGameLayerPositionFinder__sinit = 1
    Object__clinit()
    NullRTSGameLayerPositionFinder__sv_instance = NullRTSGameLayerPositionFinder__new_0()
    return 0
}
fn NullRTSGameLayerPositionFinder__initFields(this i64) i64 {
    return 0
}
fn NullRTSGameLayerPositionFinder__s_getInstance_0() i64 {
    NullRTSGameLayerPositionFinder__clinit()
        return NullRTSGameLayerPositionFinder__sget_instance()
}
fn NullRTSGameLayerPositionFinder__init_0(this i64) i64 {
    Object__init_0(this)
    if (jexc != 0) {
        return 0
    }
    NullRTSGameLayerPositionFinder__initFields(this)
    return 0
}
fn NullRTSGameLayerPositionFinder__new_0() i64 {
    NullRTSGameLayerPositionFinder__clinit()
    this := i64(jnew(jcid_NullRTSGameLayerPositionFinder, jsize_NullRTSGameLayerPositionFinder))
    NullRTSGameLayerPositionFinder__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return this
}
fn NullRTSGameLayerPositionFinder__m_getLayerInterface_1__pO(this i64, p_geographicMapCellPosition i64) i64 {
    mut l_geographicMapCellPosition := i64(p_geographicMapCellPosition)
        mut l_layerInterface := i64(jm_getLayerInterface_1__hO__xGeographicMapCellPosition(DropCellPositionHistory__s_getInstance_0(), l_geographicMapCellPosition))
        if (jexc != 0) {
    return 0
    }
        return l_layerInterface
}

