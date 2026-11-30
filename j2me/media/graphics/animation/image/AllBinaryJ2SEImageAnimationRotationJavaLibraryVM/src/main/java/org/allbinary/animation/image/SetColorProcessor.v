// jpackage org.allbinary.animation.image
// jclass SetColorProcessor extends ModifierBaseProcessor
__global SetColorProcessor__sinit = i64(0)
__global SetColorProcessor__sv_instanceC = i64(0)
fn SetColorProcessor__sget_instanceC() i64 {
	SetColorProcessor__clinit()
	return SetColorProcessor__sv_instanceC
}
fn SetColorProcessor__sset_instanceC(v i64) i64 {
	SetColorProcessor__clinit()
	SetColorProcessor__sv_instanceC = v
	return v
}
fn SetColorProcessor__clinit() i64 {
	if (SetColorProcessor__sinit != 0) {
		return 0
	}
	SetColorProcessor__sinit = 1
	ModifierBaseProcessor__clinit()
	SetColorProcessor__sv_instanceC = SetColorProcessor__new_0()
	return 0
}
fn SetColorProcessor__initFields(this i64) i64 {
	return 0
}
fn SetColorProcessor__init_0(this i64) i64 {
	ModifierBaseProcessor__init_0(this)
	if (jexc != 0) {
		return 0
	}
	return SetColorProcessor__initFields(this)
}
fn SetColorProcessor__new_0() i64 {
	SetColorProcessor__clinit()
	this := i64(jnew(jcid_SetColorProcessor, jsize_SetColorProcessor))
	SetColorProcessor__init_0(this)
	if (jexc != 0) {
		return 0
	}
	return this
}
fn SetColorProcessor__s_getInstance_0() i64 {
	SetColorProcessor__clinit()
	return SetColorProcessor__sget_instanceC()
}
fn SetColorProcessor__m_updateColor_5__pOOOIO(this i64, p_imageModifierUtil i64, p_originalImage i64, p_imageToShow i64, p_index i64, p_basicColor i64) i64 {
	mut l_imageModifierUtil := i64(p_imageModifierUtil)
	mut l_originalImage := i64(p_originalImage)
	mut l_imageToShow := i64(p_imageToShow)
	mut l_index := i64(p_index)
	mut l_basicColor := i64(p_basicColor)
	jm_setColor_4__hOOIO(l_imageModifierUtil, l_originalImage, l_imageToShow, l_index, l_basicColor)
	if (jexc != 0) {
		return 0
	}
	return 0
}

