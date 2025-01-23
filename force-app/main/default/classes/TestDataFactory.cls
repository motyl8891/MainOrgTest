@isTest
public class TestDataFactory {
    public static User ConstructUser() {
        User userRecord = new User(
            FirstName = 'Test',
            LastName = 'TestUser', 
            email = 'maile@doesnotexist.com', 
            profileId = [SELECT id FROM Profile WHERE name='Standard Platform User'][0].Id, 
            Username = 'puser000@amamama.com' + System.currentTimeMillis(),
            CompanyName = 'TEST',
            Title = 'title',
            Alias = 'alias',
            TimeZoneSidKey = 'America/Los_Angeles',
            EmailEncodingKey = 'UTF-8',
            LanguageLocaleKey = 'en_US',
            LocaleSidKey = 'en_US'
        );
        return userRecord;
    }
    
    public static List<Account> ConstructAccounts(Integer cnt){
        List<Account> accountList = new List<Account>();
        for(Integer i = 0; i < cnt; i++) {
            accountList.add(new Account(Name = 'Test' + String.valueOf(i)));
        }
        return accountList;        
    }
    
    public static List<Contact> ConstructContacts(Integer cnt, List<Account> accts){
        List<Contact> contactList = new List<Contact>();
        for(Integer i = 0; i < cnt; i++) {
            contactList.add(new Contact(LastName = 'Test' + String.valueOf(i), accountId = accts[i].Id));
        }
        return contactList;
    }
    
    public static List<Case> ConstructCase(Integer cnt){
        List<Case> caseList = new List<Case>();
        Case caseRecord = new Case();
        for(Integer i = 0; i < cnt; i++) {
            caseRecord = new Case();
            caseRecord.Subject = 'Sample Case' + String.valueOf(i);
            caseRecord.Status = 'New';
            caseRecord.Origin = 'Phone';
            caseList.add(caseRecord);
        }
        return caseList;
    }
}