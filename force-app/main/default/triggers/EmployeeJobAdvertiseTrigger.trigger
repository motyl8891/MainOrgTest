trigger EmployeeJobAdvertiseTrigger on test40__EmployeeJobAdvertise__c (before insert, after insert, before update, after update) {
    EmployeeJobAdvertiseTriggerHandler.Instance.handleTrigger();
}