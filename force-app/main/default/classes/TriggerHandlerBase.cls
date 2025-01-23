/**
 * Created by Slawek on 07.07.2016.
 */
public abstract class TriggerHandlerBase {

    public void handleTrigger() {

        // Call the correct handle method
        if (trigger.isBefore && trigger.isInsert) {
            handleBeforeInsert();
        }
        if (trigger.isAfter && trigger.isInsert) {
            handleAfterInsert();
        }
        if (trigger.isBefore && trigger.isUpdate) {
            handleBeforeUpdate();
        }
        if (trigger.isAfter && trigger.isUpdate) {
            handleAfterUpdate();
        }
        if (trigger.isBefore && trigger.isDelete) {
            handleBeforeDelete();
        }
        if (trigger.isAfter && trigger.isDelete) {
            handleAfterDelete();
        }
        if (trigger.isBefore && trigger.isUndelete) {
            handleBeforeUndelete();
        }
    }

    protected virtual void handleBeforeInsert() {
    }
    protected virtual void handleAfterInsert() {
    }
    protected virtual void handleBeforeUpdate() {
    }
    protected virtual void handleAfterUpdate() {
    }
    protected virtual void handleBeforeDelete() {
    }
    protected virtual void handleAfterDelete() {
    }
    protected virtual void handleBeforeUndelete() {
    }

}