-- | Graph operations (re-export hub).
-- Build, merge, query, and diff knowledge graphs.
-- 
-- This module re-exports everything from sub-modules for backward compatibility.
-- Sub-modules: Core, Query, Analysis, Diff, FGL, Index.
module Graphos.Graph
  ( -- * Types
    Graph(..)

    -- * Construction
  , buildGraph
  , buildGraphWithStats
  , buildGraphStats
  , buildGraphCounts
  , edgeDropCounts
  , unknownEndpointDropCount
  , duplicateKeyDropCount
  , mergeExtractions
  , mergeGraphs
  , addEdges
  
    -- * Queries
  , godNodes
  , neighbors
  , degree
  , shortestPath
  , shortestPathReachable
  , breadthFirstSearch
  , depthFirstSearch
  , stronglyConnectedComponents
  , cond
  , isAcyclicDirected
  , connectedComponents
  , weaklyConnectedComponents
  , isolatedNodes
  , hasCycleUndirected
  , subgraph
  , deleteNodeIncident
  
    -- * Advanced queries (fgl-powered)
  , articulationPoints
  , biconnectedComponents
  , dominators
  
    -- * Analysis helpers
  , isFileNode
  , isConceptNode
  , isGeneratedOrVendoredNode
  , makeStubNode
  , makeFileLevelNode
  , edgeBetweenness
  , edgeBetweennessWith
  , defaultMaxSampledSources
  , defaultExactBetweennessNodeCap
  
    -- * Diff
  , graphDiff
  ) where

import Graphos.Graph.Core (Graph(..), buildGraph, buildGraphWithStats, buildGraphStats, buildGraphCounts, edgeDropCounts, unknownEndpointDropCount, duplicateKeyDropCount, mergeExtractions, mergeGraphs, addEdges, isFileNode, isConceptNode, isGeneratedOrVendoredNode, makeStubNode, makeFileLevelNode)
import Graphos.Graph.Query (neighbors, degree, shortestPath, shortestPathReachable, breadthFirstSearch, depthFirstSearch, stronglyConnectedComponents, cond, isAcyclicDirected, connectedComponents, weaklyConnectedComponents, isolatedNodes, hasCycleUndirected, subgraph)
import Graphos.Graph.Mutation (deleteNodeIncident)
import Graphos.Graph.Analysis (godNodes, articulationPoints, biconnectedComponents, dominators, edgeBetweenness, edgeBetweennessWith, defaultMaxSampledSources, defaultExactBetweennessNodeCap)
import Graphos.Graph.Diff (graphDiff)