@IsTest
public class SampleDeployClass {
    @IsTest
    public static void t1() {
        helloMethod();
        Account acc = new Account(Name= 'fred', phone = 'SamplePhone#');
        insert acc; // hit the trigger
        // Check that the trigger properly set the phone field:
        Account retAcc = [SELECT Id, Phone FROM Account WHERE Id=:acc.Id][0];
        System.assertEquals(getPhone(), retAcc.Phone);
    }

    public static String getPhone() {
        return 'SamplePhone#';
    }
    
    public static void helloMethod() {
        System.debug('Hello World');
    }
}