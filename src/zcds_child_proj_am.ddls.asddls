@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection - Child Interface'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZCDS_CHILD_PROJ_AM
  as projection on ZCDS_CUST_BOOK_AM
{
  key CustomerId,
  key TravelId,
  key BookingId,
      /* Associations */
      _Customer: redirected to parent ZCDS_CUST_PROJ_AM
}
