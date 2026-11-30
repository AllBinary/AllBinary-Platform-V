// jpackage org.allbinary.logic.io.file
// jclass FileLockUtil extends Object
// jfield FileLockUtil logUtil
__global FileLockUtil__sinit = i64(0)
__global FileLockUtil__sv_instance = i64(0)
fn FileLockUtil__sget_instance() i64 {
	FileLockUtil__clinit()
	return FileLockUtil__sv_instance
}
fn FileLockUtil__sset_instance(v i64) i64 {
	FileLockUtil__clinit()
	FileLockUtil__sv_instance = v
	return v
}
fn FileLockUtil__clinit() i64 {
	if (FileLockUtil__sinit != 0) {
		return 0
	}
	FileLockUtil__sinit = 1
	Object__clinit()
	FileLockUtil__sv_instance = FileLockUtil__new_0()
	return 0
}
fn FileLockUtil__initFields(this i64) i64 {
	FileLockUtil__uset_logUtil(this, LogUtil__s_getInstance_0())
	if (jexc != 0) {
		return 0
	}
	return 0
}
fn FileLockUtil__s_getInstance_0() i64 {
	FileLockUtil__clinit()
	return FileLockUtil__sget_instance()
}
fn FileLockUtil__init_0(this i64) i64 {
	Object__init_0(this)
	if (jexc != 0) {
		return 0
	}
	FileLockUtil__initFields(this)
	return 0
}
fn FileLockUtil__new_0() i64 {
	FileLockUtil__clinit()
	this := i64(jnew(jcid_FileLockUtil, jsize_FileLockUtil))
	FileLockUtil__init_0(this)
	if (jexc != 0) {
		return 0
	}
	return this
}
fn FileLockUtil__m_getAll_2__pOZ(this i64, p_vector i64, p_isReturnOnFailure i64) i64 {
	mut l_vector := i64(p_vector)
	mut l_isReturnOnFailure := i64(p_isReturnOnFailure)
	mut l_fileLockVector := i64(BasicArrayListD__new_0())
	if (jexc != 0) {
		return 0
	}
	mut l_size := i64(jm_size_0(l_vector))
	if (jexc != 0) {
		return 0
	}
	{
		mut l_index := i64(0)
		mut jfirst_N69532 := true
		for {
			if (!jfirst_N69532) {
				l_index = ji((l_index + 1))
			}
			jfirst_N69532 = false
			if (!jt(jb((l_index < l_size)))) {
				break
			}
			mut l_file := i64(jm_get_1__hI(l_vector, l_index))
			if (jexc != 0) {
				break
			}
			mut l_fileLock := i64(jm_getLock_1__hO(this, l_file))
			if (jexc != 0) {
				break
			}
			if jt(jb((l_fileLock != 0))) {
				jm_putF_3__hSOS(FileLockUtil__uget_logUtil(this), jr_concat(jr_str('File Lock Obtained: '), jm_getAbsolutePath_0(l_file)), this, jr_str('getAll'))
				if (jexc != 0) {
					break
				}
				jm_add_1__hO(l_fileLockVector, l_fileLock)
				if (jexc != 0) {
					break
				}
			} else if jt(l_isReturnOnFailure) {
				jm_putF_3__hSOS(FileLockUtil__uget_logUtil(this), jr_concat(jr_str('Total Locks Obtained: '), jr_strOfLong(jm_size_0(l_fileLockVector))), this, jr_str('getAll'))
				if (jexc != 0) {
					break
				}
				return l_fileLockVector
			}
		}
	}
	if (jexc != 0) {
		return 0
	}
	jm_putF_3__hSOS(FileLockUtil__uget_logUtil(this), jr_concat(jr_str('Total Locks Obtained: '), jr_strOfLong(jm_size_0(l_fileLockVector))), this, jr_str('getAll'))
	if (jexc != 0) {
		return 0
	}
	return l_fileLockVector
}
fn FileLockUtil__m_getAllPossible_1__pO(this i64, p_vector i64) i64 {
	mut l_vector := i64(p_vector)
	return jm_getAll_2__hOZ(this, l_vector, 0)
}
fn FileLockUtil__m_getAllOrNone_1__pO(this i64, p_vector i64) i64 {
	mut l_vector := i64(p_vector)
	mut l_fileLockVector := i64(jm_getAll_2__hOZ(this, l_vector, 1))
	if (jexc != 0) {
		return 0
	}
	if jt(jb((jm_size_0(l_vector) != jm_size_0(l_fileLockVector)))) {
		return BasicArrayListD__new_0()
	} else {
		return l_fileLockVector
	}
	return 0
}
fn FileLockUtil__m_getLock_1__pO(this i64, p_file i64) i64 {
	mut l_file := i64(p_file)
	for {
		return jm_getLock_1__hU(this, AbFileOutputStream__s_createFromAbFileAppend_2__hOZ(l_file, 1))
	}
	if ((jexc != 0) && (jr_catch(jcid_Exception))) {
		mut l_e := i64(jexc)
		jexc = 0
		jm_put_4__hSOSU(FileLockUtil__uget_logUtil(this), jr_str('Exception returns null'), this, jr_str('getLock'), l_e)
		if (jexc != 0) {
			return 0
		}
		return 0
	}
	{
		jsave_N70358 := i64(jexc)
		jexc = 0
		if (jexc == 0) {
			jexc = jsave_N70358
		}
	}
	if (jexc != 0) {
		return 0
	}
	return 0
}
fn FileLockUtil__m_getLock_1__pO(this i64, p_fileOutputStream i64) i64 {
	mut l_fileOutputStream := i64(p_fileOutputStream)
	for {
		mut l_fileLock := i64(jm_getLock_1__hU(this, jm_getChannel_0(l_fileOutputStream)))
		if (jexc != 0) {
			break
		}
		return l_fileLock
	}
	if ((jexc != 0) && (jr_catch(jcid_Exception))) {
		mut l_e := i64(jexc)
		jexc = 0
		jm_put_4__hSOSU(FileLockUtil__uget_logUtil(this), jr_str('Exception returns null'), this, jr_str('getLock'), l_e)
		if (jexc != 0) {
			return 0
		}
		return 0
	}
	{
		jsave_N70565 := i64(jexc)
		jexc = 0
		jm_putF_3__hSOS(FileLockUtil__uget_logUtil(this), jr_str('Finally - Closing FileOutputStream'), this, jr_str('getLock'))
		if (jexc != 0) {
			return 0
		}
		jm_close_1__hO(StreamUtil__s_getInstance_0(), l_fileOutputStream)
		if (jexc != 0) {
			return 0
		}
		if (jexc == 0) {
			jexc = jsave_N70565
		}
	}
	if (jexc != 0) {
		return 0
	}
	return 0
}
fn FileLockUtil__m_getLock_1__pO(this i64, p_fileChannel i64) i64 {
	mut l_fileChannel := i64(p_fileChannel)
	for {
		mut l_fileLock := i64(jm_tryLock_0(l_fileChannel))
		if (jexc != 0) {
			break
		}
		return l_fileLock
	}
	if ((jexc != 0) && (jr_catch(jcid_Exception))) {
		mut l_e := i64(jexc)
		jexc = 0
		jm_put_4__hSOSU(FileLockUtil__uget_logUtil(this), jr_str('Exception returns null'), this, jr_str('getLock'), l_e)
		if (jexc != 0) {
			return 0
		}
		return 0
	}
	{
		jsave_N70872 := i64(jexc)
		jexc = 0
		jm_putF_3__hSOS(FileLockUtil__uget_logUtil(this), jr_str('Finally - Closing FileChannel'), this, jr_str('getLock'))
		if (jexc != 0) {
			return 0
		}
		jm_close_0(l_fileChannel)
		if (jexc != 0) {
			return 0
		}
		if (jexc == 0) {
			jexc = jsave_N70872
		}
	}
	if (jexc != 0) {
		return 0
	}
	return 0
}

