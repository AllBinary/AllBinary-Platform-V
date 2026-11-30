// jpackage org.allbinary.time
// jclass TimeTypeTest extends Object
__global TimeTypeTest__sinit = i64(0)
fn TimeTypeTest__clinit() i64 {
	if (TimeTypeTest__sinit != 0) {
		return 0
	}
	TimeTypeTest__sinit = 1
	Object__clinit()
	return 0
}
fn TimeTypeTest__initFields(this i64) i64 {
	return 0
}
fn TimeTypeTest__init_0(this i64) i64 {
	Object__init_0(this)
	if (jexc != 0) {
		return 0
	}
	return TimeTypeTest__initFields(this)
}
fn TimeTypeTest__new_0() i64 {
	TimeTypeTest__clinit()
	this := i64(jnew(jcid_TimeTypeTest, jsize_TimeTypeTest))
	TimeTypeTest__init_0(this)
	if (jexc != 0) {
		return 0
	}
	return this
}
fn TimeTypeTest__s_millisForHourLocal_1__pI(p_hour i64) i64 {
	TimeTypeTest__clinit()
	mut l_hour := i64(p_hour)
	mut l_cal := i64(Calendar__s_getInstance_0())
	if (jexc != 0) {
		return 0
	}
	jm_set_2__hII(l_cal, Calendar__sget_HOUR_OF_DAY(), l_hour)
	if (jexc != 0) {
		return 0
	}
	jm_set_2__hII(l_cal, Calendar__sget_MINUTE(), 0)
	if (jexc != 0) {
		return 0
	}
	jm_set_2__hII(l_cal, Calendar__sget_SECOND(), 0)
	if (jexc != 0) {
		return 0
	}
	jm_set_2__hII(l_cal, Calendar__sget_MILLISECOND(), 0)
	if (jexc != 0) {
		return 0
	}
	return jm_getTimeInMillis_0(l_cal)
}
fn TimeTypeTest__m_isNight_returnsTrue_for_hours_less_than_6_0(this i64) i64 {
	{
		jiterable_N67060 := i64(jr_arrayOf([i64(0), i64(1), i64(2), i64(3), i64(4), i64(5)]))
		jiterator_N67060 := i64(jm_iterator_0(jiterable_N67060))
		for ((jexc == 0) && (jm_hasNext_0(jiterator_N67060) != 0)) {
			mut l_h := i64(jm_next_0(jiterator_N67060))
			mut l_util := i64(TestableTimeTypeUtil__new_1(l_h))
			if (jexc != 0) {
				break
			}
			Assertions__s_assertTrue_2__hZS(jm_isNight_0(l_util), jr_concat(jr_str('Expected night for hour='), jr_strOfLong(l_h)))
			if (jexc != 0) {
				break
			}
		}
	}
	if (jexc != 0) {
		return 0
	}
	return 0
}
fn TimeTypeTest__m_isNight_returnsTrue_for_hours_greater_than_18_0(this i64) i64 {
	{
		jiterable_N67282 := i64(jr_arrayOf([i64(19), i64(20), i64(21), i64(22), i64(23)]))
		jiterator_N67282 := i64(jm_iterator_0(jiterable_N67282))
		for ((jexc == 0) && (jm_hasNext_0(jiterator_N67282) != 0)) {
			mut l_h := i64(jm_next_0(jiterator_N67282))
			mut l_util := i64(TestableTimeTypeUtil__new_1(l_h))
			if (jexc != 0) {
				break
			}
			Assertions__s_assertTrue_2__hZS(jm_isNight_0(l_util), jr_concat(jr_str('Expected night for hour='), jr_strOfLong(l_h)))
			if (jexc != 0) {
				break
			}
		}
	}
	if (jexc != 0) {
		return 0
	}
	return 0
}
fn TimeTypeTest__m_isNight_returnsFalse_for_boundary_hours_6_and_18_0(this i64) i64 {
	{
		jiterable_N67500 := i64(jr_arrayOf([i64(6), i64(18)]))
		jiterator_N67500 := i64(jm_iterator_0(jiterable_N67500))
		for ((jexc == 0) && (jm_hasNext_0(jiterator_N67500) != 0)) {
			mut l_h := i64(jm_next_0(jiterator_N67500))
			mut l_util := i64(TestableTimeTypeUtil__new_1(l_h))
			if (jexc != 0) {
				break
			}
			Assertions__s_assertFalse_2__hZS(jm_isNight_0(l_util), jr_concat(jr_str('Expected day for boundary hour='), jr_strOfLong(l_h)))
			if (jexc != 0) {
				break
			}
		}
	}
	if (jexc != 0) {
		return 0
	}
	return 0
}
fn TimeTypeTest__m_getNightOrDay_returns_expected_label_0(this i64) i64 {
	mut l_nightUtil := i64(TestableTimeTypeUtil__new_1(0))
	if (jexc != 0) {
		return 0
	}
	Assertions__s_assertEquals_2__hSS(jgetf_NIGHT(l_nightUtil), jm_getNightOrDay_0(l_nightUtil))
	if (jexc != 0) {
		return 0
	}
	mut l_dayUtil := i64(TestableTimeTypeUtil__new_1(12))
	if (jexc != 0) {
		return 0
	}
	Assertions__s_assertEquals_2__hSS(jgetf_DAY(l_dayUtil), jm_getNightOrDay_0(l_dayUtil))
	if (jexc != 0) {
		return 0
	}
	return 0
}
fn TimeTypeTest__m_getHourOfDay_long_converts_epoch_to_local_hour_0(this i64) i64 {
	mut l_util := i64(TimeTypeUtil__new_0())
	if (jexc != 0) {
		return 0
	}
	{
		jiterable_N67988 := i64(jr_arrayOf([i64(0), i64(6), i64(12), i64(18), i64(23)]))
		jiterator_N67988 := i64(jm_iterator_0(jiterable_N67988))
		for ((jexc == 0) && (jm_hasNext_0(jiterator_N67988) != 0)) {
			mut l_h := i64(jm_next_0(jiterator_N67988))
			mut l_millis := i64(TimeTypeTest__s_millisForHourLocal_1__hI(l_h))
			if (jexc != 0) {
				break
			}
			Assertions__s_assertEquals_3__hIUS(l_h, jm_getHourOfDay_1__hL(l_util, l_millis), jr_concat(jr_str('Hour mismatch for h='), jr_strOfLong(l_h)))
			if (jexc != 0) {
				break
			}
		}
	}
	if (jexc != 0) {
		return 0
	}
	return 0
}
fn TimeTypeTest__m_isNight_long_expected_ranges_0(this i64) i64 {
	mut l_util := i64(TimeTypeUtil__new_0())
	if (jexc != 0) {
		return 0
	}
	{
		jiterable_N68264 := i64(jr_arrayOf([i64(0), i64(1), i64(2), i64(3), i64(4), i64(5), i64(19), i64(20), i64(21), i64(22), i64(23)]))
		jiterator_N68264 := i64(jm_iterator_0(jiterable_N68264))
		for ((jexc == 0) && (jm_hasNext_0(jiterator_N68264) != 0)) {
			mut l_h := i64(jm_next_0(jiterator_N68264))
			mut l_millis := i64(TimeTypeTest__s_millisForHourLocal_1__hI(l_h))
			if (jexc != 0) {
				break
			}
			Assertions__s_assertTrue_2__hZS(jm_isNight_1__hL(l_util, l_millis), jr_concat(jr_str('Expected night for hour='), jr_strOfLong(l_h)))
			if (jexc != 0) {
				break
			}
		}
	}
	if (jexc != 0) {
		return 0
	}
	{
		jiterable_N68480 := i64(jr_arrayOf([i64(6), i64(7), i64(12), i64(18)]))
		jiterator_N68480 := i64(jm_iterator_0(jiterable_N68480))
		for ((jexc == 0) && (jm_hasNext_0(jiterator_N68480) != 0)) {
			mut l_h_d1 := i64(jm_next_0(jiterator_N68480))
			mut l_millis_d1 := i64(TimeTypeTest__s_millisForHourLocal_1__hI(l_h_d1))
			if (jexc != 0) {
				break
			}
			Assertions__s_assertFalse_2__hZS(jm_isNight_1__hL(l_util, l_millis_d1), jr_concat(jr_str('Expected day for hour='), jr_strOfLong(l_h_d1)))
			if (jexc != 0) {
				break
			}
		}
	}
	if (jexc != 0) {
		return 0
	}
	return 0
}
fn TimeTypeTest__m_getNightOrDay_long_consistency_0(this i64) i64 {
	mut l_util := i64(TimeTypeUtil__new_0())
	if (jexc != 0) {
		return 0
	}
	mut l_nightMillis := i64(TimeTypeTest__s_millisForHourLocal_1__hI(0))
	if (jexc != 0) {
		return 0
	}
	mut l_dayMillis := i64(TimeTypeTest__s_millisForHourLocal_1__hI(12))
	if (jexc != 0) {
		return 0
	}
	Assertions__s_assertEquals_2__hSS(jgetf_NIGHT(l_util), jm_getNightOrDay_1__hL(l_util, l_nightMillis))
	if (jexc != 0) {
		return 0
	}
	Assertions__s_assertEquals_2__hSS(jgetf_DAY(l_util), jm_getNightOrDay_1__hL(l_util, l_dayMillis))
	if (jexc != 0) {
		return 0
	}
	return 0
}
fn TimeTypeTest__m_boundaries_day_for_long_based_api_0(this i64) i64 {
	mut l_util := i64(TimeTypeUtil__new_0())
	if (jexc != 0) {
		return 0
	}
	{
		jiterable_N69052 := i64(jr_arrayOf([i64(6), i64(18)]))
		jiterator_N69052 := i64(jm_iterator_0(jiterable_N69052))
		for ((jexc == 0) && (jm_hasNext_0(jiterator_N69052) != 0)) {
			mut l_h := i64(jm_next_0(jiterator_N69052))
			mut l_millis := i64(TimeTypeTest__s_millisForHourLocal_1__hI(l_h))
			if (jexc != 0) {
				break
			}
			Assertions__s_assertFalse_1__hZ(jm_isNight_1__hL(l_util, l_millis))
			if (jexc != 0) {
				break
			}
			Assertions__s_assertEquals_2__hSS(jgetf_DAY(l_util), jm_getNightOrDay_1__hL(l_util, l_millis))
			if (jexc != 0) {
				break
			}
		}
	}
	if (jexc != 0) {
		return 0
	}
	return 0
}
fn TimeTypeTest__m_constants_accessible_and_stable_0(this i64) i64 {
	mut l_util := i64(TimeTypeUtil__new_0())
	if (jexc != 0) {
		return 0
	}
	Assertions__s_assertEquals_2__hSS(jr_str('Night'), jgetf_NIGHT(l_util))
	if (jexc != 0) {
		return 0
	}
	Assertions__s_assertEquals_2__hSS(jr_str('Day'), jgetf_DAY(l_util))
	if (jexc != 0) {
		return 0
	}
	return 0
}
fn TimeTypeTest__m_getInstance_returns_same_singleton_0(this i64) i64 {
	mut l_a := i64(TimeTypeUtil__s_getInstance_0())
	if (jexc != 0) {
		return 0
	}
	mut l_b := i64(TimeTypeUtil__s_getInstance_0())
	if (jexc != 0) {
		return 0
	}
	Assertions__s_assertSame_2__hOO(l_a, l_b)
	if (jexc != 0) {
		return 0
	}
	return 0
}
// jclass TestableTimeTypeUtil extends Object
// jfield TestableTimeTypeUtil hour
// jouter TestableTimeTypeUtil TimeTypeTest
__global TestableTimeTypeUtil__sinit = i64(0)
fn TestableTimeTypeUtil__clinit() i64 {
	if (TestableTimeTypeUtil__sinit != 0) {
		return 0
	}
	TestableTimeTypeUtil__sinit = 1
	Object__clinit()
	return 0
}
fn TestableTimeTypeUtil__initFields(this i64) i64 {
	return 0
}
fn TimeTypeTest__init_1(this i64, p_hour i64) i64 {
	mut l_hour := i64(p_hour)
	Object__init_0(this)
	if (jexc != 0) {
		return 0
	}
	TimeTypeTest__initFields(this)
	TimeTypeTest__uset_hour(this, l_hour)
	return 0
}
fn TimeTypeTest__new_1(p_hour i64) i64 {
	TimeTypeTest__clinit()
	this := i64(jnew(jcid_TimeTypeTest, jsize_TimeTypeTest))
	TimeTypeTest__init_1(this, p_hour)
	if (jexc != 0) {
		return 0
	}
	return this
}
fn TimeTypeTest__m_getHourOfDay_0(this i64) i64 {
	return TimeTypeTest__uget_hour(this)
}

