// jpackage org.allbinary.data.tree.dom
// jclass DomNodeHelper extends Object
__global DomNodeHelper__sinit = i64(0)
fn DomNodeHelper__clinit() i64 {
	if (DomNodeHelper__sinit != 0) {
		return 0
	}
	DomNodeHelper__sinit = 1
	Object__clinit()
	return 0
}
fn DomNodeHelper__initFields(this i64) i64 {
	return 0
}
fn DomNodeHelper__init_0(this i64) i64 {
	Object__init_0(this)
	if (jexc != 0) {
		return 0
	}
	DomNodeHelper__initFields(this)
	return 0
}
fn DomNodeHelper__new_0() i64 {
	DomNodeHelper__clinit()
	this := i64(jnew(jcid_DomNodeHelper, jsize_DomNodeHelper))
	DomNodeHelper__init_0(this)
	if (jexc != 0) {
		return 0
	}
	return this
}
fn DomNodeHelper__s_getFirstChildElement_1__pO(p_parentNode i64) i64 {
	DomNodeHelper__clinit()
	mut l_parentNode := i64(p_parentNode)
	mut l_node := i64(jm_getFirstChild_0(l_parentNode))
	if (jexc != 0) {
		return 0
	}
	if jt(jb((jt(jb((l_node != 0))) && jt(jb((jm_getNodeType_0(l_node) != Node__sget_ELEMENT_NODE())))))) {
		mut l_nodeList := i64(jm_getChildNodes_0(l_parentNode))
		if (jexc != 0) {
			return 0
		}
		{
			mut l_index := i64(0)
			mut jfirst_N67243 := true
			for {
				if (!jfirst_N67243) {
					l_index = ji((l_index + 1))
				}
				jfirst_N67243 = false
				if (!jt(jb((l_index < jm_getLength_0(l_nodeList))))) {
					break
				}
				l_node = jm_item_1__hI(l_nodeList, l_index)
				if (jexc != 0) {
					break
				}
				if jt(jb((jm_getNodeType_0(l_node) == 1))) {
					break
				}
			}
		}
		if (jexc != 0) {
			return 0
		}
	}
	return l_node
}
fn DomNodeHelper__s_getTextNodeValue_1__pO(p_node i64) i64 {
	DomNodeHelper__clinit()
	mut l_node := i64(p_node)
	mut l_nodeTextNode := i64(jm_getFirstChild_0(l_node))
	if (jexc != 0) {
		return 0
	}
	if jt(jb((l_nodeTextNode != 0))) {
		return jm_getNodeValue_0(l_nodeTextNode)
	} else {
		return jgetf_EMPTY_STRING(StringUtil__s_getInstance_0())
	}
	return 0
}
fn DomNodeHelper__s_getTextNodeValue_2__pSO(p_nodeName i64, p_nodeList i64) i64 {
	DomNodeHelper__clinit()
	mut l_nodeName := i64(p_nodeName)
	mut l_nodeList := i64(p_nodeList)
	mut l_node := i64(DomSearchHelper__s_getNode_2__hSO(l_nodeName, l_nodeList))
	if (jexc != 0) {
		return 0
	}
	return DomNodeHelper__s_getTextNodeValue_1__hO(l_node)
}
fn DomNodeHelper__s_getTextNodesValue_1__pO(p_node i64) i64 {
	DomNodeHelper__clinit()
	mut l_node := i64(p_node)
	mut l_stringBuffer := i64(StringMaker__new_0())
	if (jexc != 0) {
		return 0
	}
	mut l_nodeList := i64(jm_getChildNodes_0(l_node))
	if (jexc != 0) {
		return 0
	}
	{
		mut l_index := i64(0)
		mut jfirst_N67917 := true
		for {
			if (!jfirst_N67917) {
				l_index = ji((l_index + 1))
			}
			jfirst_N67917 = false
			if (!jt(jb((l_index < jm_getLength_0(l_nodeList))))) {
				break
			}
			mut l_nodeTextNode := i64(jm_item_1__hI(l_nodeList, l_index))
			if (jexc != 0) {
				break
			}
			if jt(jb((jm_getNodeType_0(l_nodeTextNode) == Node__sget_TEXT_NODE()))) {
				if jt(jb((l_nodeTextNode != 0))) {
					jm_append_1__hU(l_stringBuffer, jm_getNodeValue_0(l_nodeTextNode))
					if (jexc != 0) {
						break
					}
				}
			}
		}
	}
	if (jexc != 0) {
		return 0
	}
	return jm_toString_0(l_stringBuffer)
}

