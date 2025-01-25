({
	packItem : function(component, event, helper) {
        var button;
        var testCampingItem = component.get('v.item');
        testCampingItem.test40__Packed__c = true;
        component.set('v.item', testCampingItem);
        button = component.find('packButton');
        button.set("v.disabled", true);
        //button.setParam( "disabled", true );
        //$A.util.addClass(button, 'disabled');;
		console.log(event);
	}
})