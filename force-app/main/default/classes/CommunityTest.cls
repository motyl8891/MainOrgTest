public class CommunityTest {
    public List<String> asStringList {get;set;}
    public List<String> bsStringList {get;set;}
    public List<String> childsStringList {get;set;}
    public List<String> detailsStringList {get;set;}
    public List<String> donorsStringList {get;set;}
    public List<String> employeesStringList {get;set;}
    public List<String> incidentsStringList {get;set;}
    public List<String> invoicesStringList {get;set;}
    public List<String> invoiceStatesmantsStringList {get;set;}
    public List<String> jobsStringList {get;set;}
    public List<String> parentnamesStringList {get;set;}
    
    public CommunityTest() {
        asStringList = convertSObjectAttributeToString([SELECT Name FROM test40__A__c], 'Name');
        bsStringList = convertSObjectAttributeToString([SELECT Name FROM test40__B__c], 'Name');
        childsStringList = convertSObjectAttributeToString([SELECT Name FROM test40__Child__c], 'Name');
        detailsStringList = convertSObjectAttributeToString([SELECT Name FROM test40__Detail__c], 'Name');
        donorsStringList = convertSObjectAttributeToString([SELECT Name FROM test40__Donor__c], 'Name');
        employeesStringList = convertSObjectAttributeToString([SELECT Name FROM test40__Employee__c], 'Name');
        incidentsStringList = convertSObjectAttributeToString([SELECT Name FROM test40__Incident__c], 'Name');
        invoicesStringList = convertSObjectAttributeToString([SELECT Name FROM test40__Invoice__c], 'Name');
        invoiceStatesmantsStringList = convertSObjectAttributeToString([SELECT Name FROM test40__Invoice_Statement__c], 'Name');
        jobsStringList = convertSObjectAttributeToString([SELECT Name FROM test40__Job__c], 'Name');
        parentnamesStringList = convertSObjectAttributeToString([SELECT Name FROM test40__Parent__c], 'Name');          
    }
    
    static List<String> convertSObjectAttributeToString(List<SObject> genericSObjectsList, String attributeName) {
        List<String> convertedAttributeList = new List<String>();
        for(SObject genericSObject : genericSObjectsList) {
            convertedAttributeList.add((String)genericSObject.get(attributeName));
        }
        return convertedAttributeList;
    }
}