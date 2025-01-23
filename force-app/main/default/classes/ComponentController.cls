public without sharing class ComponentController {
	public SObject runObject {get; set;}
	public String objectID {
		get; 
		set {
			objectID = value;
			String keyCode = objectID.substring(0,3);
			test40__CustomTable__c fieldsSetting = test40__CustomTable__c.getInstance(keyCode);
			runObject = Database.Query('SELECT ' + fieldsSetting.test40__FirstField__c +', ' + fieldsSetting.test40__SecondField__c +' FROM ' + fieldsSetting.test40__ObjectName__c + ' WHERE ID = \'' + objectID + '\'');
		}
	}
	
	public ComponentController() {}
}