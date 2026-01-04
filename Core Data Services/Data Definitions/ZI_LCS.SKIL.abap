@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Employee Skill Info'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_LCS_SKIL 
as select from zdb_lcs_skil
 association to parent ZI_LCS_PROJ as _proj
    on $projection.Emplid = _proj.Emplid
   and $projection.Projid = _proj.Projid
{
    key emplid as Emplid,
    key projid as Projid,
    key skillid as Skillid,
    skill_level as SkillLevel,
    is_primary as IsPrimary,
    is_certified as IsCertified,
    
    _proj
}
