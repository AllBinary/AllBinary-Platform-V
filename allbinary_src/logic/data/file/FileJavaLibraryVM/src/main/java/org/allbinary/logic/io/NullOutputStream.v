// jpackage org.allbinary.logic.io
// jclass NullOutputStream extends OutputStream
__global NullOutputStream__sinit = i64(0)
__global NullOutputStream__sv_NULL_OUTPUT_STREAM = i64(0)
fn NullOutputStream__sget_NULL_OUTPUT_STREAM() i64 {
	NullOutputStream__clinit()
	return NullOutputStream__sv_NULL_OUTPUT_STREAM
}
fn NullOutputStream__sset_NULL_OUTPUT_STREAM(v i64) i64 {
	NullOutputStream__clinit()
	NullOutputStream__sv_NULL_OUTPUT_STREAM = v
	return v
}
fn NullOutputStream__clinit() i64 {
	if (NullOutputStream__sinit != 0) {
		return 0
	}
	NullOutputStream__sinit = 1
	OutputStream__clinit()
	NullOutputStream__sv_NULL_OUTPUT_STREAM = NullOutputStream__new_0()
	return 0
}
fn NullOutputStream__initFields(this i64) i64 {
	return 0
}
fn NullOutputStream__init_0(this i64) i64 {
	OutputStream__init_0(this)
	if (jexc != 0) {
		return 0
	}
	return NullOutputStream__initFields(this)
}
fn NullOutputStream__new_0() i64 {
	NullOutputStream__clinit()
	this := i64(jnew(jcid_NullOutputStream, jsize_NullOutputStream))
	NullOutputStream__init_0(this)
	if (jexc != 0) {
		return 0
	}
	return this
}
fn NullOutputStream__m_write_1__pI(this i64, p_b i64) i64 {
	mut l_b := i64(p_b)
	return 0
}
fn NullOutputStream__m_write_3__pAII(this i64, p_b i64, p_off i64, p_len i64) i64 {
	mut l_b := i64(p_b)
	mut l_off := i64(p_off)
	mut l_len := i64(p_len)
	return 0
}
fn NullOutputStream__m_close_0(this i64) i64 {
	return 0
}

