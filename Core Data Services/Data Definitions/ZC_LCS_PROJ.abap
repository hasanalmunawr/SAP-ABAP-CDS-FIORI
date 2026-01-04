@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumtion View - Employee Project'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZC_LCS_PROJ 
as select from ZI_LCS_PROJ

{
    key Emplid,
    key Projid,
    ProjectName,
    @ObjectModel.text.element: [ 'PrTypeText' ]
    ProjectType,
    PrTypeText,
    PrCriticalityStatus,
    IsCurrent,
    Duration,
    
    _skil
   
}
