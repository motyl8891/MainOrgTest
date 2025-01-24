/**
 * Created by Slawek on 07.07.2016.
 */
public abstract class TriggerHandlerBase {

    public void handleTrigger() {

        // Call the correct handle method
        if (Trigger.isBefore && Trigger.isInsert) {
            handleBeforeInsert();
        }
        if (Trigger.isAfter && Trigger.isInsert) {
            handleAfterInsert();
        }
        if (Trigger.isBefore && Trigger.isUpdate) {
            handleBeforeUpdate();
        }
        if (Trigger.isAfter && Trigger.isUpdate) {
            handleAfterUpdate();
        }
        if (Trigger.isBefore && Trigger.isDelete) {
            handleBeforeDelete();
        }
        if (Trigger.isAfter && Trigger.isDelete) {
            handleAfterDelete();
        }
        if (Trigger.isBefore && Trigger.isUndelete) {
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