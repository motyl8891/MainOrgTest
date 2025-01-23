public class CampingListController {
    @auraEnabled
    public static Camping_Item__c[] getItems() {
        return [SELECT id, Quantity__c, Name, Price__c, Packed__c FROM Camping_Item__c];
    }
    
    @auraEnabled
    public static Camping_Item__c[] saveItem(Camping_Item__c campingItem) {
        system.debug('moj debug' + campingItem);
        upsert campingItem;
        return [SELECT id, Quantity__c, Name, Price__c, Packed__c FROM Camping_Item__c];
    }
}