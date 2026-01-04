@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Employee Project Info'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_LCS_PROJ 
as select from zdb_lcs_proj
association to parent ZI_LCS_EMPL as _empl
    on $projection.Emplid = _empl.Emplid

  composition [0..*] of ZI_LCS_SKIL as _skil
{
    key emplid as Emplid,
    key projid as Projid,
    project_name as ProjectName,
    project_type as ProjectType,
    
    // Project type text
    case project_type
        when 'IMP' then 'Implementation'
        when 'SUP' then 'Support'
        when 'NA' then 'Bench'
        else 'Others'
   end as PrTypeText,
    
   // Project Criticality Status
    case project_type
        when 'IMP' then 3
        when 'SUP' then 2
        when 'NA' then 1
        else 0
   end as PrCriticalityStatus,
    
    is_current as IsCurrent,
    duration as Duration,
    
    
    _empl,
    _skil
}
