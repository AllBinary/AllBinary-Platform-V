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
// jpackage org.allbinary.layer

// jclass LayerManagerLoggingBase extends Object
__global LayerManagerLoggingBase__sinit = i64(0)
fn LayerManagerLoggingBase__clinit() i64 {
    if (LayerManagerLoggingBase__sinit != 0) {
        return 0
    }
    LayerManagerLoggingBase__sinit = 1
    Object__clinit()
    return 0
}
fn LayerManagerLoggingBase__initFields(this i64) i64 {
    return 0
}
fn LayerManagerLoggingBase__init_0(this i64) i64 {
    Object__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return LayerManagerLoggingBase__initFields(this)
}
fn LayerManagerLoggingBase__new_0() i64 {
    LayerManagerLoggingBase__clinit()
    this := i64(jnew(jcid_LayerManagerLoggingBase, jsize_LayerManagerLoggingBase))
    LayerManagerLoggingBase__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return this
}
fn LayerManagerLoggingBase__m_append_1__pO(this i64, p_layerInterface i64) i64 {
    mut l_layerInterface := i64(p_layerInterface)
    return 0
}
fn LayerManagerLoggingBase__m_appendAt_2__pOI(this i64, p_layerInterface i64, p_index i64) i64 {
    mut l_layerInterface := i64(p_layerInterface)
    mut l_index := i64(p_index)
    return 0
}
fn LayerManagerLoggingBase__m_remove_1__pO(this i64, p_layerInterface i64) i64 {
    mut l_layerInterface := i64(p_layerInterface)
    return 0
}
fn LayerManagerLoggingBase__m_removeResult_3__pOOZ(this i64, p_layerManager i64, p_layerInterface i64, p_result i64) i64 {
    mut l_layerManager := i64(p_layerManager)
    mut l_layerInterface := i64(p_layerInterface)
    mut l_result := i64(p_result)
    return 0
}
fn LayerManagerLoggingBase__m_clear_0(this i64) i64 {
    return 0
}

