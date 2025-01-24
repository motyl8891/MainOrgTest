public class DLF_Accounts {
    
    @AuraEnabled
    public static wrapperClass initMethod(){
        // create a wrapper class object and set the wrapper class @AuraEnabled properties and return it to the lightning component.
        wrapperClass returnwrapperClass = new  wrapperClass ();
        returnwrapperClass.headerMsg = 'This is Sample Header Msg from Wrapper Class';
        User loggedInUser = [SELECT Id,ContactId,AccountId FROM User WHERE Id=:UserInfo.getUserId()];
        returnwrapperClass.contactId = loggedInUser.ContactId;
        returnwrapperClass.varAccountId = loggedInUser.AccountId;
        returnwrapperClass.AccountRecords = [SELECT Id, Name, Industry, Type, NumberOfEmployees, Phone FROM Account ORDER BY Name ASC];
        returnwrapperClass.ContactRecords = [SELECT AccountId,Id,Name FROM Contact ORDER BY Name ASC];
        return returnwrapperClass;    
    }
    
    // wrapper or Inner class with @AuraEnabled {get;set;} properties*    
    public class wrapperClass{
        @AuraEnabled public String headerMsg {get;set;}
        @AuraEnabled public List<Account> AccountRecords{get; set;}
        @AuraEnabled public List<Contact> ContactRecords{get; set;}
        @AuraEnabled public Id contactId;
        @AuraEnabled public String varAccountId{get;set;} 
    }
}