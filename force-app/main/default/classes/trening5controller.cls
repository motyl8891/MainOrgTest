public with sharing class trening5controller {
    final List<test40__Report__c> cs = test40__Report__c.getAll().values();
    public Dashboard q{get; set;}
     //q = [select title from dashboard where id='01Z24000000LgwS'];
    final List<Dashboard> con = [
        SELECT Title
        FROM Dashboard
        WHERE Id='01Z24000000LgwS'
    ];
    public String getA() {
        return con[0].Title;
    }
}