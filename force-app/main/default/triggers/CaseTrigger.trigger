trigger CaseTrigger on Case(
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
    if (Trigger.isBefore && Trigger.isDelete) {
        CaseTriggerHandler.beforeDeleteHandler(Trigger.new);
    }
}
