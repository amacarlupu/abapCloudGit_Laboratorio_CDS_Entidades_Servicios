@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection - Contract Type Interface'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZCDS_CUST_PROJ_AM
  provider contract transactional_interface
  as projection on ZCDS_CUSTOMER_ROOT_AM
{
  key CustomerId,
      FirstName,
      LastName,
      City,
      /* Associations */
      _Airport,
      _Booking : redirected to composition child ZCDS_CHILD_PROJ_AM
}
