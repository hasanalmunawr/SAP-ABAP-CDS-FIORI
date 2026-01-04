@EndUserText.label : 'Employees - Project Info'
@AbapCatalog.enhancement.category : #NOT_EXTENSIBLE
@AbapCatalog.tableCategory : #TRANSPARENT
@AbapCatalog.deliveryClass : #A
@AbapCatalog.dataMaintenance : #RESTRICTED
define table zdb_lcs_proj {

  key client   : abap.clnt not null;
  key emplid   : abap.char(4) not null;
  key projid   : abap.char(10) not null;
  project_name : abap.char(20);
  project_type : abap.char(3);
  is_current   : abap.char(1);
  duration     : abap.numc(2);

}