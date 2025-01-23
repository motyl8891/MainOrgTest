public class TrailheadLessons {
    @auraEnabled
    public static Camping_Item__c getCampingItem() {
        return [SELECT id, Quantity__c, Name, Price__c, Packed__c FROM Camping_Item__c LIMIT 1];
    }
}