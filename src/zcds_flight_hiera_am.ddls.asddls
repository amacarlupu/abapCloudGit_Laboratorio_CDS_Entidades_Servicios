@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_ALLOWED
@EndUserText.label: 'CDS for Hierarchy'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZCDS_FLIGHT_HIERA_AM
  as select from /dmo/travel
  association [1..1] to ZCDS_FLIGHT_HIERA_AM as _Agency on _Agency.AgencyId = $projection.CustomerId
{
  key /dmo/travel.agency_id   as AgencyId,
      /dmo/travel.customer_id as CustomerId,
      _Agency
}
