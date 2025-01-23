({
    invoke : function(component, event, helper) {
        console.log('in Aura');
        $A.get('e.force:refreshView').fire();
    }
})