public class TrailheadLessons {
    @AuraEnabled
    public static Camping_Item__c getCampingItem() {
        return [SELECT Id, Quantity__c, Name, Price__c, Packed__c FROM Camping_Item__c LIMIT 1];
    }
}