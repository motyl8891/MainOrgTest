public class VisualForceComponentController{
    public String Received_String {get;set;}
    public List<String> Received_List_string{get;set;}
    public List<SObject> Received_List_sObject{get;set;}
    public List<SObject> Display_sObj_List{get;set;}
    public List<String> FieldList{get;set;}
     
    public VisualForceComponentController(){
         System.debug('--@@Check the received parameters in constructor@@--'+ Received_String+Received_List_string+Received_List_sObject );
         FieldList = new List<String>();
         FieldList.add('name');
         FieldList.add('accountnumber');
    }
    
    public void  Access_paramtrs_In_Controlr(){
        System.debug('--@@Check the received string in Method@@--'+ Received_String);
        System.debug('--@@Check the received strin List in Method@@--'+Received_List_string);
        System.debug('--@@Check the received sObject List in Method@@--'+Received_List_sObject );
    }
    
    public List<SObject> getAccList(){
        Display_sObj_List = [
            SELECT
                Name,
                AccountNumber,
                Description
            FROM Account
            WHERE Id
            IN: Received_List_sObject
        ];
      return Display_sObj_List ;
   } 
}