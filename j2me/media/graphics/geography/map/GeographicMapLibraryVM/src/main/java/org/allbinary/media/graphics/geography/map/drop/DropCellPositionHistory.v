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
// jpackage org.allbinary.media.graphics.geography.map.drop

// jclass DropCellPositionHistory extends Object
// jfield DropCellPositionHistory cellPositionFactory positionList layerList
__global DropCellPositionHistory__sinit = i64(0)
__global DropCellPositionHistory__sv_SINGLETON = i64(0)
fn DropCellPositionHistory__sget_SINGLETON() i64 {
    DropCellPositionHistory__clinit()
    return DropCellPositionHistory__sv_SINGLETON
}
fn DropCellPositionHistory__sset_SINGLETON(v i64) i64 {
    DropCellPositionHistory__clinit()
    DropCellPositionHistory__sv_SINGLETON = v
    return v
}
fn DropCellPositionHistory__clinit() i64 {
    if (DropCellPositionHistory__sinit != 0) {
        return 0
    }
    DropCellPositionHistory__sinit = 1
    Object__clinit()
    DropCellPositionHistory__sv_SINGLETON = DropCellPositionHistory__new_0()
    return 0
}
fn DropCellPositionHistory__initFields(this i64) i64 {
    DropCellPositionHistory__uset_cellPositionFactory(this, CellPositionFactory__s_getInstance_0())
    if (jexc != 0) {
        return 0
    }
    DropCellPositionHistory__uset_positionList(this, BasicArrayListD__new_0())
    if (jexc != 0) {
        return 0
    }
    DropCellPositionHistory__uset_layerList(this, BasicArrayListD__new_0())
    if (jexc != 0) {
        return 0
    }
    return 0
}
fn DropCellPositionHistory__init_0(this i64) i64 {
    Object__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return DropCellPositionHistory__initFields(this)
}
fn DropCellPositionHistory__new_0() i64 {
    DropCellPositionHistory__clinit()
    this := i64(jnew(jcid_DropCellPositionHistory, jsize_DropCellPositionHistory))
    DropCellPositionHistory__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return this
}
fn DropCellPositionHistory__s_getInstance_0() i64 {
    DropCellPositionHistory__clinit()
        return DropCellPositionHistory__sget_SINGLETON()
}
fn DropCellPositionHistory__m_add_2__pOO(this i64, p_cellPosition i64, p_layerInterface i64) i64 {
    mut l_cellPosition := i64(p_cellPosition)
    mut l_layerInterface := i64(p_layerInterface)
        jm_add_1__hO__xCellPosition(DropCellPositionHistory__uget_positionList(this), l_cellPosition)
        if (jexc != 0) {
    return 0
    }
        jm_add_1__hO__xAllBinaryLayer(DropCellPositionHistory__uget_layerList(this), l_layerInterface)
        if (jexc != 0) {
    return 0
    }
    return 0
}
fn DropCellPositionHistory__m_addAll_2__pOO(this i64, p_list i64, p_layerInterface i64) i64 {
    mut l_list := i64(p_list)
    mut l_layerInterface := i64(p_layerInterface)
        {
            mut l_index := i64(ji(jm_size_0(l_list) - 1))
            mut jfirst_N69148 := true
            for {
                if (!jfirst_N69148) {
                    l_index = ji(l_index - 1)
                }
                jfirst_N69148 = false
                if (!jt(jb(l_index >= 0))) {
                    break
                }
            jm_add_2__hOO__xCellPosition_AllBinaryLayer(this, jm_get_1__hI(l_list, l_index), l_layerInterface)
            if (jexc != 0) {
    break
    }
            }
        }
        if (jexc != 0) {
    return 0
    }
    return 0
}
fn DropCellPositionHistory__m_remove_1__pO(this i64, p_cellPosition i64) i64 {
    mut l_cellPosition := i64(p_cellPosition)
        mut l_index := i64(jm_indexOf_1__hO__xCellPosition(DropCellPositionHistory__uget_positionList(this), l_cellPosition))
        if (jexc != 0) {
    return 0
    }
        if jt(jb(l_index >= 0)) {
            jm_removeAt_1__hI(DropCellPositionHistory__uget_positionList(this), l_index)
            if (jexc != 0) {
    return 0
    }
            jm_removeAt_1__hI(DropCellPositionHistory__uget_layerList(this), l_index)
            if (jexc != 0) {
    return 0
    }
        }
    return 0
}
fn DropCellPositionHistory__m_removeAll_1__pO(this i64, p_layerInterface i64) i64 {
    mut l_layerInterface := i64(p_layerInterface)
        mut l_index := i64(0)
        for jt(jb(l_index != (-1))) {
            l_index = jm_indexOf_1__hO__xAllBinaryLayer(DropCellPositionHistory__uget_layerList(this), l_layerInterface)
            if (jexc != 0) {
    break
    }
            if jt(jb(l_index >= 0)) {
                jm_removeAt_1__hI(DropCellPositionHistory__uget_positionList(this), l_index)
                if (jexc != 0) {
    break
    }
                jm_removeAt_1__hI(DropCellPositionHistory__uget_layerList(this), l_index)
                if (jexc != 0) {
    break
    }
            }
        }
        if (jexc != 0) {
    return 0
    }
    return 0
}
fn DropCellPositionHistory__m_clear_0(this i64) i64 {
        jm_clear_0(DropCellPositionHistory__uget_positionList(this))
        if (jexc != 0) {
    return 0
    }
        jm_clear_0(DropCellPositionHistory__uget_layerList(this))
        if (jexc != 0) {
    return 0
    }
    return 0
}
fn DropCellPositionHistory__m_isCellPositionWithDrop_1__pO(this i64, p_cellPosition i64) i64 {
    mut l_cellPosition := i64(p_cellPosition)
        return jm_contains_1__hO__xCellPosition(DropCellPositionHistory__uget_positionList(this), l_cellPosition)
}
fn DropCellPositionHistory__m_anyCellPositionWithDrop_1__pO(this i64, p_list i64) i64 {
    mut l_list := i64(p_list)
        {
            mut l_index := i64(ji(jm_size_0(l_list) - 1))
            mut jfirst_N69994 := true
            for {
                if (!jfirst_N69994) {
                    l_index = ji(l_index - 1)
                }
                jfirst_N69994 = false
                if (!jt(jb(l_index >= 0))) {
                    break
                }
            if jt(jm_isCellPositionWithDrop_1__hO__xCellPosition(this, jm_get_1__hI(l_list, l_index))) {
                return 1
            }
            }
        }
        if (jexc != 0) {
    return 0
    }
        return 0
}
fn DropCellPositionHistory__m_getCellPositionWithDrop_1__pO(this i64, p_list i64) i64 {
    mut l_list := i64(p_list)
        mut l_cellPosition := i64(0)
        {
            mut l_index := i64(ji(jm_size_0(l_list) - 1))
            mut jfirst_N70245 := true
            for {
                if (!jfirst_N70245) {
                    l_index = ji(l_index - 1)
                }
                jfirst_N70245 = false
                if (!jt(jb(l_index >= 0))) {
                    break
                }
            l_cellPosition = jm_get_1__hI(l_list, l_index)
            if (jexc != 0) {
    break
    }
            if jt(jm_isCellPositionWithDrop_1__hO__xCellPosition(this, l_cellPosition)) {
                return l_cellPosition
            }
            }
        }
        if (jexc != 0) {
    return 0
    }
        return jgetf_NONE(DropCellPositionHistory__uget_cellPositionFactory(this))
}
fn DropCellPositionHistory__m_getLayerInterface_1__pO(this i64, p_cellPosition i64) i64 {
    mut l_cellPosition := i64(p_cellPosition)
        mut l_index := i64(jm_indexOf_1__hO__xCellPosition(DropCellPositionHistory__uget_positionList(this), l_cellPosition))
        if (jexc != 0) {
    return 0
    }
        if jt(jb(l_index >= 0)) {
            return jm_get_1__hI(DropCellPositionHistory__uget_layerList(this), l_index)
        } else {
            return AllBinaryLayer__sget_NULL_ALLBINARY_LAYER()
        }
    return 0
}

