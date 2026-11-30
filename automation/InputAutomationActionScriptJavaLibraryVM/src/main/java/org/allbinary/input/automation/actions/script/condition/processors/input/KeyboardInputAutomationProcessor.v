// jpackage org.allbinary.input.automation.actions.script.condition.processors.input
// jclass KeyboardInputAutomationProcessor extends Object
__global KeyboardInputAutomationProcessor__sinit = i64(0)
fn KeyboardInputAutomationProcessor__clinit() i64 {
	if (KeyboardInputAutomationProcessor__sinit != 0) {
		return 0
	}
	KeyboardInputAutomationProcessor__sinit = 1
	Object__clinit()
	return 0
}
fn KeyboardInputAutomationProcessor__initFields(this i64) i64 {
	return 0
}
fn KeyboardInputAutomationProcessor__init_0(this i64) i64 {
	Object__init_0(this)
	if (jexc != 0) {
		return 0
	}
	KeyboardInputAutomationProcessor__initFields(this)
	return 0
}
fn KeyboardInputAutomationProcessor__new_0() i64 {
	KeyboardInputAutomationProcessor__clinit()
	this := i64(jnew(jcid_KeyboardInputAutomationProcessor, jsize_KeyboardInputAutomationProcessor))
	KeyboardInputAutomationProcessor__init_0(this)
	if (jexc != 0) {
		return 0
	}
	return this
}
fn KeyboardInputAutomationProcessor__s_process_1__pO(p_keyActionScriptInputInterface i64) i64 {
	KeyboardInputAutomationProcessor__clinit()
	mut l_keyActionScriptInputInterface := i64(p_keyActionScriptInputInterface)
	mut l_logUtil := i64(LogUtil__s_getInstance_0())
	if (jexc != 0) {
		return 0
	}
	mut l_commonStrings := i64(CommonStrings__s_getInstance_0())
	if (jexc != 0) {
		return 0
	}
	jm_putF_3__hSSS(l_logUtil, jr_concat(jgetf_START(CommonLabels__s_getInstance_0()), jm_toString_0(l_keyActionScriptInputInterface)), jr_str('KeyInputAutomationProcessor'), jgetf_PROCESS(l_commonStrings))
	if (jexc != 0) {
		return 0
	}
	mut l_inputRobotInterface := i64(jm_getInputRobotInterface_0(l_keyActionScriptInputInterface))
	if (jexc != 0) {
		return 0
	}
	mut l_integer := i64(jm_getKeyArray_0(l_keyActionScriptInputInterface))
	if (jexc != 0) {
		return 0
	}
	if jt(jb((jm_getDelayBetweenKeys_0(l_keyActionScriptInputInterface) == 0))) {
		{
			mut l_index := i64(0)
			mut jfirst_N70549 := true
			for {
				if (!jfirst_N70549) {
					l_index = ji((l_index + 1))
				}
				jfirst_N70549 = false
				if (!jt(jb((l_index < jr_alen(jm_getKeyArray_0(l_keyActionScriptInputInterface)))))) {
					break
				}
				if jt(jm_isPress_0(l_keyActionScriptInputInterface)) {
					jm_keyPress_1__hO(l_inputRobotInterface, jr_aget(l_integer, l_index))
					if (jexc != 0) {
						break
					}
				}
			}
		}
		if (jexc != 0) {
			return 0
		}
		Thread__s_sleep_1__hU(jm_getTime_0(l_keyActionScriptInputInterface))
		if (jexc != 0) {
			return 0
		}
		{
			mut l_index_d1 := i64(ji((jr_alen(jm_getKeyArray_0(l_keyActionScriptInputInterface)) - 1)))
			mut jfirst_N70748 := true
			for {
				if (!jfirst_N70748) {
					l_index_d1 = ji((l_index_d1 - 1))
				}
				jfirst_N70748 = false
				if (!jt(jb((l_index_d1 >= 0)))) {
					break
				}
				if jt(jm_isRelease_0(l_keyActionScriptInputInterface)) {
					jm_keyRelease_1__hO(l_inputRobotInterface, jr_aget(l_integer, l_index_d1))
					if (jexc != 0) {
						break
					}
				}
			}
		}
		if (jexc != 0) {
			return 0
		}
	} else {
		{
			mut l_index_d2 := i64(0)
			mut jfirst_N70090 := true
			for {
				if (!jfirst_N70090) {
					l_index_d2 = ji((l_index_d2 + 1))
				}
				jfirst_N70090 = false
				if (!jt(jb((l_index_d2 < jr_alen(jm_getKeyArray_0(l_keyActionScriptInputInterface)))))) {
					break
				}
				if jt(jm_isPress_0(l_keyActionScriptInputInterface)) {
					jm_keyPress_1__hO(l_inputRobotInterface, jr_aget(l_integer, l_index_d2))
					if (jexc != 0) {
						break
					}
				}
				Thread__s_sleep_1__hU(jm_getTime_0(l_keyActionScriptInputInterface))
				if (jexc != 0) {
					break
				}
				if jt(jm_isRelease_0(l_keyActionScriptInputInterface)) {
					jm_keyRelease_1__hO(l_inputRobotInterface, jr_aget(l_integer, l_index_d2))
					if (jexc != 0) {
						break
					}
				}
				mut l_timeHelper := i64(TimeDelayHelper__new_1(jm_getDelayBetweenKeys_0(l_keyActionScriptInputInterface)))
				if (jexc != 0) {
					break
				}
				mut l_toLong := i64(0)
				for jt(jb((jt(jnot(jm_isTimeTNT_0(l_timeHelper))) || jt(jb((l_toLong > 6000)))))) {
					l_toLong = ji((l_toLong + 1))
					Thread__s_sleep_1__hI(50)
					if (jexc != 0) {
						break
					}
				}
				if (jexc != 0) {
					break
				}
			}
		}
		if (jexc != 0) {
			return 0
		}
	}
	return 0
}

