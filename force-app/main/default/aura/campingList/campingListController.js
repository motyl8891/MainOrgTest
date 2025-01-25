({
	
    doInit : function(component, event) {
        var action = component.get("c.getItems");
        var campingsArray = component.get('v.items');
        action.setCallback(this, function(response) {
            var i;
            var errors;
            var state = response.getState(),fitredData = [], filter = "Apex";
			if (state === "SUCCESS") {
                console.log(response.getReturnValue());
                for (i = 0; i < response.getReturnValue().length; i++) {
                    response.getReturnValue()[i]["sobjectType"] = "Camping_Item__c";
                    //campingsArray.push(response.getReturnValue()[i]);
                }
                component.set("v.items",response.getReturnValue());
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
    handleAdditem : function(component, event, helper, item) {
    	var action = component.get("c.saveItem");
        action.setParams({
            "item": item
        });
        action.setCallback(this, function(response){
            var state = response.getState();
            if (component.isValid() && state === "SUCCESS") {
                // do nothing!
            }
        });
        $A.enqueueAction(action);
    }
})