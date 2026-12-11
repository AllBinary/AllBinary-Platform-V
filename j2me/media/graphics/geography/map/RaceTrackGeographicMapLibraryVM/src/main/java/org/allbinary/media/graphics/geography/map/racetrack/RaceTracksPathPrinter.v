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
// jpackage org.allbinary.media.graphics.geography.map.racetrack

// jclass RaceTracksPathPrinter extends Object
__global RaceTracksPathPrinter__sinit = i64(0)
fn RaceTracksPathPrinter__clinit() i64 {
    if (RaceTracksPathPrinter__sinit != 0) {
        return 0
    }
    RaceTracksPathPrinter__sinit = 1
    Object__clinit()
    return 0
}
fn RaceTracksPathPrinter__initFields(this i64) i64 {
    return 0
}
fn RaceTracksPathPrinter__init_0(this i64) i64 {
    Object__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return RaceTracksPathPrinter__initFields(this)
}
fn RaceTracksPathPrinter__new_0() i64 {
    RaceTracksPathPrinter__clinit()
    this := i64(jnew(jcid_RaceTracksPathPrinter, jsize_RaceTracksPathPrinter))
    RaceTracksPathPrinter__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return this
}
fn RaceTracksPathPrinter__m_printPath_1__pO(this i64, p_list i64) i64 {
    mut l_list := i64(p_list)
        mut l_size := i64(jm_size_0(l_list))
        if (jexc != 0) {
    return 0
    }
        {
            mut l_index := i64(0)
            mut jfirst_N67053 := true
            for {
                if (!jfirst_N67053) {
                    l_index = ji(l_index + 1)
                }
                jfirst_N67053 = false
                if (!jt(jb(l_index < l_size))) {
                    break
                }
            mut l_anyType := i64(jm_get_1__hI(l_list, l_index))
            if (jexc != 0) {
    break
    }
            PreLogUtil__s_put_3__hSOS(jm_toString_0(jm_append_1__hS(jm_append_1__hS(jm_append_1__hS(StringMaker__new_0(), jr_str('pathList.add(cellPositionFactory.getInstance')), jm_toString_0(l_anyType)), jr_str(');'))), this, jr_str('printPath'))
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
fn RaceTracksPathPrinter__m_printPaths_1__pO(this i64, p_list i64) i64 {
    mut l_list := i64(p_list)
        mut l_size := i64(jm_size_0(l_list))
        if (jexc != 0) {
    return 0
    }
        {
            mut l_index := i64(0)
            mut jfirst_N67383 := true
            for {
                if (!jfirst_N67383) {
                    l_index = ji(l_index + 1)
                }
                jfirst_N67383 = false
                if (!jt(jb(l_index < l_size))) {
                    break
                }
            jr_println(jm_toString_0(jm_append_1__hS(jm_appendint_1__hI(jm_append_1__hS(StringMaker__new_0(), jr_str(' Path ')), l_index), jgetf_COLON_SEP(CommonLabels__s_getInstance_0()))))
            if (jexc != 0) {
    break
    }
            jm_printPath_1__hO__xBasicArrayList(this, jm_get_1__hI(l_list, l_index))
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

