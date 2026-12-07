// Generated Code Do Not Modify
// jpackage java.lang

// jclass Deprecated extends Object
__global Deprecated__sinit = i64(0)
fn Deprecated__clinit() i64 {
    if (Deprecated__sinit != 0) {
        return 0
    }
    Deprecated__sinit = 1
    Object__clinit()
    return 0
}
fn Deprecated__initFields(this i64) i64 {
    return 0
}
fn Deprecated__init_0(this i64) i64 {
    Object__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return Deprecated__initFields(this)
}
fn Deprecated__new_0() i64 {
    Deprecated__clinit()
    this := i64(jnew(jcid_Deprecated, jsize_Deprecated))
    Deprecated__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return this
}

