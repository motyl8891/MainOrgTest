@isTest
public class DLF_Accounts_Test {
    @testSetup 
    static void setup() {
        List<Account> accountsList = TestDataFactory.ConstructAccounts(1);
        insert accountsList;
        List<Contact> contactsList = TestDataFactory.ConstructContacts(1, accountsList);
        insert contactsList;
        User userRecord = TestDataFactory.ConstructUser();
        //userRecord.ContactId = contactsList[0].Id;
        insert userRecord;
    }
    
    @isTest
    static void DLF_Accounts_UnitTest() {
        User userRecord = [SELECT Id, AccountId, ContactId FROM user WHERE email = 'maile@doesnotexist.com'][0];
        System.RunAs(userRecord) {
            DLF_Accounts.wrapperClass expectedWrapper = new DLF_Accounts.wrapperClass();
            expectedWrapper.headerMsg = 'This is Sample Header Msg from Wrapper Class';
            expectedWrapper.contactId = userRecord.ContactId;
            expectedWrapper.varAccountId = userRecord.AccountId;
            expectedWrapper.AccountRecords = [SELECT Id, name, industry, Type, NumberOfEmployees, Phone FROM Account ORDER BY name ASC];
            expectedWrapper.ContactRecords = [SELECT AccountId,Id,Name FROM Contact ORDER BY name ASC];
            System.assertEquals(
                true,(
                    expectedWrapper.headerMsg == DLF_Accounts.initMethod().headerMsg &&
                    expectedWrapper.contactId == DLF_Accounts.initMethod().contactId &&
                    expectedWrapper.varAccountId == DLF_Accounts.initMethod().varAccountId &&
                    expectedWrapper.AccountRecords.Size() == DLF_Accounts.initMethod().AccountRecords.Size() &&
                    expectedWrapper.ContactRecords.Size() == DLF_Accounts.initMethod().ContactRecords.Size()
                )
            );
        }
    } 
}