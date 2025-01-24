public class ExpenseController {
    @AuraEnabled
    public static List<Expense__c> getExpenses() {
    	return [
            SELECT
                Name,
                test40__Amount__c,
                test40__Client__c,
                test40__Date__c,
                test40__Reimbursed__c,
                CreatedDate
            FROM Expense__c
        ];
    }
    @AuraEnabled
    public static Expense__c saveExpense(Expense__c expense) {
        upsert expense;
        return expense;
    }
}