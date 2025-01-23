public class DLF_Accounts {
    
    @AuraEnabled
    public static wrapperClass initMethod(){
        // create a wrapper class object and set the wrapper class @AuraEnabled properties and return it to the lightning component.
        wrapperClass returnwrapperClass = new  wrapperClass ();
        returnwrapperClass.headerMsg = 'This is Sample Header Msg from Wrapper Class';
        User loggedInUser = [Select Id,contactId,accountId FROM User WHERE ID=:userinfo.getUserId()];
        returnwrapperClass.contactId = loggedInUser.contactId;
        returnwrapperClass.varAccountId = loggedInUser.accountId;
        returnwrapperClass.AccountRecords = [SELECT Id, name, industry, Type, NumberOfEmployees, Phone FROM Account ORDER BY name ASC]; 
        returnwrapperClass.ContactRecords = [SELECT AccountId,Id,Name FROM Contact ORDER BY name ASC]; 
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