@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Association to Parent'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZCDS_CUST_BOOK_AM
  as select from /dmo/booking
  association to parent ZCDS_CUSTOMER_ROOT_AM as _Customer on _Customer.CustomerId = $projection.CustomerId
{
  key customer_id as CustomerId,
  key travel_id   as TravelId,
  key booking_id  as BookingId,
      _Customer
}
