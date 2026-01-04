@EndUserText.label : 'Employees - Skill Info'
@AbapCatalog.enhancement.category : #NOT_EXTENSIBLE
@AbapCatalog.tableCategory : #TRANSPARENT
@AbapCatalog.deliveryClass : #A
@AbapCatalog.dataMaintenance : #RESTRICTED
define table zdb_lcs_skil {

  key client   : abap.clnt not null;
  key emplid   : abap.char(4) not null;
  key projid   : abap.char(10) not null;
  key skillid  : abap.char(10) not null;
  skill_level  : abap.char(15);
  is_primary   : abap.char(1);
  is_certified : abap.char(1);

}