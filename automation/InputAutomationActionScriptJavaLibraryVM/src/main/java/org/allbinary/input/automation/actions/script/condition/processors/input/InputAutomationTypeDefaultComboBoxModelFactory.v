// jpackage org.allbinary.input.automation.actions.script.condition.processors.input
// jclass InputAutomationTypeDefaultComboBoxModelFactory extends Object
__global InputAutomationTypeDefaultComboBoxModelFactory__sinit = i64(0)
fn InputAutomationTypeDefaultComboBoxModelFactory__clinit() i64 {
	if (InputAutomationTypeDefaultComboBoxModelFactory__sinit != 0) {
		return 0
	}
	InputAutomationTypeDefaultComboBoxModelFactory__sinit = 1
	Object__clinit()
	return 0
}
fn InputAutomationTypeDefaultComboBoxModelFactory__initFields(this i64) i64 {
	return 0
}
fn InputAutomationTypeDefaultComboBoxModelFactory__init_0(this i64) i64 {
	Object__init_0(this)
	if (jexc != 0) {
		return 0
	}
	InputAutomationTypeDefaultComboBoxModelFactory__initFields(this)
	return 0
}
fn InputAutomationTypeDefaultComboBoxModelFactory__new_0() i64 {
	InputAutomationTypeDefaultComboBoxModelFactory__clinit()
	this := i64(jnew(jcid_InputAutomationTypeDefaultComboBoxModelFactory, jsize_InputAutomationTypeDefaultComboBoxModelFactory))
	InputAutomationTypeDefaultComboBoxModelFactory__init_0(this)
	if (jexc != 0) {
		return 0
	}
	return this
}
fn InputAutomationTypeDefaultComboBoxModelFactory__s_getInstance_0() i64 {
	InputAutomationTypeDefaultComboBoxModelFactory__clinit()
	mut l_defaultComboBoxModel := i64(DefaultComboBoxModel__new_0())
	if (jexc != 0) {
		return 0
	}
	mut l_set := i64(jm_keySet_0(jm_get_0(InputRobotFactory__s_getInstance_0())))
	if (jexc != 0) {
		return 0
	}
	mut l_nameArray := i64(jm_toArray_0(l_set))
	if (jexc != 0) {
		return 0
	}
	mut l_size := i64(jr_alen(l_nameArray))
	{
		mut l_index := i64(0)
		mut jfirst_N67200 := true
		for {
			if (!jfirst_N67200) {
				l_index = ji((l_index + 1))
			}
			jfirst_N67200 = false
			if (!jt(jb((l_index < l_size)))) {
				break
			}
			jm_addElement_1__hO(l_defaultComboBoxModel, jr_aget(l_nameArray, l_index))
			if (jexc != 0) {
				break
			}
		}
	}
	if (jexc != 0) {
		return 0
	}
	return l_defaultComboBoxModel
}

