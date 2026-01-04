@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumtion View - Employee Skill'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZC_LCS_SKIL 
as select from ZI_LCS_SKIL
{
    key Emplid,
    key Projid,
    key Skillid,
    SkillLevel,
    IsPrimary,
    IsCertified
}
