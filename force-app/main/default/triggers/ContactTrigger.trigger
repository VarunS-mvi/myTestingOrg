trigger ContactTrigger on Contact(
    before insert,
    after insert,
    before update,
    after update,
    before delete,
    after delete,
    after undelete
) {
    System.debug('Trigger.operationType: ' + Trigger.operationType);
    System.debug('Trigger.size: ' + Trigger.size);
    System.debug('Trigger.isExecuting: ' + Trigger.isExecuting);

    switch on Trigger.operationType {
        when BEFORE_INSERT {
            System.debug('Before Trigger.isInsert: ' + Trigger.isInsert);
            ContactTriggerHandler.beforeInsertHandler(Trigger.new);
        }
        when AFTER_INSERT {
            System.debug('After Trigger.isInsert: ' + Trigger.isInsert);
            ContactTriggerHandler.afterInsertHandler(Trigger.new);
        }
        when BEFORE_UPDATE {
            System.debug('Before Trigger.isUpdate: ' + Trigger.isUpdate);
        }
        when AFTER_UPDATE {
            System.debug('After Trigger.isUpdate: ' + Trigger.isUpdate);
        }
        when BEFORE_DELETE {
            System.debug('Before Trigger.isDelete: ' + Trigger.isDelete);
        }
        when AFTER_DELETE {
            System.debug('After Trigger.isDelete: ' + Trigger.isDelete);
        }
        when AFTER_UNDELETE {
            System.debug('After Trigger.isUndelete: ' + Trigger.isUndelete);
        }
    }
}
