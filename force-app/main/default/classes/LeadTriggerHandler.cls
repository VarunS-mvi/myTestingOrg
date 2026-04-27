public with sharing class LeadTriggerHandler {
    public static void afterInsertHandler(List<Lead> newRecds) {
        List<Task> taskList = new List<Task>();
        for (Lead eachLead : newRecds) {
            if (eachLead.Id != null) {
                Task newTask = new Task();
                newTask.OwnerId = eachLead.OwnerId;
                newTask.Status = 'In Progress';
                newTask.Subject = 'Send Quote';
                newTask.Description = 'Follow up with the customer';
                newTask.Priority = 'High';
                newTask.WhoId = eachLead.Id;
                taskList.add(newTask);
            }
        }
        if (!taskList.isEmpty()) {
            Database.SaveResult[] saveResults = Database.insert(taskList, false);
            for (Database.SaveResult sr : saveResults) {
                if (sr.isSuccess()) {
                    System.debug('Success created a task: ' + sr.getId());
                } else {
                    for (Database.Error err : sr.getErrors()) {
                        System.debug(
                            'Error status code Id: ' +
                                err.getStatusCode() +
                                ' Error Message: ' +
                                err.getMessage()
                        );
                        System.debug('Error At Fields: ' + err.getFields());
                    }
                }
            }
        }
    }
    public static void beforeDeleteHandler(List<Lead> recordsDelete) {
        for (Lead eachLead : recordsDelete) {
            if (eachLead.Status == 'Working - Contacted') {
                eachLead.addError('Lead with Status = Working - Contacted Can\'t be Deleted');
            }
        }
    }
}
