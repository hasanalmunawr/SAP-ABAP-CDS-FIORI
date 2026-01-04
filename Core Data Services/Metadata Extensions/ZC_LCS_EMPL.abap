@Metadata.layer: #CORE
@UI.headerInfo: { 
                  typeName: 'Employee',
                  typeNamePlural: 'Employees' ,
                  title: { value: 'Emplid' },
                  description: { value: 'FullName'}
                  }
@Search.searchable: true
annotate entity ZC_LCS_EMPL
    with 
{
   // Facet-1: Basic Info
    @UI.facet: [
    
    -- Header Area Facet
    { position: 10, purpose: #HEADER, type: #DATAPOINT_REFERENCE, targetQualifier: '_HDR_1' },
    { position: 20, purpose: #HEADER, type: #DATAPOINT_REFERENCE, targetQualifier: '_HDR_2' },
    
    -- Standart Area Facet
    { position: 10, purpose: #STANDARD, label: 'Basic Info', type: #IDENTIFICATION_REFERENCE },
    
    -- Collection Facet ( Parent )
    { position: 20, type: #COLLECTION, label: 'Communication Info', id: '_COMM' },
    -- Sub Facet ( Child )
      { position: 10, label: 'Contact Info', type: #FIELDGROUP_REFERENCE, targetQualifier: '_CONT', parentId: '_COMM' },
      { position: 20, label: 'Address Info', type: #FIELDGROUP_REFERENCE, targetQualifier: '_ADDR', parentId: '_COMM' },
      
    -- Line Item Facet 
    { position: 30, label: 'Project Info', type: #LINEITEM_REFERENCE, targetQualifier: '_proj' }
    ]
    
    @UI.lineItem: [{ position: 5, label: 'Country' , cssDefault.width: '10rem' }]
    CountryLogoUrl;
    
    @UI.lineItem: [{ position: 10, label: 'Empoyee ID' , cssDefault.width: '10rem' }]
    // @UI.selectionField: [{ position: 10  }]
    @EndUserText: { label: 'Employee ID.', quickInfo: 'Employee Number per record'}
    @UI.identification: [{ position: 10 }]
    @Search.defaultSearchElement: true
    @Search.fuzzinessThreshold: 0.7
    @Search.ranking: #HIGH
    Emplid;
    
    @UI.lineItem: [{ position: 20 }]
    @UI.identification: [{ position: 20 }]
    Fname;
    
    @UI.lineItem: [{ position: 30 }]
    @UI.identification: [{ position: 30 }]
    Lname;
    
    @UI.lineItem: [{ position: 40, hidden: true }]
    @UI.selectionField: [{ position: 20  }]
    @UI.identification: [{ position: 40 }]
    @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_LCS_GENDER_VH', element: 'GenderCode' } }]
    Gender;
    
    @UI.lineItem: [{ position: 50, label: 'Job' }]
    // @UI.selectionField: [{ position: 50  }]
    @UI.identification: [{ position: 50 }]
    @UI.dataPoint: { qualifier: '_HDR_1' , title: 'Designation' }
    @Search.defaultSearchElement: true
    @Search.fuzzinessThreshold: 0.7   
    @Search.ranking: #MEDIUM  
    Designation;
    
    @UI.hidden: true
    FullName;
    
    // Contact Info
    @UI.fieldGroup: [{ position: 10, qualifier: '_CONT' }]
    @EndUserText: { label: 'Phone Number', quickInfo: 'Primary Contact' }
    PhoneNum;
    
    @UI.fieldGroup: [{ position: 20, qualifier: '_CONT' }]
    @EndUserText: { label: 'Alt. Phone Number', quickInfo: 'Alternative Contact' }
    AltPhoneNum;
    
    @UI.fieldGroup: [{ position: 30, qualifier: '_CONT' }]
    @EndUserText: { label: 'Email ID', quickInfo: 'Primary Email ID' }
    EmailId;
    
    @UI.fieldGroup: [{ position: 40, qualifier: '_CONT' }]
    @EndUserText: { label: 'Alt. Email ID', quickInfo: 'Alternative Email ID' }
    AltEmailId;
    
    // Address Info
    @UI.fieldGroup: [{ position: 10, qualifier: '_ADDR' }]
    @EndUserText: { label: 'Street Name', quickInfo: 'Street Name' }
    @UI.lineItem: [{ position: 61 }]
    @Search.ranking: #LOW
    Street;
    
     @UI.fieldGroup: [{ position: 20, qualifier: '_ADDR' }]
    @EndUserText: { label: 'City Name', quickInfo: 'City Name' }
    City;
    
    @UI.fieldGroup: [{ position: 30, qualifier: '_ADDR' }]
    @EndUserText: { label: 'Country Name', quickInfo: 'Country Name' }
    @UI.dataPoint: { qualifier: '_HDR_2' , title: 'Country' }
    @UI.selectionField: [{ position: 60 }]
    @UI.lineItem: [{ position: 60, type: #WITH_URL, url: 'CountryWebLink' }]
    // @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CountryVH', element: 'Country' } }]
    @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_LCS_COUNTRY_VH', element: 'Country' } }]
    @UI.textArrangement: #TEXT_FIRST
    Country;
}