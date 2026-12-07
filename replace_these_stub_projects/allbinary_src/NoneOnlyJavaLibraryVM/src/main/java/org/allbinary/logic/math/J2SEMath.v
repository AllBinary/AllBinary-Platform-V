// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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
// jpackage org.allbinary.logic.math

// jclass J2SEMath extends Object
__global J2SEMath__sinit = i64(0)
__global J2SEMath__sv_instance = i64(0)
fn J2SEMath__sget_instance() i64 {
    J2SEMath__clinit()
    return J2SEMath__sv_instance
}
fn J2SEMath__sset_instance(v i64) i64 {
    J2SEMath__clinit()
    J2SEMath__sv_instance = v
    return v
}
fn J2SEMath__clinit() i64 {
    if (J2SEMath__sinit != 0) {
        return 0
    }
    J2SEMath__sinit = 1
    Object__clinit()
    J2SEMath__sv_instance = J2SEMath__new_0()
    return 0
}
fn J2SEMath__initFields(this i64) i64 {
    return 0
}
fn J2SEMath__init_0(this i64) i64 {
    Object__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return J2SEMath__initFields(this)
}
fn J2SEMath__new_0() i64 {
    J2SEMath__clinit()
    this := i64(jnew(jcid_J2SEMath, jsize_J2SEMath))
    J2SEMath__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return this
}
fn J2SEMath__s_getInstance_0() i64 {
    J2SEMath__clinit()
        return J2SEMath__sget_instance()
}
fn J2SEMath__m_round_1__pD(this i64, p_value i64) i64 {
    mut l_value := i64(p_value)
        return Math__s_roundFloat_1(l_value)
}
fn J2SEMath__m_abs_1__pD(this i64, p_value i64) i64 {
    mut l_value := i64(p_value)
        return (if jt((jb(jf(l_value) < jf(jd(0.0))))) { i64(jd(0.0 - jf(l_value))) } else { i64(l_value) })
}
fn J2SEMath__m_absdouble_1__pD(this i64, p_value i64) i64 {
    mut l_value := i64(p_value)
        return (if jt((jb(jf(l_value) < jf(jd(0.0))))) { i64(jd(0.0 - jf(l_value))) } else { i64(l_value) })
}

