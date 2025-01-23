public class getterTest {
    public getterTest() {
        List<List<SObject>> soslTest;
    }
    Public 	List<List<SObject>> soslTest{get{
        insert new Account(name='testInsert');
        return [FIND 'map*' IN ALL FIELDS RETURNING Account (Id, Name), Contact, Opportunity, Lead];
    }set;}
}