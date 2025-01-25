public with sharing class AutomateApprovalRequest {
	private final SObject mysObject;
    // The extension constructor initializes the private member
    // variable mysObject by using the getRecord method from the standard
    // controller.
    public AutomateApprovalRequest(ApexPages.StandardController stdController) {
        this.mysObject = stdController.getRecord();
    }

    public String getRecordName() {
        return 'Hello ' + (String)mysObject.get('name') + ' (' + (Id)mysObject.get('Id') + ')';
    }
}