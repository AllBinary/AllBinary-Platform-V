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
// jpackage org.allbinary.image.opengles

// jclass OpenGLESImageDraw extends Object
__global OpenGLESImageDraw__sinit = i64(0)
__global OpenGLESImageDraw__sv_instance = i64(0)
fn OpenGLESImageDraw__sget_instance() i64 {
    OpenGLESImageDraw__clinit()
    return OpenGLESImageDraw__sv_instance
}
fn OpenGLESImageDraw__sset_instance(v i64) i64 {
    OpenGLESImageDraw__clinit()
    OpenGLESImageDraw__sv_instance = v
    return v
}
fn OpenGLESImageDraw__clinit() i64 {
    if (OpenGLESImageDraw__sinit != 0) {
        return 0
    }
    OpenGLESImageDraw__sinit = 1
    Object__clinit()
    OpenGLESImageDraw__sv_instance = OpenGLESImageDraw__new_0()
    return 0
}
fn OpenGLESImageDraw__initFields(this i64) i64 {
    return 0
}
fn OpenGLESImageDraw__init_0(this i64) i64 {
    Object__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return OpenGLESImageDraw__initFields(this)
}
fn OpenGLESImageDraw__new_0() i64 {
    OpenGLESImageDraw__clinit()
    this := i64(jnew(jcid_OpenGLESImageDraw, jsize_OpenGLESImageDraw))
    OpenGLESImageDraw__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return this
}
fn OpenGLESImageDraw__s_getInstance_0() i64 {
    OpenGLESImageDraw__clinit()
        return OpenGLESImageDraw__sget_instance()
}
fn OpenGLESImageDraw__m_drawRegion_9__pOIDDDDIII(this i64, p_gl i64, p_viewHeight i64, p_x_src i64, p_y_src i64, p_width i64, p_height i64, p_x i64, p_y i64, p_z i64) i64 {
    mut l_gl := i64(p_gl)
    mut l_viewHeight := i64(p_viewHeight)
    mut l_x_src := i64(p_x_src)
    mut l_y_src := i64(p_y_src)
    mut l_width := i64(p_width)
    mut l_height := i64(p_height)
    mut l_x := i64(p_x)
    mut l_y := i64(p_y)
    mut l_z := i64(p_z)
    return 0
}
fn OpenGLESImageDraw__m_draw_4__pOIII(this i64, p_gl i64, p_x i64, p_y i64, p_z i64) i64 {
    mut l_gl := i64(p_gl)
    mut l_x := i64(p_x)
    mut l_y := i64(p_y)
    mut l_z := i64(p_z)
    return 0
}

