/**
 * Created by Slawek on 07.07.2016.
 */

public class JobTriggerHandler extends TriggerHandlerBase {
    static JobTriggerHandler singleton;

    public static JobTriggerHandler Instance {
        get {
            if (singleton == null) {
                singleton = new JobTriggerHandler();
            }
            return singleton;
        }
    }

    private JobTriggerHandler() {}

    protected override void handleBeforeInsert() {
//        for(test40__Job__c job : (List<test40__Job__c>)trigger.new) {
//            if(job.test40__Cleaning_Start_Date__c) {
//
//            }
//
//        }
    }

}