({
	searched : function(component, event) {
	    var i;
        var fitredData = [], unfitredData = component.get("v.LearningDataArray"), searchedTerm = event.getParam("term");
        component.set('v.msg',searchedTerm);
        for(i = 0; i < unfitredData.length; i++) {
             if(unfitredData[i].test40__Data_Type__c.toLowerCase() === searchedTerm.toLowerCase()) {
                fitredData.push(unfitredData[i]);
             }
        }
        component.set("v.FiltredDataArray", fitredData);

        if(  searchedTerm.toLowerCase() === "Apex".toLowerCase()
           || searchedTerm.toLowerCase() === "VisualForce".toLowerCase()) {
            component.set("v.edit",true);
        } else {
            component.set("v.edit",false);
        }
	},
    doGetData : function(component, event) {
        var action = component.get("c.getAll");
//        var param = component.get("v.msg");
//        action.setParams({ dataType : param });
        action.setCallback(this, function(response) {
            var i;
            var errors;
            var state = response.getState(),fitredData = [], filter = "Apex";
			if (state === "SUCCESS") {
                component.set("v.LearningDataArray", response.getReturnValue());
                for (i = 0; i < component.get("v.LearningDataArray").length; i++) {
                    if(component.get("v.LearningDataArray")[i].test40__Data_Type__c.toLowerCase() === filter.toLowerCase()) {
                        fitredData.push(component.get("v.LearningDataArray")[i]);
                    }
                }
                component.set("v.FiltredDataArray", fitredData);
                $A.get("e.c:SearchDataLoadEvent").setParams({searchData: response.getReturnValue()}).fire();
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
    },
    doFilterData : function(unfitredData, filter) {
        var i;
        var fitredData = [];
        for (i = 0; i < unfitredData.length; i++) {
            if(unfitredData[i].test40__Data_Type__c.toLowerCase() === filter.toLowerCase()) {
                fitredData.push(unfitredData[i]);
            }
        }
        return fitredData;
    },
    doCreateRecord : function (component, event) {
        var createRecordEvent = $A.get("e.force:createRecord");
        createRecordEvent.setParams({
            "entityApiName": "Contact"
        });
        createRecordEvent.fire();
    }
})