public class pdfGenerate {

        public static final Integer limitRecords = 10;
        @AuraEnabled
        public static String  generatePdf(){
		System.debug('generatePdf');
            List<Account> records = [SELECT Id, Name, AccountNumber FROM Account LIMIT :limitRecords];
            // String pdfText;
            // pdfText = '<HTML><BODY>';
            // pdfText = pdfText + '<H2>Account Records in PDF</H2>';
            // pdfText += '<br />';
            // pdfText += '<img src="https://images.pexels.com/photos/442420/books-shelves-architecture-wood-442420.jpeg?cs=srgb&dl=ancient-antique-architectural-design-442420.jpg&fm=jpg"/>';
            // pdfText += '<br />';
            // //pdfText
            // for(Integer i=0; i<limitRecords; i++){

            //     pdfText = pdfText +('<p>' + records.get(i).ID + '<&emsp>' + records.get(i).Name + '<&emsp>' 
            //                         + records.get(i).AccountNumber + '<&emsp>'+ '<\br></p>');
            // }
            // pdfText = pdfText + '</BODY></HTML>';
            // System.debug(pdfText);

            PageReference pdf = Page.PDFGenerator;
            // pdf.getParameters().put('id', (String)newRecords[0].id);
            // pdf.getParameters().put('position', '1');
            // pdf.setRedirect(true);

            Blob pageContent = pdf.getContent();

            // Blob pdfContent = Blob.(pdfText);
            // System.debug(pdfContent);
            // return pdfText;

            // String blobValue = EncodingUtil.base64Encode(pageContent);
            // insert new Account(name='blobValue', testBlob__c=blobValue);
            System.debug('ANY o');
            return EncodingUtil.base64Encode(pageContent);
        }
        @AuraEnabled
        public static String encodeBlob(Blob pdfBlob) {
            return EncodingUtil.base64Encode(pdfBlob);
        }
    }