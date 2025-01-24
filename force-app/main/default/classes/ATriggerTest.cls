@IsTest
public class ATriggerTest {
    @TestSetup
    static void testSetup() {
        List<Case> cases = TestDataFactory.ConstructCase(200);
        Database.insert(cases);
        A__c aRecord = new A__c(
            Name='testA',
            test40__Case__c = cases[0].Id
        );
        
        Database.insert(aRecord);
    }
    
    @IsTest
    static void testATrigger() {
        A__c a = [SELECT Name FROM A__c][0];
        System.assertEquals(a.Name, 'testA');
        a.Status__c = 'Pending';
        Database.update(a);
    }

}