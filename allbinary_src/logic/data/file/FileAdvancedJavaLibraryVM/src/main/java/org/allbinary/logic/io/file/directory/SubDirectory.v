// jpackage org.allbinary.logic.io.file.directory
// jclass SubDirectory extends Object
// jfield SubDirectory directory
__global SubDirectory__sinit = i64(0)
__global SubDirectory__sv_instance = i64(0)
fn SubDirectory__sget_instance() i64 {
	SubDirectory__clinit()
	return SubDirectory__sv_instance
}
fn SubDirectory__sset_instance(v i64) i64 {
	SubDirectory__clinit()
	SubDirectory__sv_instance = v
	return v
}
fn SubDirectory__clinit() i64 {
	if (SubDirectory__sinit != 0) {
		return 0
	}
	SubDirectory__sinit = 1
	Object__clinit()
	SubDirectory__sv_instance = SubDirectory__new_0()
	return 0
}
fn SubDirectory__initFields(this i64) i64 {
	SubDirectory__uset_directory(this, Directory__s_getInstance_0())
	if (jexc != 0) {
		return 0
	}
	return 0
}
fn SubDirectory__s_getInstance_0() i64 {
	SubDirectory__clinit()
	return SubDirectory__sget_instance()
}
fn SubDirectory__init_0(this i64) i64 {
	Object__init_0(this)
	if (jexc != 0) {
		return 0
	}
	SubDirectory__initFields(this)
	return 0
}
fn SubDirectory__new_0() i64 {
	SubDirectory__clinit()
	this := i64(jnew(jcid_SubDirectory, jsize_SubDirectory))
	SubDirectory__init_0(this)
	if (jexc != 0) {
		return 0
	}
	return this
}
fn SubDirectory__m_search_2__pOO(this i64, p_fileFilter i64, p_file i64) i64 {
	mut l_fileFilter := i64(p_fileFilter)
	mut l_file := i64(p_file)
	return jm_search_3__hOOZ(SubDirectory__uget_directory(this), l_fileFilter, l_file, 1)
}
fn SubDirectory__m_search_1__pO(this i64, p_file i64) i64 {
	mut l_file := i64(p_file)
	return jm_search_2__hOZ(SubDirectory__uget_directory(this), l_file, 1)
}
fn SubDirectory__m_search_2__pSO(this i64, p_searchValue i64, p_file i64) i64 {
	mut l_searchValue := i64(p_searchValue)
	mut l_file := i64(p_file)
	return jm_search_3__hSOZ(SubDirectory__uget_directory(this), l_searchValue, l_file, 1)
}
fn SubDirectory__m_search_2__pIO(this i64, p_level i64, p_file i64) i64 {
	mut l_level := i64(p_level)
	mut l_file := i64(p_file)
	return jm_search_3__hIOZ(SubDirectory__uget_directory(this), l_level, l_file, 1)
}
fn SubDirectory__s_toString_1__pO(p_files i64) i64 {
	SubDirectory__clinit()
	mut l_files := i64(p_files)
	mut l_stringBuffer := i64(StringMaker__new_0())
	if (jexc != 0) {
		return 0
	}
	mut l_NEW_LINE := i64(jgetf_NEW_LINE(CommonSeps__s_getInstance_0()))
	if (jexc != 0) {
		return 0
	}
	mut l_size := i64(jm_size_0(l_files))
	if (jexc != 0) {
		return 0
	}
	{
		mut l_index := i64(0)
		mut jfirst_N68567 := true
		for {
			if (!jfirst_N68567) {
				l_index = ji((l_index + 1))
			}
			jfirst_N68567 = false
			if (!jt(jb((l_index < l_size)))) {
				break
			}
			mut l_file := i64(jm_get_1__hI(l_files, l_index))
			if (jexc != 0) {
				break
			}
			jm_append_1__hS(l_stringBuffer, jm_getPath_0(l_file))
			if (jexc != 0) {
				break
			}
			jm_append_1__hS(l_stringBuffer, l_NEW_LINE)
			if (jexc != 0) {
				break
			}
		}
	}
	if (jexc != 0) {
		return 0
	}
	return jm_toString_0(l_stringBuffer)
}

