({    
   init : function(component, event, helper) {
      var action = component.get("c.incrementValue");
      action.setParams({"recordId": component.get("v.recordId")});
    
      action.setCallback(this, function(response) {
         var state = response.getState();
         if(component.isValid() && state == "SUCCESS"){
             //component.set("v.caseStudy", response.getReturnValue());
             console.log('There was no problem and the state is: '+state);
          } else {
             console.log('There was a problem and the state is: '+state);
          }
      });
       $A.enqueueAction(action);
   },
    
   cancel : function(component, event, helper) {
		$A.get("e.force:refreshView").fire();
		$A.get("e.force:closeQuickAction").fire();
   }
})