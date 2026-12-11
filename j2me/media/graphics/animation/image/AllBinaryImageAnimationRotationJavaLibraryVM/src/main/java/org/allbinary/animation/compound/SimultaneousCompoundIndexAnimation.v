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
// jpackage org.allbinary.animation.compound

// jclass SimultaneousCompoundIndexAnimation extends IndexedAnimation
// jfield SimultaneousCompoundIndexAnimation animationInterfaceArray
__global SimultaneousCompoundIndexAnimation__sinit = i64(0)
fn SimultaneousCompoundIndexAnimation__clinit() i64 {
    if (SimultaneousCompoundIndexAnimation__sinit != 0) {
        return 0
    }
    SimultaneousCompoundIndexAnimation__sinit = 1
    IndexedAnimation__clinit()
    return 0
}
fn SimultaneousCompoundIndexAnimation__initFields(this i64) i64 {
    return 0
}
fn SimultaneousCompoundIndexAnimation__init_2(this i64, p_animationInterfaceArray i64, p_animationBehavior i64) i64 {
    mut l_animationInterfaceArray := i64(p_animationInterfaceArray)
    mut l_animationBehavior := i64(p_animationBehavior)
        IndexedAnimation__init_1(this, l_animationBehavior)
        if (jexc != 0) {
    return 0
    }
        SimultaneousCompoundIndexAnimation__initFields(this)
        SimultaneousCompoundIndexAnimation__uset_animationInterfaceArray(this, l_animationInterfaceArray)
    return 0
}
fn SimultaneousCompoundIndexAnimation__new_2(p_animationInterfaceArray i64, p_animationBehavior i64) i64 {
    SimultaneousCompoundIndexAnimation__clinit()
    this := i64(jnew(jcid_SimultaneousCompoundIndexAnimation, jsize_SimultaneousCompoundIndexAnimation))
    SimultaneousCompoundIndexAnimation__init_2(this, p_animationInterfaceArray, p_animationBehavior)
    if (jexc != 0) {
        return 0
    }
    return this
}
fn SimultaneousCompoundIndexAnimation__m_setFrame_1__pI(this i64, p_frameIndex i64) i64 {
    mut l_frameIndex := i64(p_frameIndex)
        {
            mut l_index := i64(jr_alen(SimultaneousCompoundIndexAnimation__uget_animationInterfaceArray(this)))
            mut jfirst_N68148 := true
            for {
                jfirst_N68148 = false
                if (!jt(jb(jr_predec(&l_index) >= 0))) {
                    break
                }
            jm_setFrame_1__hI(jr_aget(SimultaneousCompoundIndexAnimation__uget_animationInterfaceArray(this), l_index), l_frameIndex)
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
fn SimultaneousCompoundIndexAnimation__m_getFrame_0(this i64) i64 {
        return jm_getFrame_0(jr_aget(SimultaneousCompoundIndexAnimation__uget_animationInterfaceArray(this), 0))
}
fn SimultaneousCompoundIndexAnimation__m_getAnimationSize_0(this i64) i64 {
        return jm_getAnimationSize_0(jr_aget(SimultaneousCompoundIndexAnimation__uget_animationInterfaceArray(this), 0))
}
fn SimultaneousCompoundIndexAnimation__m_getSize_0(this i64) i64 {
        return jm_getSize_0(jr_aget(SimultaneousCompoundIndexAnimation__uget_animationInterfaceArray(this), 0))
}
fn SimultaneousCompoundIndexAnimation__m_previousFrame_0(this i64) i64 {
        {
            mut l_index := i64(jr_alen(SimultaneousCompoundIndexAnimation__uget_animationInterfaceArray(this)))
            mut jfirst_N68542 := true
            for {
                jfirst_N68542 = false
                if (!jt(jb(jr_predec(&l_index) >= 0))) {
                    break
                }
            jm_previousFrame_0(jr_aget(SimultaneousCompoundIndexAnimation__uget_animationInterfaceArray(this), l_index))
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
fn SimultaneousCompoundIndexAnimation__m_nextFrame_0(this i64) i64 {
        {
            mut l_index := i64(jr_alen(SimultaneousCompoundIndexAnimation__uget_animationInterfaceArray(this)))
            mut jfirst_N68687 := true
            for {
                jfirst_N68687 = false
                if (!jt(jb(jr_predec(&l_index) >= 0))) {
                    break
                }
            jm_nextFrame_0(jr_aget(SimultaneousCompoundIndexAnimation__uget_animationInterfaceArray(this), l_index))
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
fn SimultaneousCompoundIndexAnimation__m_setSequence_1__pA(this i64, p_sequence i64) i64 {
    mut l_sequence := i64(p_sequence)
    return 0
}
fn SimultaneousCompoundIndexAnimation__m_getSequence_0(this i64) i64 {
        return PrimitiveIntUtil__s_getArrayInstance_0()
}
fn SimultaneousCompoundIndexAnimation__m_paintXY_3__pOII(this i64, p_graphics i64, p_x i64, p_y i64) i64 {
    mut l_graphics := i64(p_graphics)
    mut l_x := i64(p_x)
    mut l_y := i64(p_y)
        {
            mut l_index := i64(jr_alen(SimultaneousCompoundIndexAnimation__uget_animationInterfaceArray(this)))
            mut jfirst_N68965 := true
            for {
                jfirst_N68965 = false
                if (!jt(jb(jr_predec(&l_index) >= 0))) {
                    break
                }
            jm_paintXY_3__hOII__xGraphics_int_int(jr_aget(SimultaneousCompoundIndexAnimation__uget_animationInterfaceArray(this), l_index), l_graphics, l_x, l_y)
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
fn SimultaneousCompoundIndexAnimation__m_paintThreedXYZ_4__pOIII(this i64, p_graphics i64, p_x i64, p_y i64, p_z i64) i64 {
    mut l_graphics := i64(p_graphics)
    mut l_x := i64(p_x)
    mut l_y := i64(p_y)
    mut l_z := i64(p_z)
        {
            mut l_index := i64(jr_alen(SimultaneousCompoundIndexAnimation__uget_animationInterfaceArray(this)))
            mut jfirst_N69204 := true
            for {
                jfirst_N69204 = false
                if (!jt(jb(jr_predec(&l_index) >= 0))) {
                    break
                }
            jm_paintThreedXYZ_4__hOIII__xGraphics_int_int_int(jr_aget(SimultaneousCompoundIndexAnimation__uget_animationInterfaceArray(this), l_index), l_graphics, l_x, l_y, l_z)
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
fn SimultaneousCompoundIndexAnimation__m_set_1__pO(this i64, p_gl i64) i64 {
    mut l_gl := i64(p_gl)
        {
            mut l_index := i64(jr_alen(SimultaneousCompoundIndexAnimation__uget_animationInterfaceArray(this)))
            mut jfirst_N69471 := true
            for {
                jfirst_N69471 = false
                if (!jt(jb(jr_predec(&l_index) >= 0))) {
                    break
                }
            jm_set_1__hO__xGL(jr_aget(SimultaneousCompoundIndexAnimation__uget_animationInterfaceArray(this), l_index), l_gl)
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
fn SimultaneousCompoundIndexAnimation__m_getAnimationInterfaceArray_0(this i64) i64 {
        return SimultaneousCompoundIndexAnimation__uget_animationInterfaceArray(this)
}
fn SimultaneousCompoundIndexAnimation__m_setAnimationInterfaceArray_1__pA(this i64, p_animationInterfaceArray i64) i64 {
    mut l_animationInterfaceArray := i64(p_animationInterfaceArray)
        SimultaneousCompoundIndexAnimation__uset_animationInterfaceArray(this, l_animationInterfaceArray)
    return 0
}

