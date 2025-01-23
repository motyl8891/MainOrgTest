@isTest
public class SampleFailingTestClass {
    @isTest
    public static void failingTest() {
        Account acc = new Account(Name= 'fred');
        insert acc;
        Account retAcc = [
            SELECT phone
            FROM Account
            WHERE id=:acc.id
        ][0];
        System.assertnotEquals('867-5309', retAcc.phone); // Always fails.
    }
}