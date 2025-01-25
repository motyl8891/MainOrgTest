public class AccountHandler {
///////////////////////////////aaff

    /**
     *
     */
    public AccountHandler() {
    }

    public static Account insertNewAccount(String param) {
        Account acc = new Account();
        acc.Name = param;
        Account account = [SELECT Id FROM Account WHERE Id =: '' LIMIT 1];
        System.debug('Test');
        try{
            //Canvas.testas;
            String testString;
            String testString3;
            String testString32;
            String testString32u;
            insert acc;
            return acc;
        } catch(Exception e) {
             return null;
        }
    }
}