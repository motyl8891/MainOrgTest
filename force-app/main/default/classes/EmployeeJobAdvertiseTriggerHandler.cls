/**
 * Created by Slawek on 09.07.2016.
 */

public with sharing class EmployeeJobAdvertiseTriggerHandler extends TriggerHandlerBase {
    static EmployeeJobAdvertiseTriggerHandler singleton;

    public static EmployeeJobAdvertiseTriggerHandler Instance {
        get {
            if (singleton == null) {
                singleton = new EmployeeJobAdvertiseTriggerHandler();
            }
            return singleton;
        }
    }

    private EmployeeJobAdvertiseTriggerHandler() {}

    protected override void handleAfterInsert() {
        List<Id> jobAdvertiseIdsList = new List<Id>();
        List<Id> employeeIdsList = new List<Id>();
        System.debug(Trigger.new);
        for(test40__EmployeeJobAdvertise__c EmployeeJobAdvertise : (List<test40__EmployeeJobAdvertise__c>)Trigger.new) {
            jobAdvertiseIdsList.add(EmployeeJobAdvertise.test40__JobAdvertise__c);
            employeeIdsList.add(EmployeeJobAdvertise.test40__Employee__c);
        }
        List<test40__Job__c> jobsList = [SELECT Id FROM test40__Job__c WHERE test40__JobAdvertise__c IN: jobAdvertiseIdsList];
        List<test40__Employee__c> employeesList = [SELECT Id, test40__Job__c FROM test40__Employee__c WHERE Id IN: employeeIdsList];
        List<test40__JobEmployee__c> jobEmployeesList = new List<test40__JobEmployee__c>();
        for(test40__Employee__c employee : employeesList) {
            for(test40__Job__c job : jobsList) {
                jobEmployeesList.add(new test40__JobEmployee__c(test40__Employee__c = employee.Id, test40__Job__c = job.Id));
            }
        }
        upsert jobEmployeesList;
    }
}