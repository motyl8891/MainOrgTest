({

	loadpdf:function(component,event){
		var pdfData;
		var pdfjsframe;
		try{
			pdfData = component.get('v.pdfData');
			pdfjsframe = component.find('pdfFrame')
			if(typeof pdfData != 'undefined'){
				pdfjsframe.getElement().contentWindow.postMessage(pdfData,'*');	
			}
		}catch(e){
			alert('Error: ' + e.message);
		}
	}
})