@EndUserText.label: 'CDS Custom Entitty'
@ObjectModel.query.implementedBy: 'ABAP:ZCL_CUSTOM_DETAIL_AM'
define custom entity ZCDS_CUSTOM_DETAIL_AM
  // with parameters parameter_name : parameter_type
{
  key customer_id   : /dmo/customer_id;
      phone_number  : /dmo/phone_number;
      email_address : /dmo/email_address;
}
