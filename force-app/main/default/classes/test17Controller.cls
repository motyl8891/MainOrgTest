public without sharing class test17Controller {
	public String idString {get; set;}
	public test17Controller(ApexPages.StandardController stdController) {
		idString =String.valueOf(stdController.getId());
	}
}