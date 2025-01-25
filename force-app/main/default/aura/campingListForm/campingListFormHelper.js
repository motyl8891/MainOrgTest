({
    createItem : function(component, newItem) {
        var action = component.get("c.saveItem");
        var campingsArray = component.get("v.items");
        campingsArray.push(newItem);
        component.set('v.items', campingsArray);
        action.setParams({ "campingItem" : component.get('v.newItem') });
        action.setCallback(this, function(response) {
            var errors;
            var state = response.getState(),fitredData = [], filter = "Apex";
			if (state === "SUCCESS") {
       //        console.log(response.getReturnValue());
       //         for (var i = 0; i < response.getReturnValue().length; i++) {
       //             response.getReturnValue()[i]["sobjectType"] = "test40__Camping_Item__c";
       //         }
       //         component.set("v.items",response.getReturnValue());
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
    clickCreateCamping : function(component, event, helper) {
        var i;
        var campingsArray = component.get('v.items'), newCamping = JSON.parse(JSON.stringify(component.get('v.newItem'))), validateFlag = true, fieldNames = ["campingName", "campingQuantity", "campingPrice"];
        for (i = 0; i < fieldNames.length; i++) {
            validateFlag = validateFlag && helper.checkField(component, fieldNames[i]);
        }  
        if(validateFlag) {
            helper.createItem(component, newCamping);
            component.set('v.newItem', { "sobjectType": "Camping_Item__c",
                    'Name': '',
                    'Quantity__c': 0,
                    'Price__c': 0,
                    'Packed__c': false });
        }
        console.log(component.get('v.items'));
	}
})