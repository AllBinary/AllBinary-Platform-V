// Generated Code Do Not Modify
// jpackage org.allbinary.graphics.font

// jclass FontDebugBase extends Object
// jfield FontDebugBase SET_FONT
__global FontDebugBase__sinit = i64(0)
__global FontDebugBase__sv_instanceBase = i64(0)
fn FontDebugBase__sget_instanceBase() i64 {
    FontDebugBase__clinit()
    return FontDebugBase__sv_instanceBase
}
fn FontDebugBase__sset_instanceBase(v i64) i64 {
    FontDebugBase__clinit()
    FontDebugBase__sv_instanceBase = v
    return v
}
fn FontDebugBase__clinit() i64 {
    if (FontDebugBase__sinit != 0) {
        return 0
    }
    FontDebugBase__sinit = 1
    Object__clinit()
    FontDebugBase__sv_instanceBase = FontDebugBase__new_0()
    return 0
}
fn FontDebugBase__initFields(this i64) i64 {
    FontDebugBase__uset_SET_FONT(this, jr_str('setFont'))
    if (jexc != 0) {
        return 0
    }
    return 0
}
fn FontDebugBase__init_0(this i64) i64 {
    Object__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return FontDebugBase__initFields(this)
}
fn FontDebugBase__new_0() i64 {
    FontDebugBase__clinit()
    this := i64(jnew(jcid_FontDebugBase, jsize_FontDebugBase))
    FontDebugBase__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return this
}
fn FontDebugBase__s_getInstance_0() i64 {
    FontDebugBase__clinit()
        return FontDebugBase__sget_instanceBase()
}
fn FontDebugBase__m_debugMetrics_4__pODOO(this i64, p_currentFont i64, p_convertedTextSize i64, p_displayMetrics i64, p_stringBuffer i64) i64 {
    mut l_currentFont := i64(p_currentFont)
    mut l_convertedTextSize := i64(p_convertedTextSize)
    mut l_displayMetrics := i64(p_displayMetrics)
    mut l_stringBuffer := i64(p_stringBuffer)
    return 0
}
fn FontDebugBase__m_debugDpi_2__pIO(this i64, p_densityDpi i64, p_stringBuffer i64) i64 {
    mut l_densityDpi := i64(p_densityDpi)
    mut l_stringBuffer := i64(p_stringBuffer)
    return 0
}
fn FontDebugBase__m_debugDimension_4__pODIO(this i64, p_currentFont i64, p_convertedTextSize i64, p_longestDimensionTotalPixels i64, p_stringBuffer i64) i64 {
    mut l_currentFont := i64(p_currentFont)
    mut l_convertedTextSize := i64(p_convertedTextSize)
    mut l_longestDimensionTotalPixels := i64(p_longestDimensionTotalPixels)
    mut l_stringBuffer := i64(p_stringBuffer)
    return 0
}

