({
	
    doGetData : function(component, event) {
        var action = component.get("c.getCampingItem");
        action.setCallback(this, function(response) {
            var errors;
            var state = response.getState(),fitredData = [], filter = "Apex";
			if (state === "SUCCESS") {
                component.set("v.camp", response.getReturnValue());
                /*for (var i = 0; i < component.get("v.LearningDataArray").length; i++) {
                    if(component.get("v.LearningDataArray")[i].test40__Data_Type__c.toLowerCase() === filter.toLowerCase()) {
                        fitredData.push(component.get("v.LearningDataArray")[i]);
                    }
                }
                component.set("v.FiltredDataArray", fitredData);*/
                //$A.get("e.c:SearchDataLoadEvent").setParams({searchData: response.getReturnValue()}).fire();
			} else if (state === "ERROR") {
                errors = response.getError();
                if (errors) {
                    if (errors[0] && errors[0].message) {
                        console.log("Error message: " + errors[0].message);
                    }
                } else {
                    console.log("Unknown error");
                }
            }
    	});
        $A.enqueueAction(action);
    }
})