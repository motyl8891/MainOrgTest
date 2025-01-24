public with sharing class DashboardVisualForceController {
    public List<String> GetIdFromCustomSetting { get; set; }
	public List<String> lstAssignToArray {get;set;}

    public List<Dashboard> getFillText() {
        return GetTitleFromCustomSettingId();
    }

    public Integer getDashboardListSize() {
    	return GetTitleFromCustomSettingId().size();
    }

	public List<Dashboard> GetTitleFromCustomSettingId() {
		List<test40__Dashboard_IDs__c> CSDashboard_IdList = test40__Dashboard_IDs__c.getAll().values();
		Set<Id> CSDashboard_IdSet = new Set<Id>();
		for(test40__Dashboard_IDs__c ds : CSDashboard_IdList) {
		    CSDashboard_IdSet.add(ds.Name);
		}
		List<Dashboard> dashboardList = [
			SELECT Title
			FROM Dashboard
			WHERE Id IN : CSDashboard_IdSet
		];
		return dashboardList;
	}
}