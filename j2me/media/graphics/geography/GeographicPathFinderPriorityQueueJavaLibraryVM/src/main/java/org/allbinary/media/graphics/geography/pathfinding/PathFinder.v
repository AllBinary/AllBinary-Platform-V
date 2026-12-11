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

// jclass PathFinder extends GeographicPathFinderBase
// jfield PathFinder logUtil basicArrayListUtil mathUtil openPriorityQueue closedSet geographicMapInterface costArray
__global PathFinder__sinit = i64(0)
fn PathFinder__clinit() i64 {
    if (PathFinder__sinit != 0) {
        return 0
    }
    PathFinder__sinit = 1
    GeographicPathFinderBase__clinit()
    return 0
}
fn PathFinder__initFields(this i64) i64 {
    PathFinder__uset_logUtil(this, LogUtil__s_getInstance_0())
    if (jexc != 0) {
        return 0
    }
    PathFinder__uset_basicArrayListUtil(this, BasicArrayListUtil__s_getInstance_0())
    if (jexc != 0) {
        return 0
    }
    PathFinder__uset_mathUtil(this, MathUtil__s_getInstance_0())
    if (jexc != 0) {
        return 0
    }
    PathFinder__uset_openPriorityQueue(this, ABPriorityQueue__new_0())
    if (jexc != 0) {
        return 0
    }
    PathFinder__uset_closedSet(this, ABHashSet__new_0())
    if (jexc != 0) {
        return 0
    }
    PathFinder__uset_geographicMapInterface(this, jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))
    if (jexc != 0) {
        return 0
    }
    PathFinder__uset_costArray(this, PathFindingNodeCost__sget_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY())
    if (jexc != 0) {
        return 0
    }
    return 0
}
fn PathFinder__init_0(this i64) i64 {
    GeographicPathFinderBase__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return PathFinder__initFields(this)
}
fn PathFinder__new_0() i64 {
    PathFinder__clinit()
    this := i64(jnew(jcid_PathFinder, jsize_PathFinder))
    PathFinder__init_0(this)
    if (jexc != 0) {
        return 0
    }
    return this
}
fn PathFinder__m_init_1__pO(this i64, p_geographicMapInterface i64) i64 {
    mut l_geographicMapInterface := i64(p_geographicMapInterface)
        PathFinder__uset_geographicMapInterface(this, l_geographicMapInterface)
        mut l_tiledLayer := i64(jm_getAllBinaryTiledLayer_0(l_geographicMapInterface))
        if (jexc != 0) {
    return 0
    }
        PathFinder__uset_costArray(this, jr_newArray2(jm_getColumns_0(l_tiledLayer), jm_getRows_0(l_tiledLayer)))
        if (jexc != 0) {
    return 0
    }
        mut l_basicGeographicMapCellPositionFactory := i64(jm_getGeographicMapCellPositionFactory_0(l_geographicMapInterface))
        if (jexc != 0) {
    return 0
    }
        mut l_node := i64(0)
        mut l_sizeX := i64(jr_alen(PathFinder__uget_costArray(this)))
        mut l_sizeY := i64(jr_alen(jr_aget(PathFinder__uget_costArray(this), 0)))
        if (jexc != 0) {
    return 0
    }
        {
            mut l_column := i64(0)
            mut jfirst_N71817 := true
            for {
                if (!jfirst_N71817) {
                    l_column = ji(l_column + 1)
                }
                jfirst_N71817 = false
                if (!jt(jb(l_column < l_sizeX))) {
                    break
                }
            {
                mut l_row := i64(0)
                mut jfirst_N71825 := true
                for {
                    if (!jfirst_N71825) {
                        l_row = ji(l_row + 1)
                    }
                    jfirst_N71825 = false
                    if (!jt(jb(l_row < l_sizeY))) {
                        break
                    }
                mut l_geographicMapCellType := i64(jm_getCellTypeAt_1__hU(l_geographicMapInterface, jm_getAt_2__hII(l_basicGeographicMapCellPositionFactory, l_column, l_row)))
                if (jexc != 0) {
    break
    }
                mut l_raceTrackGeographicMapCellType := i64(l_geographicMapCellType)
                l_node = PathFindingNodeCost__new_3(jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()), jm_getAt_2__hII(l_basicGeographicMapCellPositionFactory, l_column, l_row), PathFindingNodeCostInfo__new_2(jm_getTravelCost_0(l_raceTrackGeographicMapCellType), (-1)))
                if (jexc != 0) {
    break
    }
                jr_aset(jr_aget(PathFinder__uget_costArray(this), l_column), l_row, l_node)
                if (jexc != 0) {
    break
    }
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
    return 0
}
fn PathFinder__m_searchTotalPath_3__pOOI(this i64, p_startPathFindingNodeList i64, p_endPathFindingNodeList i64, p_totalPaths i64) i64 {
    mut l_startPathFindingNodeList := i64(p_startPathFindingNodeList)
    mut l_endPathFindingNodeList := i64(p_endPathFindingNodeList)
    mut l_totalPaths := i64(p_totalPaths)
        for {
            return jm_search_2__hOO__xPathFindingNode_PathFindingNode(this, jm_get_1__hI(l_startPathFindingNodeList, 0), jm_get_1__hI(l_endPathFindingNodeList, 0))
        }
        if (jexc != 0 && (jr_catch(jcid_Exception))) {
            mut l_e := i64(jexc)
            jexc = 0
            mut l_commonStrings := i64(CommonStrings__s_getInstance_0())
            if (jexc != 0) {
    return 0
    }
            jm_put_4__hSOSU(PathFinder__uget_logUtil(this), jgetf_EXCEPTION(l_commonStrings), this, jr_str('search'), l_e)
            if (jexc != 0) {
    return 0
    }
            return jm_getImmutableInstance_0(PathFinder__uget_basicArrayListUtil(this))
        }
        if (jexc != 0) {
    return 0
    }
    return 0
}
fn PathFinder__m_searchTotalPathN_4__pOOIO(this i64, p_startPathFindingNodeList i64, p_endPathFindingNodeList i64, p_totalPaths i64, p_multipassState i64) i64 {
    mut l_startPathFindingNodeList := i64(p_startPathFindingNodeList)
    mut l_endPathFindingNodeList := i64(p_endPathFindingNodeList)
    mut l_totalPaths := i64(p_totalPaths)
    mut l_multipassState := i64(p_multipassState)
        if jt(jb(jgetf_step(l_multipassState) == 0)) {
            jsetf_step(l_multipassState, ji(jgetf_step(l_multipassState) + 1))
        } else if jt(jb(jgetf_step(l_multipassState) == 1)) {
            jm_searchStart_3__hOOO__xPathFindingNode_PathFindingNode_MultipassState(this, jm_get_1__hI(l_startPathFindingNodeList, 0), jm_get_1__hI(l_endPathFindingNodeList, 0), l_multipassState)
            if (jexc != 0) {
    return 0
    }
        } else if jt(jb(jgetf_step(l_multipassState) == 2)) {
            return jm_searchN_3__hOOO__xPathFindingNode_PathFindingNode_MultipassState(this, jm_get_1__hI(l_startPathFindingNodeList, 0), jm_get_1__hI(l_endPathFindingNodeList, 0), l_multipassState)
        }
        return jm_getImmutableInstance_0(PathFinder__uget_basicArrayListUtil(this))
}
fn PathFinder__m_search_2__pOO(this i64, p_startPathFindingNode i64, p_endPathFindingNode i64) i64 {
    mut l_startPathFindingNode := i64(p_startPathFindingNode)
    mut l_endPathFindingNode := i64(p_endPathFindingNode)
        mut l_list := i64(jm_findPath_2__hUU(this, jgetf_geographicMapCellPosition(l_startPathFindingNode), jgetf_geographicMapCellPosition(l_endPathFindingNode)))
        if (jexc != 0) {
    return 0
    }
        mut l_pathList := i64(BasicArrayListD__new_0())
        if (jexc != 0) {
    return 0
    }
        jm_add_1__hO__xBasicArrayList(l_pathList, l_list)
        if (jexc != 0) {
    return 0
    }
        return l_pathList
}
fn PathFinder__m_searchStart_3__pOOO(this i64, p_startPathFindingNode i64, p_endPathFindingNode i64, p_multipassState i64) i64 {
    mut l_startPathFindingNode := i64(p_startPathFindingNode)
    mut l_endPathFindingNode := i64(p_endPathFindingNode)
    mut l_multipassState := i64(p_multipassState)
        jm_findPathStart_3__hUUO(this, jgetf_geographicMapCellPosition(l_startPathFindingNode), jgetf_geographicMapCellPosition(l_endPathFindingNode), l_multipassState)
        if (jexc != 0) {
    return 0
    }
    return 0
}
fn PathFinder__m_searchN_3__pOOO(this i64, p_startPathFindingNode i64, p_endPathFindingNode i64, p_multipassState i64) i64 {
    mut l_startPathFindingNode := i64(p_startPathFindingNode)
    mut l_endPathFindingNode := i64(p_endPathFindingNode)
    mut l_multipassState := i64(p_multipassState)
        mut l_list := i64(jm_findPathEnd_3__hUUO(this, jgetf_geographicMapCellPosition(l_startPathFindingNode), jgetf_geographicMapCellPosition(l_endPathFindingNode), l_multipassState))
        if (jexc != 0) {
    return 0
    }
        if jt(jb(l_list == 0)) {
            return jm_getImmutableInstance_0(PathFinder__uget_basicArrayListUtil(this))
        }
        mut l_pathList := i64(BasicArrayListD__new_0())
        if (jexc != 0) {
    return 0
    }
        jm_add_1__hO__xBasicArrayList(l_pathList, l_list)
        if (jexc != 0) {
    return 0
    }
        jsetf_iteration(l_multipassState, 0)
        jsetf_step(l_multipassState, 0)
        return l_pathList
}
fn PathFinder__m_findPath_2__pOO(this i64, p_start i64, p_target i64) i64 {
    mut l_start := i64(p_start)
    mut l_target := i64(p_target)
        jm_clear_0(PathFinder__uget_openPriorityQueue(this))
        if (jexc != 0) {
    return 0
    }
        jm_clear_0(PathFinder__uget_closedSet(this))
        if (jexc != 0) {
    return 0
    }
        mut l_discoveryCalculation := i64(0)
        mut l_node := i64(0)
        mut l_targetColumn := i64(jm_getColumn_0(l_target))
        if (jexc != 0) {
    return 0
    }
        mut l_targetRow := i64(jm_getRow_0(l_target))
        if (jexc != 0) {
    return 0
    }
        mut l_sizeX := i64(jr_alen(PathFinder__uget_costArray(this)))
        mut l_sizeY := i64(jr_alen(jr_aget(PathFinder__uget_costArray(this), 0)))
        if (jexc != 0) {
    return 0
    }
        {
            mut l_column := i64(0)
            mut jfirst_N74381 := true
            for {
                if (!jfirst_N74381) {
                    l_column = ji(l_column + 1)
                }
                jfirst_N74381 = false
                if (!jt(jb(l_column < l_sizeX))) {
                    break
                }
            {
                mut l_row := i64(0)
                mut jfirst_N74389 := true
                for {
                    if (!jfirst_N74389) {
                        l_row = ji(l_row + 1)
                    }
                    jfirst_N74389 = false
                    if (!jt(jb(l_row < l_sizeY))) {
                        break
                    }
                l_discoveryCalculation = jladd(jm_abs_1__hI(PathFinder__uget_mathUtil(this), ji(l_column - l_targetColumn)), jm_abs_1__hI(PathFinder__uget_mathUtil(this), ji(l_row - l_targetRow)))
                if (jexc != 0) {
    break
    }
                l_node = jr_aget(jr_aget(PathFinder__uget_costArray(this), l_column), l_row)
                if (jexc != 0) {
    break
    }
                jsetf_totalCostP(jgetf_pathFindingNodeCostInfoP(l_node), 0)
                jsetf_costToEndP(jgetf_pathFindingNodeCostInfoP(l_node), l_discoveryCalculation)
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
        mut l_startNode := i64(jr_aget(jr_aget(PathFinder__uget_costArray(this), jm_getColumn_0(l_start)), jm_getRow_0(l_start)))
        if (jexc != 0) {
    return 0
    }
        jm_add_1__hO__xPathFindingNodeCost(PathFinder__uget_openPriorityQueue(this), l_startNode)
        if (jexc != 0) {
    return 0
    }
        mut l_geographicMapInterface := i64(PathFinder__uget_geographicMapInterface(this))
        mut l_basicGeographicMapCellPositionFactory := i64(jm_getGeographicMapCellPositionFactory_0(l_geographicMapInterface))
        if (jexc != 0) {
    return 0
    }
        mut l_allBinaryTiledLayer := i64(jm_getAllBinaryTiledLayer_0(l_geographicMapInterface))
        if (jexc != 0) {
    return 0
    }
        mut l_targetNode := i64(jr_aget(jr_aget(PathFinder__uget_costArray(this), jm_getColumn_0(l_target)), jm_getRow_0(l_target)))
        if (jexc != 0) {
    return 0
    }
        mut l_current := i64(0)
        mut jfirst_N75163 := true
        for {
            if (!jfirst_N75163 && !jt(jnot(jm_isEmpty_0(PathFinder__uget_openPriorityQueue(this))))) {
                break
            }
            jfirst_N75163 = false
            l_current = jm_poll_0(PathFinder__uget_openPriorityQueue(this))
            if (jexc != 0) {
    break
    }
            jm_add_1__hO__xPathFindingNodeCost(PathFinder__uget_closedSet(this), l_current)
            if (jexc != 0) {
    break
    }
            if jt(jm_equals_1__hO__xPathFindingNodeCost(l_current, l_targetNode)) {
                return jm_extractPath_2__hOO__xGeographicMapCellPosition_PathFindingNodeCost(this, l_start, l_current)
            }
            mut l_neighbor := i64(0)
            mut l_neighborInfo := i64(0)
            mut l_calculatedCost := i64(0)
            {
                mut l_column := i64(ji(jm_getColumn_0(jgetf_geographicMapCellPosition(l_current)) - 1))
                mut jfirst_N75390 := true
                for {
                    if (!jfirst_N75390) {
                        l_column = ji(l_column + 1)
                    }
                    jfirst_N75390 = false
                    if (!jt(jb(l_column < ji(jm_getColumn_0(jgetf_geographicMapCellPosition(l_current)) + 2)))) {
                        break
                    }
                {
                    mut l_row := i64(ji(jm_getRow_0(jgetf_geographicMapCellPosition(l_current)) - 1))
                    mut jfirst_N75398 := true
                    for {
                        if (!jfirst_N75398) {
                            l_row = ji(l_row + 1)
                        }
                        jfirst_N75398 = false
                        if (!jt(jb(l_row < ji(jm_getRow_0(jgetf_geographicMapCellPosition(l_current)) + 2)))) {
                            break
                        }
                    if jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(l_column > 0)) && jt(jb(l_row > 0)))) && jt(jb(l_column < jm_getColumns_0(l_allBinaryTiledLayer))))) && jt(jb(l_row < jm_getRows_0(l_allBinaryTiledLayer))))) && jt(jm_isOnMap_1__hU(l_geographicMapInterface, jm_getAt_2__hII(l_basicGeographicMapCellPositionFactory, l_column, l_row))))) {
                        l_neighbor = jr_aget(jr_aget(PathFinder__uget_costArray(this), l_column), l_row)
                        if (jexc != 0) {
    break
    }
                        if jt(jm_contains_1__hO__xPathFindingNodeCost(PathFinder__uget_closedSet(this), l_neighbor)) {
                            continue
                        }
                        l_neighborInfo = jgetf_pathFindingNodeCostInfoP(l_neighbor)
                        l_calculatedCost = jladd(jladd(jgetf_costToEndP(l_neighborInfo), jgetf_costFromStartP(l_neighborInfo)), jgetf_totalCostP(jgetf_pathFindingNodeCostInfoP(l_current)))
                        if jt(jb(jt(jb(l_calculatedCost < jgetf_totalCostP(l_neighborInfo))) || jt(jnot(jm_contains_1__hO__xPathFindingNodeCost(PathFinder__uget_openPriorityQueue(this), l_neighbor))))) {
                            jsetf_totalCostP(l_neighborInfo, l_calculatedCost)
                            jsetf_parent(l_neighbor, l_current)
                            if jt(jnot(jm_contains_1__hO__xPathFindingNodeCost(PathFinder__uget_openPriorityQueue(this), l_neighbor))) {
                                if jt(jm_isOfFourDirections_2__hUU(l_geographicMapInterface, jgetf_geographicMapCellPosition(l_current), jgetf_geographicMapCellPosition(l_neighbor))) {
                                    jm_add_1__hO__xPathFindingNodeCost(PathFinder__uget_openPriorityQueue(this), l_neighbor)
                                    if (jexc != 0) {
    break
    }
                                }
                            }
                        }
                    }
                    }
                }
                if (jexc != 0) {
    break
    }
                }
            }
            if (jexc != 0) {
    break
    }
        }
        if (jexc != 0) {
    return 0
    }
        jthrow(RuntimeException__new_0())
        if (jexc != 0) {
    return 0
    }
    return 0
}
fn PathFinder__m_findPathStart_3__pOOO(this i64, p_start i64, p_target i64, p_multipassState i64) i64 {
    mut l_start := i64(p_start)
    mut l_target := i64(p_target)
    mut l_multipassState := i64(p_multipassState)
        jm_clear_0(PathFinder__uget_openPriorityQueue(this))
        if (jexc != 0) {
    return 0
    }
        jm_clear_0(PathFinder__uget_closedSet(this))
        if (jexc != 0) {
    return 0
    }
        mut l_discoveryCalculation := i64(0)
        mut l_node := i64(0)
        mut l_targetColumn := i64(jm_getColumn_0(l_target))
        if (jexc != 0) {
    return 0
    }
        mut l_targetRow := i64(jm_getRow_0(l_target))
        if (jexc != 0) {
    return 0
    }
        mut l_sizeX := i64(jr_alen(PathFinder__uget_costArray(this)))
        mut l_sizeY := i64(jr_alen(jr_aget(PathFinder__uget_costArray(this), 0)))
        if (jexc != 0) {
    return 0
    }
        {
            mut l_column := i64(0)
            mut jfirst_N76756 := true
            for {
                if (!jfirst_N76756) {
                    l_column = ji(l_column + 1)
                }
                jfirst_N76756 = false
                if (!jt(jb(l_column < l_sizeX))) {
                    break
                }
            {
                mut l_row := i64(0)
                mut jfirst_N76764 := true
                for {
                    if (!jfirst_N76764) {
                        l_row = ji(l_row + 1)
                    }
                    jfirst_N76764 = false
                    if (!jt(jb(l_row < l_sizeY))) {
                        break
                    }
                l_discoveryCalculation = jladd(jm_abs_1__hI(PathFinder__uget_mathUtil(this), ji(l_column - l_targetColumn)), jm_abs_1__hI(PathFinder__uget_mathUtil(this), ji(l_row - l_targetRow)))
                if (jexc != 0) {
    break
    }
                l_node = jr_aget(jr_aget(PathFinder__uget_costArray(this), l_column), l_row)
                if (jexc != 0) {
    break
    }
                jsetf_totalCostP(jgetf_pathFindingNodeCostInfoP(l_node), 0)
                jsetf_costToEndP(jgetf_pathFindingNodeCostInfoP(l_node), l_discoveryCalculation)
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
        mut l_startNode := i64(jr_aget(jr_aget(PathFinder__uget_costArray(this), jm_getColumn_0(l_start)), jm_getRow_0(l_start)))
        if (jexc != 0) {
    return 0
    }
        jm_add_1__hO__xPathFindingNodeCost(PathFinder__uget_openPriorityQueue(this), l_startNode)
        if (jexc != 0) {
    return 0
    }
        jsetf_step(l_multipassState, ji(jgetf_step(l_multipassState) + 1))
    return 0
}
fn PathFinder__m_findPathEnd_3__pOOO(this i64, p_start i64, p_target i64, p_multipassState i64) i64 {
    mut l_start := i64(p_start)
    mut l_target := i64(p_target)
    mut l_multipassState := i64(p_multipassState)
        mut l_geographicMapInterface := i64(PathFinder__uget_geographicMapInterface(this))
        mut l_basicGeographicMapCellPositionFactory := i64(jm_getGeographicMapCellPositionFactory_0(l_geographicMapInterface))
        if (jexc != 0) {
    return 0
    }
        mut l_allBinaryTiledLayer := i64(jm_getAllBinaryTiledLayer_0(l_geographicMapInterface))
        if (jexc != 0) {
    return 0
    }
        mut l_targetNode := i64(jr_aget(jr_aget(PathFinder__uget_costArray(this), jm_getColumn_0(l_target)), jm_getRow_0(l_target)))
        if (jexc != 0) {
    return 0
    }
        mut l_current := i64(0)
        mut l_total := i64(0)
        mut jfirst_N77709 := true
        for {
            if (!jfirst_N77709 && !jt(jnot(jm_isEmpty_0(PathFinder__uget_openPriorityQueue(this))))) {
                break
            }
            jfirst_N77709 = false
            l_current = jm_poll_0(PathFinder__uget_openPriorityQueue(this))
            if (jexc != 0) {
    break
    }
            jm_add_1__hO__xPathFindingNodeCost(PathFinder__uget_closedSet(this), l_current)
            if (jexc != 0) {
    break
    }
            if jt(jm_equals_1__hO__xPathFindingNodeCost(l_current, l_targetNode)) {
                return jm_extractPath_2__hOO__xGeographicMapCellPosition_PathFindingNodeCost(this, l_start, l_current)
            }
            mut l_neighbor := i64(0)
            mut l_neighborInfo := i64(0)
            mut l_calculatedCost := i64(0)
            {
                mut l_column := i64(ji(jm_getColumn_0(jgetf_geographicMapCellPosition(l_current)) - 1))
                mut jfirst_N77936 := true
                for {
                    if (!jfirst_N77936) {
                        l_column = ji(l_column + 1)
                    }
                    jfirst_N77936 = false
                    if (!jt(jb(l_column < ji(jm_getColumn_0(jgetf_geographicMapCellPosition(l_current)) + 2)))) {
                        break
                    }
                {
                    mut l_row := i64(ji(jm_getRow_0(jgetf_geographicMapCellPosition(l_current)) - 1))
                    mut jfirst_N77944 := true
                    for {
                        if (!jfirst_N77944) {
                            l_row = ji(l_row + 1)
                        }
                        jfirst_N77944 = false
                        if (!jt(jb(l_row < ji(jm_getRow_0(jgetf_geographicMapCellPosition(l_current)) + 2)))) {
                            break
                        }
                    if jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(l_column > 0)) && jt(jb(l_row > 0)))) && jt(jb(l_column < jm_getColumns_0(l_allBinaryTiledLayer))))) && jt(jb(l_row < jm_getRows_0(l_allBinaryTiledLayer))))) && jt(jm_isOnMap_1__hU(l_geographicMapInterface, jm_getAt_2__hII(l_basicGeographicMapCellPositionFactory, l_column, l_row))))) {
                        l_neighbor = jr_aget(jr_aget(PathFinder__uget_costArray(this), l_column), l_row)
                        if (jexc != 0) {
    break
    }
                        if jt(jm_contains_1__hO__xPathFindingNodeCost(PathFinder__uget_closedSet(this), l_neighbor)) {
                            continue
                        }
                        l_neighborInfo = jgetf_pathFindingNodeCostInfoP(l_neighbor)
                        l_calculatedCost = jladd(jladd(jgetf_costToEndP(l_neighborInfo), jgetf_costFromStartP(l_neighborInfo)), jgetf_totalCostP(jgetf_pathFindingNodeCostInfoP(l_current)))
                        if jt(jb(jt(jb(l_calculatedCost < jgetf_totalCostP(l_neighborInfo))) || jt(jnot(jm_contains_1__hO__xPathFindingNodeCost(PathFinder__uget_openPriorityQueue(this), l_neighbor))))) {
                            jsetf_totalCostP(l_neighborInfo, l_calculatedCost)
                            jsetf_parent(l_neighbor, l_current)
                            if jt(jnot(jm_contains_1__hO__xPathFindingNodeCost(PathFinder__uget_openPriorityQueue(this), l_neighbor))) {
                                if jt(jm_isOfFourDirections_2__hUU(l_geographicMapInterface, jgetf_geographicMapCellPosition(l_current), jgetf_geographicMapCellPosition(l_neighbor))) {
                                    jm_add_1__hO__xPathFindingNodeCost(PathFinder__uget_openPriorityQueue(this), l_neighbor)
                                    if (jexc != 0) {
    break
    }
                                }
                            }
                        }
                    }
                    }
                }
                if (jexc != 0) {
    break
    }
                }
            }
            if (jexc != 0) {
    break
    }
            l_total = ji(l_total + 1)
            if jt(jb(l_total > 10)) {
                return jm_getImmutableInstance_0(PathFinder__uget_basicArrayListUtil(this))
            }
        }
        if (jexc != 0) {
    return 0
    }
        jthrow(RuntimeException__new_0())
        if (jexc != 0) {
    return 0
    }
    return 0
}
fn PathFinder__m_extractPath_2__pOO(this i64, p_start i64, p_current i64) i64 {
    mut l_start := i64(p_start)
    mut l_current := i64(p_current)
        mut l_path := i64(BasicArrayListD__new_0())
        if (jexc != 0) {
    return 0
    }
        for jt(jb(jgetf_parent(l_current) != jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            jm_add_1__hU(l_path, jgetf_geographicMapCellPosition(l_current))
            if (jexc != 0) {
    break
    }
            l_current = jgetf_parent(l_current)
        }
        if (jexc != 0) {
    return 0
    }
        jm_add_1__hO__xGeographicMapCellPosition(l_path, l_start)
        if (jexc != 0) {
    return 0
    }
        jm_reverse_1__hO__xBasicArrayList(PathFinder__uget_basicArrayListUtil(this), l_path)
        if (jexc != 0) {
    return 0
    }
        return l_path
}

