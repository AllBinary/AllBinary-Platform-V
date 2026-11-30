// jpackage org.allbinary.business.category
// jclass CategoriesView extends Object implements DomNodeInterface
// jfield CategoriesView categoryInterface
__global CategoriesView__sinit = i64(0)
fn CategoriesView__clinit() i64 {
	if (CategoriesView__sinit != 0) {
		return 0
	}
	CategoriesView__sinit = 1
	Object__clinit()
	return 0
}
fn CategoriesView__initFields(this i64) i64 {
	return 0
}
fn CategoriesView__init_1(this i64, p_categoryInterface i64) i64 {
	mut l_categoryInterface := i64(p_categoryInterface)
	Object__init_0(this)
	if (jexc != 0) {
		return 0
	}
	CategoriesView__initFields(this)
	CategoriesView__uset_categoryInterface(this, l_categoryInterface)
	return 0
}
fn CategoriesView__new_1(p_categoryInterface i64) i64 {
	CategoriesView__clinit()
	this := i64(jnew(jcid_CategoriesView, jsize_CategoriesView))
	CategoriesView__init_1(this, p_categoryInterface)
	if (jexc != 0) {
		return 0
	}
	return this
}
fn CategoriesView__m_toXmlNode_1__pO(this i64, p_document i64) i64 {
	mut l_document := i64(p_document)
	mut l_node := i64(jm_toXmlNode_1__hO(CategoryView__new_1(CategoriesView__uget_categoryInterface(this)), l_document))
	if (jexc != 0) {
		return 0
	}
	mut l_childArray := i64(jm_toArray_0(jm_getChildNodes_0(CategoriesView__uget_categoryInterface(this))))
	if (jexc != 0) {
		return 0
	}
	mut l_size := i64(jr_alen(l_childArray))
	{
		mut l_i := i64(0)
		mut jfirst_N67865 := true
		for {
			if (!jfirst_N67865) {
				l_i = ji((l_i + 1))
			}
			jfirst_N67865 = false
			if (!jt(jb((l_i < l_size)))) {
				break
			}
			mut l_childCategoryInterface := i64(jr_aget(l_childArray, l_i))
			if (jexc != 0) {
				break
			}
			mut l_childCategoryNode := i64(jm_toXmlNode_1__hO(CategoriesView__new_1(l_childCategoryInterface), l_document))
			if (jexc != 0) {
				break
			}
			jm_appendChild_1__hO(l_node, l_childCategoryNode)
			if (jexc != 0) {
				break
			}
		}
	}
	if (jexc != 0) {
		return 0
	}
	return l_node
}

