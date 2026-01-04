@Metadata.layer: #CORE
@UI.headerInfo: { 
                  title: { value: 'Skillid' },
                  description: { value: 'SkillLevel'}
                  }
annotate entity ZC_LCS_SKIL
    with 
{

    // Facet Skill
    @UI.facet: [
        { position: 10, label: 'Skill Info', type: #IDENTIFICATION_REFERENCE }
        ]

   @UI.lineItem: [{ position: 10 }]
   @UI.identification: [{ position: 10 }]
   @EndUserText: { label: 'Employee ID' }
   Emplid;
   
   @UI.lineItem: [{ position: 20 }]
   @UI.identification: [{ position: 20 }]
   @EndUserText: { label: 'Project ID' }
   Projid;
   
   @UI.lineItem: [{ position: 30 }]
   @UI.identification: [{ position: 30 }]
   @EndUserText: { label: 'Skill ID' }
   Skillid;
   
   @UI.lineItem: [{ position: 40 }]
   @UI.identification: [{ position: 40 }]
   @EndUserText: { label: 'Skill Level' }
   SkillLevel;
 
   @UI.lineItem: [{ position: 50 }]
   @UI.identification: [{ position: 50 }]
   @EndUserText: { label: 'Is Primary' }  
   IsPrimary;
   
   @UI.lineItem: [{ position: 60 }]
   @UI.identification: [{ position: 60 }]
   @EndUserText: { label: 'Is Certified' }
   IsCertified;
   
    
}