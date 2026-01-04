@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Employee Basic Info'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_LCS_EMPL 
as select from zdb_lcs_empl
association [1..1] to ZI_LCS_CONT as _cont on $projection.Emplid = _cont.Emplid
association [1..1] to ZI_LCS_ADRS as _addr on $projection.Emplid = _addr.Emplid
composition [0..*] of ZI_LCS_PROJ as _proj
{
    key emplid as Emplid,
    fname as Fname,
    lname as Lname,
    gender as Gender,
    designation as Designation,
    concat_with_space(fname, lname, 1) as FullName,
    
    _cont,
    _addr,
    _proj
}
