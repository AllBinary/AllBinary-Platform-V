// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
//  
// By agreeing to this license you and any business entity you represent are 
// legally bound to the AllBinary Open License Version 1 legal agreement. 
//  
// You may obtain the AllBinary Open License Version 1 legal agreement from 
// AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
//  
// Created By: Travis Berthelot 
//   
// Generated Code Do Not Modify
// jpackage org.allbinary.emulator.device

// jclass TrueTypeFontUtilBase extends Object
// jfield TrueTypeFontUtilBase shortPattern patternAsBytes pattern charArray _characterWidth characterArray size lastCapIndex currentFont scale CELLS_PER_ROW fontSize baseCharWidth cellSize textureSize actualCellsPerRow
__global TrueTypeFontUtilBase__sinit = i64(0)
fn TrueTypeFontUtilBase__clinit() i64 {
    if (TrueTypeFontUtilBase__sinit != 0) {
        return 0
    }
    TrueTypeFontUtilBase__sinit = 1
    Object__clinit()
    return 0
}
fn TrueTypeFontUtilBase__initFields(this i64) i64 {
    TrueTypeFontUtilBase__uset_patternAsBytes(this, jr_arrayOf([i64(32), i64(48), i64(49), i64(50), i64(51), i64(52), i64(53), i64(54), i64(55), i64(56), i64(57), i64(65), i64(66), i64(32), i64(32), i64(32), i64(67), i64(68), i64(69), i64(70), i64(71), i64(72), i64(73), i64(74), i64(75), i64(76), i64(77), i64(78), i64(79), i64(32), i64(32), i64(32), i64(80), i64(81), i64(82), i64(83), i64(84), i64(85), i64(86), i64(87), i64(88), i64(89), i64(90), i64(97), i64(98), i64(32), i64(32), i64(32), i64(99), i64(100), i64(101), i64(102), i64(103), i64(104), i64(105), i64(106), i64(107), i64(108), i64(109), i64(110), i64(111), i64(32), i64(32), i64(32), i64(112), i64(113), i64(114), i64(115), i64(116), i64(117), i64(118), i64(119), i64(120), i64(121), i64(122), i64(46), i64(63), i64(32), i64(32), i64(32), i64(33), i64(36), i64(37), i64(96), i64(jr_i8((-62))), i64(jr_i8((-84))), i64(jr_i8((-62))), i64(jr_i8((-84))), i64(34), i64(jr_i8((-62))), i64(jr_i8((-93))), i64(jr_i8((-62))), i64(jr_i8((-93))), i64(94), i64(38), i64(42), i64(40), i64(32), i64(32), i64(32), i64(41), i64(95), i64(43), i64(45), i64(61), i64(91), i64(93), i64(123), i64(125), i64(59), i64(39), i64(35), i64(58), i64(32), i64(32), i64(32), i64(64), i64(126), i64(44), i64(47), i64(60), i64(62), i64(92), i64(124), i64(jr_i8((-62))), i64(jr_i8((-82))), i64(jr_i8((-62))), i64(jr_i8((-82))), i64(jr_i8((-62))), i64(jr_i8((-87))), i64(jr_i8((-62))), i64(jr_i8((-87)))]))
    if (jexc != 0) {
        return 0
    }
    TrueTypeFontUtilBase__uset_pattern(this, jr_newString1(TrueTypeFontUtilBase__uget_patternAsBytes(this)))
    if (jexc != 0) {
        return 0
    }
    TrueTypeFontUtilBase__uset_charArray(this, jr_arrayOf([i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x6f), i64(0x50), i64(0x56), i64(0x6b), i64(0x51), i64(0x52), i64(0x5a), i64(0x6a), i64(0x5c), i64(0x60), i64(0x5b), i64(0x62), i64(0x72), i64(0x63), i64(0x4b), i64(0x73), i64(0x1), i64(0x2), i64(0x3), i64(0x4), i64(0x5), i64(0x6), i64(0x7), i64(0x8), i64(0x9), i64(0xa), i64(0x6c), i64(0x69), i64(0x74), i64(0x64), i64(0x75), i64(0x4c), i64(0x70), i64(0xb), i64(0xc), i64(0x10), i64(0x11), i64(0x12), i64(0x13), i64(0x14), i64(0x15), i64(0x16), i64(0x17), i64(0x18), i64(0x19), i64(0x1a), i64(0x1b), i64(0x1c), i64(0x20), i64(0x21), i64(0x22), i64(0x23), i64(0x24), i64(0x25), i64(0x26), i64(0x27), i64(0x28), i64(0x29), i64(0x2a), i64(0x65), i64(0x76), i64(0x66), i64(0x59), i64(0x61), i64(0x53), i64(0x2b), i64(0x2c), i64(0x30), i64(0x31), i64(0x32), i64(0x33), i64(0x34), i64(0x35), i64(0x36), i64(0x37), i64(0x38), i64(0x39), i64(0x3a), i64(0x3b), i64(0x3c), i64(0x40), i64(0x41), i64(0x42), i64(0x43), i64(0x44), i64(0x45), i64(0x46), i64(0x47), i64(0x48), i64(0x49), i64(0x4a), i64(0x67), i64(0x77), i64(0x68), i64(0x71), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x58), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x7b), i64(0x0), i64(0x0), i64(0x55), i64(0x0), i64(0x79), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0), i64(0x0)]))
    if (jexc != 0) {
        return 0
    }
    TrueTypeFontUtilBase__uset__characterWidth(this, jr_newArray(jm_length_0(TrueTypeFontUtilBase__uget_pattern(this))))
    if (jexc != 0) {
        return 0
    }
    TrueTypeFontUtilBase__uset_characterArray(this, jr_newArray(1))
    if (jexc != 0) {
        return 0
    }
    TrueTypeFontUtilBase__uset_size(this, jm_length_0(TrueTypeFontUtilBase__uget_pattern(this)))
    if (jexc != 0) {
        return 0
    }
    TrueTypeFontUtilBase__uset_lastCapIndex(this, String__m_indexOfChar_1(TrueTypeFontUtilBase__uget_pattern(this), 90))
    if (jexc != 0) {
        return 0
    }
    TrueTypeFontUtilBase__uset_currentFont(this, Font__s_getDefaultFont_0())
    if (jexc != 0) {
        return 0
    }
    return 0
}
fn TrueTypeFontUtilBase__init_1(this i64, p_scale i64) i64 {
    mut l_scale := i64(p_scale)
    Object__init_0(this)
    if (jexc != 0) {
        return 0
    }
    TrueTypeFontUtilBase__initFields(this)
        mut l_shortPattern := i64(jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()))
        if (jexc != 0) {
    return 0
    }
        if jt(AvianUtil__s_isAvian_0()) {
            mut l_shortPatterAsByteArray := i64(jr_arrayOf([i64(32), i64(48), i64(49), i64(50), i64(51), i64(52), i64(53), i64(54), i64(55), i64(56), i64(57), i64(65), i64(66), i64(67), i64(68), i64(69), i64(70), i64(71), i64(72), i64(73), i64(74), i64(75), i64(76), i64(77), i64(78), i64(79), i64(80), i64(81), i64(82), i64(83), i64(84), i64(85), i64(86), i64(87), i64(88), i64(89), i64(90), i64(97), i64(98), i64(99), i64(100), i64(101), i64(102), i64(103), i64(104), i64(105), i64(106), i64(107), i64(108), i64(109), i64(110), i64(111), i64(112), i64(113), i64(114), i64(115), i64(116), i64(117), i64(118), i64(119), i64(120), i64(121), i64(122), i64(46), i64(63), i64(33), i64(36), i64(37), i64(96), i64(jr_i8((-62))), i64(jr_i8((-84))), i64(jr_i8((-62))), i64(jr_i8((-84))), i64(34), i64(jr_i8((-62))), i64(jr_i8((-93))), i64(jr_i8((-62))), i64(jr_i8((-93))), i64(94), i64(38), i64(42), i64(40), i64(41), i64(95), i64(43), i64(45), i64(61), i64(91), i64(93), i64(123), i64(125), i64(59), i64(39), i64(35), i64(58), i64(64), i64(126), i64(44), i64(47), i64(60), i64(62), i64(92), i64(124), i64(jr_i8((-62))), i64(jr_i8((-82))), i64(jr_i8((-62))), i64(jr_i8((-82))), i64(jr_i8((-62))), i64(jr_i8((-87))), i64(jr_i8((-62))), i64(jr_i8((-87)))]))
            l_shortPattern = jr_newString1(l_shortPatterAsByteArray)
            if (jexc != 0) {
    return 0
    }
        } else {
            mut l_shortPatterAsByteArray := i64(jr_arrayOf([i64(32), i64(48), i64(49), i64(50), i64(51), i64(52), i64(53), i64(54), i64(55), i64(56), i64(57), i64(65), i64(66), i64(67), i64(68), i64(69), i64(70), i64(71), i64(72), i64(73), i64(74), i64(75), i64(76), i64(77), i64(78), i64(79), i64(80), i64(81), i64(82), i64(83), i64(84), i64(85), i64(86), i64(87), i64(88), i64(89), i64(90), i64(97), i64(98), i64(99), i64(100), i64(101), i64(102), i64(103), i64(104), i64(105), i64(106), i64(107), i64(108), i64(109), i64(110), i64(111), i64(112), i64(113), i64(114), i64(115), i64(116), i64(117), i64(118), i64(119), i64(120), i64(121), i64(122), i64(46), i64(63), i64(33), i64(36), i64(37), i64(96), i64(jr_i8((-62))), i64(jr_i8((-84))), i64(34), i64(jr_i8((-62))), i64(jr_i8((-93))), i64(94), i64(38), i64(42), i64(40), i64(41), i64(95), i64(43), i64(45), i64(61), i64(91), i64(93), i64(123), i64(125), i64(59), i64(39), i64(35), i64(58), i64(64), i64(126), i64(44), i64(47), i64(60), i64(62), i64(92), i64(124), i64(jr_i8((-62))), i64(jr_i8((-82))), i64(jr_i8((-62))), i64(jr_i8((-87)))]))
            l_shortPattern = jr_newString1(l_shortPatterAsByteArray)
            if (jexc != 0) {
    return 0
    }
        }
        TrueTypeFontUtilBase__uset_shortPattern(this, l_shortPattern)
        TrueTypeFontUtilBase__uset_scale(this, l_scale)
        TrueTypeFontUtilBase__uset_CELLS_PER_ROW(this, 16)
        TrueTypeFontUtilBase__uset_fontSize(this, ji((ji(20 + 6)) * TrueTypeFontUtilBase__uget_scale(this)))
        TrueTypeFontUtilBase__uset_baseCharWidth(this, ji(TrueTypeFontUtilBase__uget_fontSize(this) + (ji(6 * TrueTypeFontUtilBase__uget_scale(this)))))
        TrueTypeFontUtilBase__uset_cellSize(this, ji(TrueTypeFontUtilBase__uget_fontSize(this) + (ji(6 * TrueTypeFontUtilBase__uget_scale(this)))))
        TrueTypeFontUtilBase__uset_textureSize(this, jm_getAsTextureSize_1__hI(this, ji(TrueTypeFontUtilBase__uget_CELLS_PER_ROW(this) * TrueTypeFontUtilBase__uget_cellSize(this))))
        if (jexc != 0) {
    return 0
    }
        TrueTypeFontUtilBase__uset_actualCellsPerRow(this, jidiv(TrueTypeFontUtilBase__uget_textureSize(this), TrueTypeFontUtilBase__uget_cellSize(this)))
    return 0
}
fn TrueTypeFontUtilBase__new_1(p_scale i64) i64 {
    TrueTypeFontUtilBase__clinit()
    this := i64(jnew(jcid_TrueTypeFontUtilBase, jsize_TrueTypeFontUtilBase))
    TrueTypeFontUtilBase__init_1(this, p_scale)
    if (jexc != 0) {
        return 0
    }
    return this
}
fn TrueTypeFontUtilBase__m_getAsTextureSize_1__pI(this i64, p_textureSize i64) i64 {
    mut l_textureSize := i64(p_textureSize)
        if jt(jb(l_textureSize <= 64)) {
            l_textureSize = 64
        } else if jt(jb(l_textureSize <= 128)) {
            l_textureSize = 128
        } else if jt(jb(l_textureSize <= 256)) {
            l_textureSize = 256
        } else if jt(jb(l_textureSize <= 512)) {
            l_textureSize = 512
        } else if jt(jb(l_textureSize <= 1024)) {
            l_textureSize = 1024
        }
        return l_textureSize
}
fn TrueTypeFontUtilBase__m_getCellSize_1__pI(this i64, p_cellSize i64) i64 {
    mut l_cellSize := i64(p_cellSize)
        if jt(jb(l_cellSize <= 16)) {
            l_cellSize = 16
        } else if jt(jb(l_cellSize <= 32)) {
            l_cellSize = 32
        } else if jt(jb(l_cellSize <= 64)) {
            l_cellSize = 64
        } else if jt(jb(l_cellSize <= 128)) {
            l_cellSize = 128
        } else if jt(jb(l_cellSize <= 256)) {
            l_cellSize = 256
        }
        return l_cellSize
}
fn TrueTypeFontUtilBase__m_getYOffset_0(this i64) i64 {
        return (ji((ji(TrueTypeFontUtilBase__uget_scale(this) - 1)) * TrueTypeFontUtilBase__uget_cellSize(this)))
}

