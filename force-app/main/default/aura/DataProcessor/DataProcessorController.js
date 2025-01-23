({
 downloadDocument : function(component, event, helper){
console.log('downloadDocument');	
  var sendDataProc = component.get("v.sendData");
  var dataToSend = {
     "label" : "This is test"
  }; //this is data you want to send for PDF generation

  //invoke vf page js method
  sendDataProc(dataToSend, function(){
      console.log('success');
              //handle callback
  });
 }
})