@AccessControl.authorizationCheck: #NOT_ALLOWED
define hierarchy ZCDS_MOD_FLIGHT_HIER_AM
  as parent child hierarchy(
    source ZCDS_FLIGHT_HIERA_AM
    child to parent association _Agency
    start where
      AgencyId <> '000000'
    siblings order by
      AgencyId
    multiple parents allowed
    orphans ignore
    cycles breakup
    //    generate spantree
    cache on
  )
{
  key AgencyId,
      CustomerId,
      $node.parent_id             as ParentId,
      $node.node_id               as NodeId,
      $node.hierarchy_is_cycle    as HIsCycle,
      $node.hierarchy_is_orphan   as HIsOrphan,
      $node.hierarchy_level       as HLevel,
      $node.hierarchy_parent_rank as HParentRank,
      $node.hierarchy_rank        as HRank,
      $node.hierarchy_tree_size   as HTreeSize
}
