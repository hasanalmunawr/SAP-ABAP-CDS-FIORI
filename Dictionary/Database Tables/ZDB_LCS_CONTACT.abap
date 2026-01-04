@EndUserText.label : 'Employees - Contact Info'
@AbapCatalog.enhancement.category : #NOT_EXTENSIBLE
@AbapCatalog.tableCategory : #TRANSPARENT
@AbapCatalog.deliveryClass : #A
@AbapCatalog.dataMaintenance : #RESTRICTED
define table zdb_lcs_cont {

  key client    : abap.clnt not null;
  key emplid    : abap.char(4) not null;
  phone_num     : abap.numc(10);
  alt_phone_num : abap.numc(10);
  email_id      : abap.char(40);
  alt_email_id  : abap.char(40);

}