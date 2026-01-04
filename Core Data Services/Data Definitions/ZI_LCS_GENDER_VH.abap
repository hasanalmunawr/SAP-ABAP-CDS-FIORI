@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Gender List'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType: {
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@ObjectModel.resultSet.sizeCategory: #XS
define view entity ZI_LCS_GENDER_VH 
as select from DDCDS_CUSTOMER_DOMAIN_VALUE_T( p_domain_name : 'ZHS_DOM_GENDER' )
// DD07T 
{
   
    //key domain_name,
    //key value_position,
    //key language,
    
    @UI.textArrangement: #TEXT_ONLY
    @ObjectModel.text.element: [ 'GenderText' ]
    key value_low   as GenderCode,
    text            as GenderText
}
where language = $session.system_language
