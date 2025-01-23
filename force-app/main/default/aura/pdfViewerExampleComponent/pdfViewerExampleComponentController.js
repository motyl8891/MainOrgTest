({
	doInit : function(cmp, event, helper) {
    console.log('initHandler');
    var action = cmp.get('c.generatePdf');
    console.log('action');
    action.setCallback(this, function(response) {
      if (response.getState() == 'SUCCESS') {
        var templateData = response.getReturnValue();
        var pdfData = cmp.set("v.pdfData", response.getReturnValue());
      }
    });
    $A.enqueueAction(action);
	},
  handleCreate: function(cmp, event, helper) {
    console.log('test');
    var pdfData = cmp.get("v.pdfData");
    cmp.set('v.pdfDataDownload','data:application/pdf;base64,'+ cmp.get("v.pdfData"));
    $A.createComponent(
      "c:pdfViewer",
      {
          "pdfData": pdfData
      },
      function(pdfViewer, status, errorMessage){
        if (status === "SUCCESS") {
          var pdfContainer = cmp.get("v.pdfContainer");
          pdfContainer.push(pdfViewer);
          cmp.set("v.pdfContainer", pdfContainer);
        }
        else if (status === "INCOMPLETE") {
          console.log("No response from server or client is offline.")
        }
        else if (status === "ERROR") {
          console.log("Error: " + errorMessage);
        }
      }
    );
  },
})