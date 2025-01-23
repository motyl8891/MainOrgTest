public class auraButtonHandler {
	@AuraEnabled
	public static String incrementValue(String recordId) {
     	A__c caseStudyInstance = [SELECT testNumber__c FROM A__c WHERE id=:recordId];
     	If(caseStudyInstance.testNumber__c == null) caseStudyInstance.testNumber__c = 1;
     	else caseStudyInstance.testNumber__c += 1;
     	Update caseStudyInstance;
		return String.ValueOf(caseStudyInstance.testNumber__c);
	}
}