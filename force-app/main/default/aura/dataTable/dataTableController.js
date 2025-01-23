({
	getData : function(component, event, helper) {
        helper.doGetData(component, event);
	},
    searched : function(component, event, helper) {
        helper.searched(component, event);
    },
    CreateRecord :  function(component, event, helper) {
        //helper.doCreateRecord(component, event);
//        var createRecordEvent = $A.get("e.force:createRecord");
//        console.log($A.get("e.force:createRecord"));
//        createRecordEvent.setParams({
//            "entityApiName": "Contact"
//        });
//        createRecordEvent.fire();
//        console.log(createRecordEvent);
//        var urlEvent = $A.get("e.force:navigateToURL");
//            urlEvent.setParams({
//              "url": "/a0b/e"
//            });
//                    console.log(urlEvent);
//
//        urlEvent.fire();
// var sObjectEvent = $A.get("e.force:navigateToSObject");
  //  sObjectEvent.setParams({
  //      "recordId": 'a0b24000003q0iaAAA',
  //      "slideDevName": 'related'
  //  })
  //  sObjectEvent.fire();
  //  console.log(sObjectEvent);
  //  }
  }
})