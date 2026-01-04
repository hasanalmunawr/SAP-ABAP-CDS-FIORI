@EndUserText.label : 'Country'
@AbapCatalog.enhancement.category : #NOT_EXTENSIBLE
@AbapCatalog.tableCategory : #TRANSPARENT
@AbapCatalog.deliveryClass : #A
@AbapCatalog.dataMaintenance : #RESTRICTED
define table zdb_lcs_country {

  key client  : abap.clnt not null;
  key country : abap.char(15) not null;
  logo_url    : abap.char(256);
  web_link    : abap.char(256);

}