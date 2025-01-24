public class auraButtonHandler {
	@AuraEnabled
	public static String incrementValue(String recordId) {
     	A__c caseStudyInstance = [SELECT testNumber__c FROM A__c WHERE Id=:recordId];
		if (caseStudyInstance.testNumber__c == null) {
			caseStudyInstance.testNumber__c = 1;
		} else {
			caseStudyInstance.testNumber__c += 1;
		}
     	update caseStudyInstance;
		return String.valueOf(caseStudyInstance.testNumber__c);
	}
}