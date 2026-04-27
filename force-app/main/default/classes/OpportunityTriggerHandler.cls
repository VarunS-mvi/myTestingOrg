public with sharing class OpportunityTriggerHandler {
    public static void beforeUpdateHandler(
        List<Opportunity> newRecords,
        Map<Id, Opportunity> oldMapRecords
    ) {
        for (Opportunity newOppRecod : newRecords) {
            if (
                newOppRecod.StageName != oldMapRecords.get(newOppRecod.Id).StageName &&
                newOppRecod.Probability != null &&
                newOppRecod.ExpectedRevenue != null
            ) {
                newOppRecod.Amount = (newOppRecod.Probability * newOppRecod.ExpectedRevenue);
            }
        }
    }
    public static void afterUpdateHandler(List<Opportunity> newListRecords) {
        List<Task> updatedRecordsList = new List<Task>();
        List<Id> oppTeamMemberList = new List<Id>();
        List<Id> deleteOppTeamMembers = new List<Id>();
        for (Opportunity opp : newListRecords) {
            oppTeamMemberList.add(opp.Id);
        }
        List<OpportunityTeamMember> oppTeamDetails = [
            SELECT Id, OpportunityId
            FROM OpportunityTeamMember
            WHERE OpportunityId IN :oppTeamMemberList
        ];
        for (Opportunity opp : newListRecords) {
            if (opp.StageName == 'Closed Won') {
                Task newTaskRecord = new Task();
                newTaskRecord.OwnerId = opp.OwnerId;
                newTaskRecord.Status = 'In Progress';
                newTaskRecord.Subject = 'Send Quote';
                newTaskRecord.Description = 'Split the Revenue between the Group';
                newTaskRecord.Priority = 'High';
                newTaskRecord.WhatId = opp.Id;
                updatedRecordsList.add(newTaskRecord);
            } else if (opp.StageName == 'Closed Lost') {
                for (OpportunityTeamMember oppTeamMem : oppTeamDetails) {
                    if (oppTeamMem.OpportunityId == opp.Id) {
                        deleteOppTeamMembers.add(opp.Id);
                    }
                }
            }
        }

        if (!deleteOppTeamMembers.isEmpty()) {
            Database.DeleteResult[] deleteResults = Database.delete(deleteOppTeamMembers);
            for (Database.DeleteResult sResult : deleteResults) {
                if (sResult.isSuccess()) {
                    System.debug('Successfully deleted records: ');
                }
                for (Database.Error err : sResult.getErrors()) {
                    System.debug(
                        'Error ' + err.getMessage() + ' Error status code: ' + err.getStatusCode()
                    );
                }
            }
        }
        if (!updatedRecordsList.isEmpty()) {
            Database.SaveResult[] resultUpdated = Database.insert(updatedRecordsList);
            for (Database.SaveResult sResult : resultUpdated) {
                if (sResult.isSuccess()) {
                    System.debug('Successfully Update records: ' + sResult.getId());
                }
                for (Database.Error err : sResult.getErrors()) {
                    System.debug(
                        'Error ' + err.getMessage() + ' Error status code: ' + err.getStatusCode()
                    );
                }
            }
        }
    }
    public static void afterDeleteHandler(List<Opportunity> oldDeleteRecords) {
        Set<Id> accId = new Set<Id>();
        Map<Id, Id> oppVsAccId = new Map<Id, Id>();
        Map<Id, Id> accVsOwnerId = new Map<Id, Id>();
        for (Opportunity eachOpp : oldDeleteRecords) {
            accId.add(eachOpp.AccountId);
            oppVsAccId.put(eachOpp.Id, eachOpp.AccountId);
        }
        List<Account> accList = [SELECT Id, OwnerId FROM Account WHERE Id IN :accId];

        for (Account acc : accList) {
            accVsOwnerId.put(acc.Id, acc.OwnerId);
        }
        List<Task> addTask = new List<Task>();
        for (Opportunity delOpp : oldDeleteRecords) {
            Task newTaskRecord = new Task();

            newTaskRecord.Status = 'In Progress';
            newTaskRecord.Subject = 'Email';
            newTaskRecord.Description = 'Investigate Deleted Opportunity Name- ' + delOpp.StageName;
            newTaskRecord.Priority = 'High';
            newTaskRecord.WhatId = delOpp.AccountId;
            newTaskRecord.OwnerId = accVsOwnerId.get(oppVsAccId.get(delOpp.Id));
            addTask.add(newTaskRecord);
        }
        if (!addTask.isEmpty()) {
            insert addTask;
        }
    }
}
