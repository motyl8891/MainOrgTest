({
    initHandler: function(component, event, helper) { 
		var action;
        console.log('initHandler');
        action = component.get('c.generatePdf');
        console.log('action');
        action.setCallback(this, function(response) {
		           
            var templateData;
            if (response.getState() == 'SUCCESS') {
                templateData = response.getReturnValue();
                console.log(templateData);

                 // var reader = new FileReader();
                 // reader.readAsDataURL(blob); 
 
                 // reader.onloadend = function() {
                 //     base64data = reader.result;                
                 //     console.log(base64data);
                 // }

                // console.log(atob(myblob));

                // create the blob object with content-type "application/pdf"               
                // var blob = new Blob( [view], { type: "application/pdf" });
                // console.log(blob);
            }
        });
        $A.enqueueAction(action);
    },
    initLibrary: function(component, event, helper) {
        component.set("v.type", "Loaded");
    },

    encodeBlob: function(component, event, helper) {
        console.log('encodeBlob');
        // component.set("v.type", "Loaded");
    },
})