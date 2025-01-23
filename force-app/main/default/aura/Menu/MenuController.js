({
	myAction : function(component, event, helper) {
		helper.doSearch(component);
        
	},
    toggle : function(component, event, helper) {
    	helper.doToggle(component);
        // console.log(event.getSource());
    },
    sendParam : function(component, event, helper) {
		//helper.doSearch(component);
		// console.log(event.getSource().getLocalId());
        component.set('v.term',"works!");
        var searchTerm = event.getSource().getLocalId();
        $A.get("e.c:dataTransferEvent").setParams({term: searchTerm}).fire();
	}
})