public with sharing class AsycnBatchPractice implements Database.Batchable<sObject>, Database.Stateful {
    public Integer recordCount = 0;
    public Database.QueryLocator start(Database.BatchableContext batCont) {
        // System.debug('Before Queryies: ' + Limits.getQueries());
        // System.debug('Before QueryRows: ' + Limits.getQueryRows());
        // System.debug('Before LimitQueries: ' + Limits.getLimitQueries());
        // System.debug('Before QueryLocatorRows: ' + Limits.getQueryLocatorRows());

        String qu = 'SELECT Id FROM Opportunity WHERE CloseDate = LAST_N_DAYS:15';
        // System.debug('After Queryies: ' + Limits.getQueries());
        // System.debug('After QueryRows: ' + Limits.getQueryRows());
        // System.debug('After LimitQueries: ' + Limits.getLimitQueries());
        // System.debug('After QueryLocatorRows: ' + Limits.getQueryLocatorRows());
        return Database.getQueryLocator(qu);
    }
    public void execute(Database.BatchableContext batCont, List<Opportunity> opp) {
        for (Opportunity eachOpp : opp) {
            eachOpp.LeadSource = 'Web';
        }
        recordCount = recordCount + opp.size();
        update opp;
    }
    public void finish(Database.BatchableContext batCont) {
        system.debug('Record Counts: ' + recordCount);
    }
}
