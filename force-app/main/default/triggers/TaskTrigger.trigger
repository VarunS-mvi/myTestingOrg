trigger TaskTrigger on Task(before insert, after insert, before update) {
    if (Trigger.isInsert && Trigger.isBefore) {
        for (Task eachTask : Trigger.new) {
            eachTask.Priority = 'High';
        }
        system.debug('Trigger.isInsert and Trigger.New Before : ' + Trigger.new);
        system.debug('Trigger.isInsert and Trigger.newMap Before : ' + Trigger.newMap);
    } else if (Trigger.isInsert && Trigger.isAfter) {
        System.debug('Trigger.isInsert and Trigger.new After :' + Trigger.new);
        System.debug('Trigger.isInsert and Trigger.newMap After :' + Trigger.newMap);
    } else if (Trigger.isUpdate && Trigger.isBefore) {
        for (Task eachTask : Trigger.new) {
            if (eachTask.Subject == 'Other') {
                eachTask.Status = 'Not Started';
            }
        }
        System.debug('Trigger.isUpdate Trigger.old Before :' + Trigger.old);
        System.debug('Trigger.isUpdate Trigger.new Before :' + Trigger.new);
        System.debug('Trigger isUpdate Trigger.oldMap before: ' + Trigger.oldMap);
        System.debug('Trigger.isUpdate Trigger.newMap Before :' + Trigger.newMap);
    }
}
