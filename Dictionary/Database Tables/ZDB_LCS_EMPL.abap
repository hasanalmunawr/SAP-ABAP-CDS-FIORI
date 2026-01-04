@EndUserText.label : 'Employees - Basic Info'
@AbapCatalog.enhancement.category : #NOT_EXTENSIBLE
@AbapCatalog.tableCategory : #TRANSPARENT
@AbapCatalog.deliveryClass : #A
@AbapCatalog.dataMaintenance : #RESTRICTED
define table zdb_lcs_empl {

  key client  : abap.clnt not null;
  key emplid  : zde_empl_id not null;
  fname       : zhs_de_fname;
  lname       : zhs_de_lname;
  gender      : zhs_de_gender;
  designation : zhs_de_designation;

}