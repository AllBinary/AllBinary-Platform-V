// jpackage org.allbinary.logic.io.file.visitor
// jclass IncludeFileExtensionsBooleanFileVisitor extends BooleanFileVisitor
__global IncludeFileExtensionsBooleanFileVisitor__sinit = i64(0)
fn IncludeFileExtensionsBooleanFileVisitor__clinit() i64 {
	if (IncludeFileExtensionsBooleanFileVisitor__sinit != 0) {
		return 0
	}
	IncludeFileExtensionsBooleanFileVisitor__sinit = 1
	BooleanFileVisitor__clinit()
	return 0
}
fn IncludeFileExtensionsBooleanFileVisitor__initFields(this i64) i64 {
	return 0
}
fn IncludeFileExtensionsBooleanFileVisitor__init_1(this i64, p_filterStringBasicArrayList i64) i64 {
	mut l_filterStringBasicArrayList := i64(p_filterStringBasicArrayList)
	BooleanFileVisitor__init_1(this, l_filterStringBasicArrayList)
	if (jexc != 0) {
		return 0
	}
	IncludeFileExtensionsBooleanFileVisitor__initFields(this)
	return 0
}
fn IncludeFileExtensionsBooleanFileVisitor__new_1(p_filterStringBasicArrayList i64) i64 {
	IncludeFileExtensionsBooleanFileVisitor__clinit()
	this := i64(jnew(jcid_IncludeFileExtensionsBooleanFileVisitor, jsize_IncludeFileExtensionsBooleanFileVisitor))
	IncludeFileExtensionsBooleanFileVisitor__init_1(this, p_filterStringBasicArrayList)
	if (jexc != 0) {
		return 0
	}
	return this
}
fn IncludeFileExtensionsBooleanFileVisitor__m_visit_1__pO(this i64, p_file i64) i64 {
	mut l_file := i64(p_file)
	if jt(jb((jm_size_0(jm_getFilterStringBasicArrayList_0(this)) == 0))) {
		return 0
	}
	return BooleanFileVisitor__m_visit_1__hO(this, l_file)
}
fn IncludeFileExtensionsBooleanFileVisitor__m_visit_2__pOS(this i64, p_file i64, p_fileNameString i64) i64 {
	mut l_file := i64(p_file)
	mut l_fileNameString := i64(p_fileNameString)
	mut l_fileNameAndExtension := i64(jm_getPath_0(l_file))
	if (jexc != 0) {
		return 0
	}
	if jt(jb((jm_length_0(l_fileNameAndExtension) > jm_length_0(l_fileNameString)))) {
		mut l_startIndex := i64(ji((jm_length_0(l_fileNameAndExtension) - jm_length_0(l_fileNameString))))
		if (jexc != 0) {
			return 0
		}
		mut l_fileName := i64(jm_substring_1__hI(l_fileNameAndExtension, l_startIndex))
		if (jexc != 0) {
			return 0
		}
		if jt(jb((jm_compareTo_1__hS(l_fileName, l_fileNameString) == 0))) {
			return 1
		}
	}
	return 0
}

