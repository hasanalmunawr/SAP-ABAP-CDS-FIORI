@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Country List Logo'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_LCS_COUNTRY_LOGO as select from zdb_lcs_country
{
    key country as Country,
    logo_url as CountryLogoUrl,
    web_link as CountryWebLink
    
}
