// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

// jclass PathFindingNodeCostInfoFactoryBase extends Object implements PathFindingNodeCostInfoFactoryBaseInterface
__global PathFindingNodeCostInfoFactoryBase__sinit = i64(0)
__global PathFindingNodeCostInfoFactoryBase__sv_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE = i64(0)
fn PathFindingNodeCostInfoFactoryBase__sget_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE() i64 {
    PathFindingNodeCostInfoFactoryBase__clinit()
    return PathFindingNodeCostInfoFactoryBase__sv_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE
}
fn PathFindingNodeCostInfoFactoryBase__sset_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE(v i64) i64 {
    PathFindingNodeCostInfoFactoryBase__clinit()
    PathFindingNodeCostInfoFactoryBase__sv_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE = v
    return v
}
fn PathFindingNodeCostInfoFactoryBase__clinit() i64 {
    if (PathFindingNodeCostInfoFactoryBase__sinit != 0) {
        return 0
    }
    PathFindingNodeCostInfoFactoryBase__sinit = 1
    Object__clinit()
    PathFindingNodeCostInfoFactoryBase__sv_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE = PathFindingNodeCostInfoFactoryBase__new_0()
    return 0
}
fn PathFindingNodeCostInfoFactoryBase__initFields(this i64) i64 {
    return 0
}
fn PathFindingNodeCostInfoFactoryBase__init_0(this i64) i64 {
    Object__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return PathFindingNodeCostInfoFactoryBase__initFields(this)
}
fn PathFindingNodeCostInfoFactoryBase__new_0() i64 {
    PathFindingNodeCostInfoFactoryBase__clinit()
    this := i64(jnew(jcid_PathFindingNodeCostInfoFactoryBase, jsize_PathFindingNodeCostInfoFactoryBase))
    PathFindingNodeCostInfoFactoryBase__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return this
}
fn PathFindingNodeCostInfoFactoryBase__m_create_5__pOOOLL(this i64, p_geographicMapInterface i64, p_comingFromGeographicMapCellPosition i64, p_geographicMapCellPosition i64, p_costFromStart i64, p_costToEnd i64) i64 {
    mut l_geographicMapInterface := i64(p_geographicMapInterface)
    mut l_comingFromGeographicMapCellPosition := i64(p_comingFromGeographicMapCellPosition)
    mut l_geographicMapCellPosition := i64(p_geographicMapCellPosition)
    mut l_costFromStart := i64(p_costFromStart)
    mut l_costToEnd := i64(p_costToEnd)
        jthrow(RuntimeException__new_0())
        if (jexc != 0) {
    return 0
    }
    return 0
}
fn PathFindingNodeCostInfoFactoryBase__m_getTotalCost_3__pOOO(this i64, p_geographicMapInterface i64, p_comingFromGeographicMapCellPosition i64, p_geographicMapCellPosition i64) i64 {
    mut l_geographicMapInterface := i64(p_geographicMapInterface)
    mut l_comingFromGeographicMapCellPosition := i64(p_comingFromGeographicMapCellPosition)
    mut l_geographicMapCellPosition := i64(p_geographicMapCellPosition)
        jthrow(RuntimeException__new_0())
        if (jexc != 0) {
    return 0
    }
    return 0
}

