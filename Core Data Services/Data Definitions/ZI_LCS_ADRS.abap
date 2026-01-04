@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Employee Address Info'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_LCS_ADRS 
as select from zdb_lcs_adrs
association [1..1] to ZI_LCS_COUNTRY_VH as _country on $projection.Country = _country.Country
association [1..1] to ZI_LCS_COUNTRY_LOGO as _country_logo on $projection.Country = _country_logo.Country
{
    key emplid as Emplid,
    street as Street,
    city as City,
    country as Country,
    
    _country.CountryName as CountryName,
    _country_logo.CountryLogoUrl as CountryLogoUrl,
    _country_logo.CountryWebLink as CountryWebLink
}
