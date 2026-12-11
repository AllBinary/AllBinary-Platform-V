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
// jpackage org.allbinary.game.combat.destroy

// jclass DestroyableBaseBehavior extends Object implements DestroyableInterface
__global DestroyableBaseBehavior__sinit = i64(0)
__global DestroyableBaseBehavior__sv_instance = i64(0)
fn DestroyableBaseBehavior__sget_instance() i64 {
    DestroyableBaseBehavior__clinit()
    return DestroyableBaseBehavior__sv_instance
}
fn DestroyableBaseBehavior__sset_instance(v i64) i64 {
    DestroyableBaseBehavior__clinit()
    DestroyableBaseBehavior__sv_instance = v
    return v
}
fn DestroyableBaseBehavior__clinit() i64 {
    if (DestroyableBaseBehavior__sinit != 0) {
        return 0
    }
    DestroyableBaseBehavior__sinit = 1
    Object__clinit()
    DestroyableBaseBehavior__sv_instance = DestroyableBaseBehavior__new_0()
    return 0
}
fn DestroyableBaseBehavior__initFields(this i64) i64 {
    return 0
}
fn DestroyableBaseBehavior__init_0(this i64) i64 {
    Object__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return DestroyableBaseBehavior__initFields(this)
}
fn DestroyableBaseBehavior__new_0() i64 {
    DestroyableBaseBehavior__clinit()
    this := i64(jnew(jcid_DestroyableBaseBehavior, jsize_DestroyableBaseBehavior))
    DestroyableBaseBehavior__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return this
}
fn DestroyableBaseBehavior__s_getInstance_0() i64 {
    DestroyableBaseBehavior__clinit()
        return DestroyableBaseBehavior__sget_instance()
}
fn DestroyableBaseBehavior__m_getName_0(this i64) i64 {
        return jm_getName_0(Object__m_getClass_0(this))
}
fn DestroyableBaseBehavior__m_isDestroyed_0(this i64) i64 {
        jthrow(Exception__new_1(jgetf_NOT_IMPLEMENTED(CommonStrings__s_getInstance_0())))
        if (jexc != 0) {
    return 0
    }
    return 0
}
fn DestroyableBaseBehavior__m_setDestroyed_1__pZ(this i64, p_destroyed i64) i64 {
    mut l_destroyed := i64(p_destroyed)
    return 0
}

