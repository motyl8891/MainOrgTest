/**
 * Created by Slawek on 07.07.2016.
 */

trigger JobsTrigger on test40__Job__c (before insert, before update, after insert, after update) {
    JobTriggerHandler.Instance.handleTrigger();
}