/**
 * Created by Slawek on 07.07.2016.
 */

public class JobAdvertiseTriggerHandler extends TriggerHandlerBase {
    static JobAdvertiseTriggerHandler singleton;

    public static JobAdvertiseTriggerHandler Instance {
        get {
            if (singleton == null) {
                singleton = new JobAdvertiseTriggerHandler();
            }
            return singleton;
        }
    }

    private JobAdvertiseTriggerHandler() {}

    protected override void handleAfterInsert() {
        List<test40__Job__c> jobsList = new List<test40__Job__c>();
        for(test40__JobAdvertise__c jobAdvertise : (List<test40__JobAdvertise__c>)Trigger.new) {
            if(jobAdvertise.test40__Cleaning_Start_Date__c <= jobAdvertise.test40__Cleaning_End_Date__c) {
                jobsList = makeJobList(jobAdvertise);
            }
        }
        insert jobsList;
    }

//    protected override void handleAfterUpdate() {
//        List<Id> jobAdvertiseIdsList = new List<Id>();
//        List<test40__job__c> jobsList = new List<test40__job__c>();
////        for(test40__JobAdvertise__c jobAdvertise : (List<test40__JobAdvertise__c>)trigger.new) jobAdvertiseIdsList.add(jobAdvertise.id);
////        delete [SELECT id FROM test40__job__c WHERE test40__status__c = 'Scheduled' AND Id IN:jobAdvertiseIdsList];
//        for(test40__JobAdvertise__c jobAdvertise : (List<test40__JobAdvertise__c>)trigger.new) {
//            if(jobAdvertise.test40__Cleaning_Start_Date__c <= jobAdvertise.test40__Cleaning_End_Date__c) {
//                jobsList = makeJobList(jobAdvertise);
//            }
//        }
//        try {
//            insert jobsList;
//        } catch(Exception e) {
//            trigger.new[0].addError(e.getMessage());
//        }
//
//    }

    public static List<test40__Job__c> makeJobList(test40__JobAdvertise__c jobAdvertise) {
//        test40__Cleaner_Payment_setting__c paymentSetting = test40__Cleaner_Payment_setting__c.getInstance();
        test40__Job__c job = new test40__Job__c();
        Integer multiplynumber;
        if (jobAdvertise.test40__Booking_Type__c == 'Day') {
            multiplynumber = 1;
        } else if (jobAdvertise.test40__Booking_Type__c == 'Week') {
            multiplynumber = 7;
        } else if (jobAdvertise.test40__Booking_Type__c == 'Bi-Week') {
            multiplynumber = 14;
        } else {
            multiplynumber = 0;
        }
        List<test40__Job__c> jobsList = new List<test40__Job__c>();
        for (Integer i = 0; i <= jobAdvertise.test40__Cleaning_Start_Date__c.daysBetween(jobAdvertise.test40__Cleaning_End_Date__c); i++) {
            if (jobAdvertise.test40__Cleaning_Start_Date__c.addDays(i * multiplynumber) <= jobAdvertise.test40__Cleaning_End_Date__c) {
                job.test40__JobAdvertise__c = jobAdvertise.Id;
                job.test40__Booking_Type__c = jobAdvertise.test40__Booking_Type__c;
                if (jobAdvertise.test40__Booking_Type__c == 'Month' ) {
                    job.test40__Execute_Date__c = jobAdvertise.test40__Cleaning_Start_Date__c.addMonths(i);
                    job.test40__Begining_of_month__c = jobAdvertise.test40__Cleaning_Start_Date__c.addMonths(i).toStartOfMonth();
                    job.test40__End_of_Month__c = jobAdvertise.test40__Cleaning_Start_Date__c.addMonths(i).addMonths(1).toStartOfMonth().addDays(-1);
                } else {
                    job.test40__Execute_Date__c = jobAdvertise.test40__Cleaning_Start_Date__c.addDays(multiplynumber * i);
                    job.test40__Begining_of_month__c = jobAdvertise.test40__Cleaning_Start_Date__c.addDays(multiplynumber * i).toStartOfMonth();
                    job.test40__End_of_Month__c = jobAdvertise.test40__Cleaning_Start_Date__c.addDays(multiplynumber * i).addMonths(1).toStartOfMonth().addDays(-1);
                }
                jobsList.add(job);
                job = new test40__Job__c();
                if (jobAdvertise.test40__Booking_Type__c == 'Ad Hoc') break;
            }
        }
        return jobsList;
    }
}