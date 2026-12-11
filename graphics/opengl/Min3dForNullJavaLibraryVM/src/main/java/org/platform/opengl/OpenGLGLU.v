// Generated Code Do Not Modify
// jpackage org.platform.opengl

// jclass OpenGLGLU extends Object
__global OpenGLGLU__sinit = i64(0)
__global OpenGLGLU__sv_instance = i64(0)
fn OpenGLGLU__sget_instance() i64 {
    OpenGLGLU__clinit()
    return OpenGLGLU__sv_instance
}
fn OpenGLGLU__sset_instance(v i64) i64 {
    OpenGLGLU__clinit()
    OpenGLGLU__sv_instance = v
    return v
}
fn OpenGLGLU__clinit() i64 {
    if (OpenGLGLU__sinit != 0) {
        return 0
    }
    OpenGLGLU__sinit = 1
    Object__clinit()
    OpenGLGLU__sv_instance = OpenGLGLU__new_0()
    return 0
}
fn OpenGLGLU__initFields(this i64) i64 {
    return 0
}
fn OpenGLGLU__init_0(this i64) i64 {
    Object__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return OpenGLGLU__initFields(this)
}
fn OpenGLGLU__new_0() i64 {
    OpenGLGLU__clinit()
    this := i64(jnew(jcid_OpenGLGLU, jsize_OpenGLGLU))
    OpenGLGLU__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return this
}
fn OpenGLGLU__s_getInstance_0() i64 {
    OpenGLGLU__clinit()
        return OpenGLGLU__sget_instance()
}
fn OpenGLGLU__m_gluLookAt_10__pODDDDDDDDD(this i64, p_gl i64, p_eyeX i64, p_eyeY i64, p_eyeZ i64, p_centerX i64, p_centerY i64, p_centerZ i64, p_upX i64, p_upY i64, p_upZ i64) i64 {
    mut l_gl := i64(p_gl)
    mut l_eyeX := i64(p_eyeX)
    mut l_eyeY := i64(p_eyeY)
    mut l_eyeZ := i64(p_eyeZ)
    mut l_centerX := i64(p_centerX)
    mut l_centerY := i64(p_centerY)
    mut l_centerZ := i64(p_centerZ)
    mut l_upX := i64(p_upX)
    mut l_upY := i64(p_upY)
    mut l_upZ := i64(p_upZ)
        jthrow(RuntimeException__new_0())
        if (jexc != 0) {
    return 0
    }
    return 0
}
fn OpenGLGLU__m_gluProject_12__pODDDAIAIAIAI(this i64, p_gl i64, p_objX i64, p_objY i64, p_objZ i64, p_model i64, p_modelOffset i64, p_project i64, p_projectOffset i64, p_view i64, p_viewOffset i64, p_win i64, p_winOffset i64) i64 {
    mut l_gl := i64(p_gl)
    mut l_objX := i64(p_objX)
    mut l_objY := i64(p_objY)
    mut l_objZ := i64(p_objZ)
    mut l_model := i64(p_model)
    mut l_modelOffset := i64(p_modelOffset)
    mut l_project := i64(p_project)
    mut l_projectOffset := i64(p_projectOffset)
    mut l_view := i64(p_view)
    mut l_viewOffset := i64(p_viewOffset)
    mut l_win := i64(p_win)
    mut l_winOffset := i64(p_winOffset)
        jthrow(RuntimeException__new_0())
        if (jexc != 0) {
    return 0
    }
    return 0
}
fn OpenGLGLU__m_gluUnProject_12__pODDDAIAIAIAI(this i64, p_gl i64, p_winX i64, p_winY i64, p_winZ i64, p_model i64, p_modelOffset i64, p_project i64, p_projectOffset i64, p_view i64, p_viewOffset i64, p_obj i64, p_objOffset i64) i64 {
    mut l_gl := i64(p_gl)
    mut l_winX := i64(p_winX)
    mut l_winY := i64(p_winY)
    mut l_winZ := i64(p_winZ)
    mut l_model := i64(p_model)
    mut l_modelOffset := i64(p_modelOffset)
    mut l_project := i64(p_project)
    mut l_projectOffset := i64(p_projectOffset)
    mut l_view := i64(p_view)
    mut l_viewOffset := i64(p_viewOffset)
    mut l_obj := i64(p_obj)
    mut l_objOffset := i64(p_objOffset)
        jthrow(RuntimeException__new_0())
        if (jexc != 0) {
    return 0
    }
    return 0
}
fn OpenGLGLU__m_glFrustumf_7__pODDDDDD(this i64, p_gl i64, p_lt i64, p_rt i64, p_btm i64, p_top i64, p_zNear i64, p_zFar i64) i64 {
    mut l_gl := i64(p_gl)
    mut l_lt := i64(p_lt)
    mut l_rt := i64(p_rt)
    mut l_btm := i64(p_btm)
    mut l_top := i64(p_top)
    mut l_zNear := i64(p_zNear)
    mut l_zFar := i64(p_zFar)
        jthrow(RuntimeException__new_0())
        if (jexc != 0) {
    return 0
    }
    return 0
}

