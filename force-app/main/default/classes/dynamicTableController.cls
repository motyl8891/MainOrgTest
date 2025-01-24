public class dynamicTableController {
    public Integer ColumnNumber {get;set;}
    public List<Account> Account_List{get;set;}
    public List<String> Country_List{get;set;}

    public dynamicTableController() {
        ColumnNumber = 5;
        Account_List = new List<Account>();
        Account_List = [SELECT Name,AccountNumber FROM Account LIMIT 5];
        Country_List = new List<String>();
        Country_List.add('India');
        Country_List.add('United Kingdom');
        Country_List.add('United States');
        Country_List.add('Singapore');
        Country_List.add('Spain');
    }

    public String getTableColumnNumber() {
        return String.valueOf(ColumnNumber );
    }
}