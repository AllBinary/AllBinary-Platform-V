//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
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
// jpackage org.allbinary.media.graphics.geography.pathfinding

// jclass PathFinderGraphVisitorBase extends Object
__global PathFinderGraphVisitorBase__sinit = i64(0)
fn PathFinderGraphVisitorBase__clinit() i64 {
    if (PathFinderGraphVisitorBase__sinit != 0) {
        return 0
    }
    PathFinderGraphVisitorBase__sinit = 1
    Object__clinit()
    return 0
}
fn PathFinderGraphVisitorBase__initFields(this i64) i64 {
    return 0
}
fn PathFinderGraphVisitorBase__init_0(this i64) i64 {
    Object__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return PathFinderGraphVisitorBase__initFields(this)
}
fn PathFinderGraphVisitorBase__new_0() i64 {
    PathFinderGraphVisitorBase__clinit()
    this := i64(jnew(jcid_PathFinderGraphVisitorBase, jsize_PathFinderGraphVisitorBase))
    PathFinderGraphVisitorBase__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return this
}
fn PathFinderGraphVisitorBase__m_visit_3__pOOO(this i64, p_graph i64, p_startPathFindingNodeList i64, p_endPathFindingNodeList i64) i64 {
    mut l_graph := i64(p_graph)
    mut l_startPathFindingNodeList := i64(p_startPathFindingNodeList)
    mut l_endPathFindingNodeList := i64(p_endPathFindingNodeList)
        jthrow(RuntimeException__new_0())
        if (jexc != 0) {
    return 0
    }
    return 0
}
fn PathFinderGraphVisitorBase__m_fixPath_3__pOOO(this i64, p_startPathFindingNodeList i64, p_endPathFindingNodeList i64, p_pathList i64) i64 {
    mut l_startPathFindingNodeList := i64(p_startPathFindingNodeList)
    mut l_endPathFindingNodeList := i64(p_endPathFindingNodeList)
    mut l_pathList := i64(p_pathList)
        jthrow(RuntimeException__new_0())
        if (jexc != 0) {
    return 0
    }
    return 0
}
fn PathFinderGraphVisitorBase__m_isValid_1__pO(this i64, p_graphPath i64) i64 {
    mut l_graphPath := i64(p_graphPath)
        jthrow(RuntimeException__new_0())
        if (jexc != 0) {
    return 0
    }
    return 0
}
fn PathFinderGraphVisitorBase__m_getInvalidReason_1__pO(this i64, p_graphPath i64) i64 {
    mut l_graphPath := i64(p_graphPath)
        jthrow(RuntimeException__new_0())
        if (jexc != 0) {
    return 0
    }
    return 0
}

