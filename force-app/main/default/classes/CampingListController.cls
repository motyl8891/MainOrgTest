public class CampingListController {
    @AuraEnabled
    public static Camping_Item__c[] getItems() {
        return [SELECT Id, Quantity__c, Name, Price__c, Packed__c FROM Camping_Item__c];
    }
    
    @AuraEnabled
    public static Camping_Item__c[] saveItem(Camping_Item__c campingItem) {
        System.debug('moj debug' + campingItem);
        upsert campingItem;
        return [SELECT Id, Quantity__c, Name, Price__c, Packed__c FROM Camping_Item__c];
    }
}