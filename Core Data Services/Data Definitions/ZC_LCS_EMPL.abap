@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Component View - Employee Basic Inco'
@Metadata.allowExtensions: true
define root view entity ZC_LCS_EMPL as select from ZI_LCS_EMPL
{
    key Emplid,
    Fname,
    Lname,
    Gender,
    Designation,
    FullName,
    
    // Contact Info
    _cont.PhoneNum,
    _cont.AltPhoneNum,
    _cont.EmailId,
    _cont.AltEmailId,
    
    // Address Info
    _addr.Street,
    _addr.City,
    
    @ObjectModel.text.element: [ 'CountryName' ]
    _addr.Country,
    _addr.CountryName,
    @Semantics.imageUrl: true
    _addr.CountryLogoUrl,
    _addr.CountryWebLink,
    
    _proj
    
    
}
