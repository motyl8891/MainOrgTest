@IsTest
public class SampleFailingTestClass {
    @IsTest
    public static void failingTest() {
        Account acc = new Account(Name= 'fred');
        insert acc;
        Account retAcc = [
            SELECT Phone
            FROM Account
            WHERE Id=:acc.Id
        ][0];
        System.assertNotEquals('867-5309', retAcc.Phone); // Always fails.
    }
}