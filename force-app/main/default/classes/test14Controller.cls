public class test14Controller {
    public User user {get;set;}
    public transient Datetime date1 {get;set;}
    public Datetime date2 {get;set;}
    public test14Controller() {
     user = new User();
     user.FirstName = 'aaa';
    } 
    
    public void changeName(){
        user.FirstName = 'aaa22';
    }
    public String GetT1() {
        insert new Contact(LastName = 'Test');
        if(date1 == null) date1 = System.now();
        return '' +  date1;
    }
    
    public String GetT2() {
        if(date2 == null) date2 = System.now();
        return '' +  date2;
    }    
}