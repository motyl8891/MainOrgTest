/**
 * Created by Slawek on 07.07.2016.
 */

trigger JobAdvertiseTrigger on test40__JobAdvertise__c (before insert, before update, before delete, after insert, after update, after delete, after undelete) {
    JobAdvertiseTriggerHandler.Instance.handleTrigger();
}