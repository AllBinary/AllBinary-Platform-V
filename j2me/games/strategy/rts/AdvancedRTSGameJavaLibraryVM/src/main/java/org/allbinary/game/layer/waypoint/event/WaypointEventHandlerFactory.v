// 
// AllBinary Open License Version 1 
// Copyright (c) 2006 AllBinary 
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
// jpackage org.allbinary.game.layer.waypoint.event

// jclass WaypointEventHandlerFactory extends Object
__global WaypointEventHandlerFactory__sinit = i64(0)
__global WaypointEventHandlerFactory__sv_eventHandlerArray = i64(0)
fn WaypointEventHandlerFactory__sget_eventHandlerArray() i64 {
    WaypointEventHandlerFactory__clinit()
    return WaypointEventHandlerFactory__sv_eventHandlerArray
}
fn WaypointEventHandlerFactory__sset_eventHandlerArray(v i64) i64 {
    WaypointEventHandlerFactory__clinit()
    WaypointEventHandlerFactory__sv_eventHandlerArray = v
    return v
}
fn WaypointEventHandlerFactory__clinit() i64 {
    if (WaypointEventHandlerFactory__sinit != 0) {
        return 0
    }
    WaypointEventHandlerFactory__sinit = 1
    Object__clinit()
    WaypointEventHandlerFactory__sv_eventHandlerArray = jr_arrayOf([i64(WaypointEventHandler__new_0()), i64(WaypointEventHandler__new_0()), i64(WaypointEventHandler__new_0()), i64(WaypointEventHandler__new_0()), i64(WaypointEventHandler__new_0()), i64(WaypointEventHandler__new_0()), i64(WaypointEventHandler__new_0()), i64(WaypointEventHandler__new_0()), i64(WaypointEventHandler__new_0()), i64(WaypointEventHandler__new_0())])
    return 0
}
fn WaypointEventHandlerFactory__initFields(this i64) i64 {
    return 0
}
fn WaypointEventHandlerFactory__init_0(this i64) i64 {
    Object__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return WaypointEventHandlerFactory__initFields(this)
}
fn WaypointEventHandlerFactory__new_0() i64 {
    WaypointEventHandlerFactory__clinit()
    this := i64(jnew(jcid_WaypointEventHandlerFactory, jsize_WaypointEventHandlerFactory))
    WaypointEventHandlerFactory__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return this
}
fn WaypointEventHandlerFactory__s_getInstance_1__pO(p_groupInterface i64) i64 {
    WaypointEventHandlerFactory__clinit()
    mut l_groupInterface := i64(p_groupInterface)
        mut l_groupId := i64(jm_getGroupId_0(l_groupInterface))
        if (jexc != 0) {
    return 0
    }
        return jr_aget(WaypointEventHandlerFactory__sget_eventHandlerArray(), l_groupId)
}
fn WaypointEventHandlerFactory__s_removeAll_0() i64 {
    WaypointEventHandlerFactory__clinit()
        {
            mut l_index := i64(ji(jr_alen(WaypointEventHandlerFactory__sget_eventHandlerArray()) - 1))
            mut jfirst_N67895 := true
            for {
                if (!jfirst_N67895) {
                    l_index = ji(l_index - 1)
                }
                jfirst_N67895 = false
                if (!jt(jb(l_index >= 0))) {
                    break
                }
            jm_removeAllListeners_0(jr_aget(WaypointEventHandlerFactory__sget_eventHandlerArray(), l_index))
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

