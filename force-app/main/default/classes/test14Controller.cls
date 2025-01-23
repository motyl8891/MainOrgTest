public class test14Controller {
    Public User user {get;set;}  
    Public transient DateTime date1 {get;set;}
    Public DateTime date2 {get;set;}  
    public test14Controller() {
     user = new User();
     user.firstName = 'aaa';
    } 
    
    Public void changeName(){
        user.firstName = 'aaa22';
    }
    Public string GetT1() {
        insert new Contact(lastname = 'Test');
        if(date1 == null) date1 = System.now();
        return '' +  date1;
    }
    
    Public string GetT2() {
        if(date2 == null) date2 = System.now();
        return '' +  date2;
    }    
}