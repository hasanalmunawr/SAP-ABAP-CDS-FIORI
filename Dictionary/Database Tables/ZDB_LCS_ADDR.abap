@EndUserText.label : 'Employees - Address Info'
@AbapCatalog.enhancement.category : #NOT_EXTENSIBLE
@AbapCatalog.tableCategory : #TRANSPARENT
@AbapCatalog.deliveryClass : #A
@AbapCatalog.dataMaintenance : #RESTRICTED
define table zdb_lcs_adrs {

  key client : abap.clnt not null;
  key emplid : abap.char(4) not null;
  street     : abap.char(10);
  city       : abap.char(10);
  country    : abap.char(15);

}