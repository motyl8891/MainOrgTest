public with sharing class LearningDataSelector {
    @AuraEnabled
    Public static List<Learning_Data__c> getAll() {
       return [
           SELECT
               Name,
               Test40__Data_Type__c,
               Test40__Data_URL__c,
               Test40__Lpg__c,
               Test40__Percent_of_Completion__c,
               Test40__Description__c
           FROM Test40__Learning_Data__c LIMIT 100
       ];
    }
    
    @AuraEnabled
    Public static List<Learning_Data__c> getByDataType(String dataType) {
        return [
            SELECT
                Name,
                Test40__Data_URL__c,
                Test40__Data_Type__c,
                Test40__Lpg__c,
                Test40__Percent_of_Completion__c,
                Test40__Description__c
            FROM Test40__Learning_Data__c
            WHERE  Test40__Data_Type__c =: dataType
            LIMIT 100
        ];
    }
}