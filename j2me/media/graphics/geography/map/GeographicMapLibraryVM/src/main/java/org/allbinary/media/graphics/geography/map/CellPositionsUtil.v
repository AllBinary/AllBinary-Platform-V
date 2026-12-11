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
// jpackage org.allbinary.media.graphics.geography.map

// jclass CellPositionsUtil extends Object
// jfield CellPositionsUtil reusableSingleThreadedSurroundingList surroundArray
__global CellPositionsUtil__sinit = i64(0)
__global CellPositionsUtil__sv_instance = i64(0)
fn CellPositionsUtil__sget_instance() i64 {
    CellPositionsUtil__clinit()
    return CellPositionsUtil__sv_instance
}
fn CellPositionsUtil__sset_instance(v i64) i64 {
    CellPositionsUtil__clinit()
    CellPositionsUtil__sv_instance = v
    return v
}
fn CellPositionsUtil__clinit() i64 {
    if (CellPositionsUtil__sinit != 0) {
        return 0
    }
    CellPositionsUtil__sinit = 1
    Object__clinit()
    CellPositionsUtil__sv_instance = CellPositionsUtil__new_0()
    return 0
}
fn CellPositionsUtil__initFields(this i64) i64 {
    CellPositionsUtil__uset_reusableSingleThreadedSurroundingList(this, BasicArrayListS__new_1(8))
    if (jexc != 0) {
        return 0
    }
    CellPositionsUtil__uset_surroundArray(this, jr_arrayOf([i64(jr_arrayOf([i64((-1)), i64((-1))])), i64(jr_arrayOf([i64(0), i64((-1))])), i64(jr_arrayOf([i64(1), i64((-1))])), i64(jr_arrayOf([i64((-1)), i64(1)])), i64(jr_arrayOf([i64(0), i64(1)])), i64(jr_arrayOf([i64(1), i64(1)])), i64(jr_arrayOf([i64(1), i64(0)])), i64(jr_arrayOf([i64((-1)), i64(0)]))]))
    if (jexc != 0) {
        return 0
    }
    return 0
}
fn CellPositionsUtil__init_0(this i64) i64 {
    Object__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return CellPositionsUtil__initFields(this)
}
fn CellPositionsUtil__new_0() i64 {
    CellPositionsUtil__clinit()
    this := i64(jnew(jcid_CellPositionsUtil, jsize_CellPositionsUtil))
    CellPositionsUtil__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return this
}
fn CellPositionsUtil__s_getInstance_0() i64 {
    CellPositionsUtil__clinit()
        return CellPositionsUtil__sget_instance()
}
fn CellPositionsUtil__m_getAll_5__pOOIIO(this i64, p_geographicMapInterface i64, p_topRightGeographicMapCellPosition i64, p_columns i64, p_rows i64, p_reusableList i64) i64 {
    mut l_geographicMapInterface := i64(p_geographicMapInterface)
    mut l_topRightGeographicMapCellPosition := i64(p_topRightGeographicMapCellPosition)
    mut l_columns := i64(p_columns)
    mut l_rows := i64(p_rows)
    mut l_reusableList := i64(p_reusableList)
        jm_clear_0(l_reusableList)
        if (jexc != 0) {
    return 0
    }
        mut l_geographicMapCellPositionFactory := i64(jm_getGeographicMapCellPositionFactory_0(l_geographicMapInterface))
        if (jexc != 0) {
    return 0
    }
        mut l_lastColumn := i64(ji(jm_getColumn_0(l_topRightGeographicMapCellPosition) + l_columns))
        if (jexc != 0) {
    return 0
    }
        mut l_lastRow := i64(ji(jm_getRow_0(l_topRightGeographicMapCellPosition) + l_rows))
        if (jexc != 0) {
    return 0
    }
        if jt(jb(jt((jb(jt(jb(l_columns > 1)) && jt(jb(l_lastColumn > jm_getColumns_0(jm_getAllBinaryTiledLayer_0(l_geographicMapInterface))))))) || jt((jb(jt(jb(l_rows > 1)) && jt(jb(l_lastRow > jm_getRows_0(jm_getAllBinaryTiledLayer_0(l_geographicMapInterface))))))))) {
            return l_reusableList
        }
        {
            mut l_rowIndex := i64(0)
            mut jfirst_N69417 := true
            for {
                if (!jfirst_N69417) {
                    l_rowIndex = ji(l_rowIndex + 1)
                }
                jfirst_N69417 = false
                if (!jt(jb(l_rowIndex < l_rows))) {
                    break
                }
            {
                mut l_columnIndex := i64(0)
                mut jfirst_N69425 := true
                for {
                    if (!jfirst_N69425) {
                        l_columnIndex = ji(l_columnIndex + 1)
                    }
                    jfirst_N69425 = false
                    if (!jt(jb(l_columnIndex < l_columns))) {
                        break
                    }
                mut l_geographicMapCellPosition := i64(jm_getAt_2__hII(l_geographicMapCellPositionFactory, ji(jm_getColumn_0(l_topRightGeographicMapCellPosition) + l_columnIndex), ji(jm_getRow_0(l_topRightGeographicMapCellPosition) + l_rowIndex)))
                if (jexc != 0) {
    break
    }
                jm_add_1__hO__xGeographicMapCellPosition(l_reusableList, l_geographicMapCellPosition)
                if (jexc != 0) {
    break
    }
                }
            }
            if (jexc != 0) {
    break
    }
            }
        }
        if (jexc != 0) {
    return 0
    }
        return l_reusableList
}
fn CellPositionsUtil__m_getAllSurrounding_3__pOOO(this i64, p_geographicMapInterface i64, p_occupyList i64, p_reusableList i64) i64 {
    mut l_geographicMapInterface := i64(p_geographicMapInterface)
    mut l_occupyList := i64(p_occupyList)
    mut l_reusableList := i64(p_reusableList)
        jm_clear_0(l_reusableList)
        if (jexc != 0) {
    return 0
    }
        {
            mut l_index := i64(ji(jm_size_0(l_occupyList) - 1))
            mut jfirst_N69957 := true
            for {
                if (!jfirst_N69957) {
                    l_index = ji(l_index - 1)
                }
                jfirst_N69957 = false
                if (!jt(jb(l_index >= 0))) {
                    break
                }
            mut l_layerGeographicMapCellPosition := i64(jm_get_1__hI(l_occupyList, l_index))
            if (jexc != 0) {
    break
    }
            mut l_surroundingGeographicMapCellPositionList := i64(jm_getAllSurroundingAt_3__hOOO(this, l_geographicMapInterface, l_layerGeographicMapCellPosition, CellPositionsUtil__uget_reusableSingleThreadedSurroundingList(this)))
            if (jexc != 0) {
    break
    }
            {
                mut l_index2 := i64(ji(jm_size_0(l_surroundingGeographicMapCellPositionList) - 1))
                mut jfirst_N70113 := true
                for {
                    if (!jfirst_N70113) {
                        l_index2 = ji(l_index2 - 1)
                    }
                    jfirst_N70113 = false
                    if (!jt(jb(l_index2 >= 0))) {
                        break
                    }
                mut l_geographicMapCellPosition := i64(jm_get_1__hI(l_surroundingGeographicMapCellPositionList, l_index2))
                if (jexc != 0) {
    break
    }
                if jt(jb(jt(jnot(jm_contains_1__hO__xGeographicMapCellPosition(l_reusableList, l_geographicMapCellPosition))) && jt(jnot(jm_contains_1__hO__xGeographicMapCellPosition(l_occupyList, l_geographicMapCellPosition))))) {
                    jm_add_1__hO__xGeographicMapCellPosition(l_reusableList, l_geographicMapCellPosition)
                    if (jexc != 0) {
    break
    }
                }
                }
            }
            if (jexc != 0) {
    break
    }
            }
        }
        if (jexc != 0) {
    return 0
    }
        return l_reusableList
}
fn CellPositionsUtil__m_getAllSurroundingAt_3__pOOO(this i64, p_geographicMapInterface i64, p_layerGeographicMapCellPosition i64, p_reusableSurroundingList i64) i64 {
    mut l_geographicMapInterface := i64(p_geographicMapInterface)
    mut l_layerGeographicMapCellPosition := i64(p_layerGeographicMapCellPosition)
    mut l_reusableSurroundingList := i64(p_reusableSurroundingList)
        jm_clear_0(l_reusableSurroundingList)
        if (jexc != 0) {
    return 0
    }
        mut l_geographicMapCellPositionFactory := i64(jm_getGeographicMapCellPositionFactory_0(l_geographicMapInterface))
        if (jexc != 0) {
    return 0
    }
        mut l_tiledLayer := i64(jm_getAllBinaryTiledLayer_0(l_geographicMapInterface))
        if (jexc != 0) {
    return 0
    }
        mut l_row := i64(0)
        mut l_column := i64(0)
        {
            mut l_index := i64(0)
            mut jfirst_N70967 := true
            for {
                if (!jfirst_N70967) {
                    l_index = ji(l_index + 1)
                }
                jfirst_N70967 = false
                if (!jt(jb(l_index < 8))) {
                    break
                }
            l_column = ji(jm_getColumn_0(l_layerGeographicMapCellPosition) + jr_aget(jr_aget(CellPositionsUtil__uget_surroundArray(this), l_index), 0))
            if (jexc != 0) {
    break
    }
            l_row = ji(jm_getRow_0(l_layerGeographicMapCellPosition) + jr_aget(jr_aget(CellPositionsUtil__uget_surroundArray(this), l_index), 1))
            if (jexc != 0) {
    break
    }
            if jt(jm_isOnTileLayer_2__hII(l_tiledLayer, l_column, l_row)) {
                mut l_geographicMapCellPosition := i64(jm_getAt_2__hII(l_geographicMapCellPositionFactory, l_column, l_row))
                if (jexc != 0) {
    break
    }
                jm_add_1__hO__xGeographicMapCellPosition(l_reusableSurroundingList, l_geographicMapCellPosition)
                if (jexc != 0) {
    break
    }
            }
            }
        }
        if (jexc != 0) {
    return 0
    }
        return l_reusableSurroundingList
}

