// jpackage admin.taghelpers
// jclass DownloadItemsRequestHelperFactory extends TagHelperFactory
// jfield DownloadItemsRequestHelperFactory logUtil
__global DownloadItemsRequestHelperFactory__sinit = i64(0)
fn DownloadItemsRequestHelperFactory__clinit() i64 {
	if (DownloadItemsRequestHelperFactory__sinit != 0) {
		return 0
	}
	DownloadItemsRequestHelperFactory__sinit = 1
	TagHelperFactory__clinit()
	return 0
}
fn DownloadItemsRequestHelperFactory__initFields(this i64) i64 {
	DownloadItemsRequestHelperFactory__uset_logUtil(this, LogUtil__s_getInstance_0())
	if (jexc != 0) {
		return 0
	}
	return 0
}
fn DownloadItemsRequestHelperFactory__init_0(this i64) i64 {
	TagHelperFactory__init_0(this)
	if (jexc != 0) {
		return 0
	}
	DownloadItemsRequestHelperFactory__initFields(this)
	return 0
}
fn DownloadItemsRequestHelperFactory__new_0() i64 {
	DownloadItemsRequestHelperFactory__clinit()
	this := i64(jnew(jcid_DownloadItemsRequestHelperFactory, jsize_DownloadItemsRequestHelperFactory))
	DownloadItemsRequestHelperFactory__init_0(this)
	if (jexc != 0) {
		return 0
	}
	return this
}
fn DownloadItemsRequestHelperFactory__m_getInstance_2__pOO(this i64, p_hashMap i64, p_pageContext i64) i64 {
	mut l_hashMap := i64(p_hashMap)
	mut l_pageContext := i64(p_pageContext)
	for {
		return DownloadItemsRequestHelper__new_2(l_hashMap, l_pageContext)
	}
	if ((jexc != 0) && (jr_catch(jcid_Exception))) {
		mut l_e := i64(jexc)
		jexc = 0
		if jt(jm_contains_1__hU(LogConfigTypes__sget_LOGGING(), jgetf_TAGHELPERFACTORYERROR(LogConfigTypeFactory__s_getInstance_0()))) {
			jm_put_4__hSOSU(DownloadItemsRequestHelperFactory__uget_logUtil(this), jgetf_EXCEPTION(DownloadItemsRequestHelperFactory__uget_commonStrings(this)), this, jgetf_GET_INSTANCE(DownloadItemsRequestHelperFactory__uget_commonStrings(this)), l_e)
			if (jexc != 0) {
				return 0
			}
		}
		return 0
	}
	if (jexc != 0) {
		return 0
	}
	return 0
}

