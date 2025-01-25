({
 downloadDocument : function(component, event, helper){
var sendDataProc;
     var dataToSend;
     console.log('downloadDocument');
  sendDataProc = component.get("v.sendData");
  dataToSend = {
     "label" : "This is test"
  }; //this is data you want to send for PDF generation

  //invoke vf page js method
  sendDataProc(dataToSend, function(){
      console.log('success');
              //handle callback
  });
 }
})