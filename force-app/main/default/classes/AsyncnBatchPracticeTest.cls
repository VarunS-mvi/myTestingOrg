@isTest
public with sharing class AsyncnBatchPracticeTest {
    @TestSetup
    static void oppData() {
        system.debug('Start of Test Setup Method');
        system.debug(
            'DML Statements consumed= ' +
                Limits.getDmlStatements() +
                'of ' +
                Limits.getLimitDmlStatements()
        );
        Test.loadData(Opportunity.SObjectType, 'OppRecords50');
        system.debug(
            'DML Statements consumed after Test.loadData = ' +
                Limits.getDmlStatements() +
                'of ' +
                Limits.getLimitDmlStatements()
        );
    }
    @isTest
    public static void executeBatchTest() {
        system.debug('Start of Test Method');
        system.debug(
            'DML Statements consumed= ' +
                Limits.getDmlStatements() +
                'of ' +
                Limits.getLimitDmlStatements()
        );
        List<Opportunity> batchOpp = [SELECT Id FROM Opportunity WHERE CloseDate = LAST_N_DAYS:15];
        system.debug(
            'DML Statements consumed after Test.loadData = ' +
                Limits.getDmlStatements() +
                'of ' +
                Limits.getLimitDmlStatements()
        );
        Test.startTest();
        system.debug(
            'DML Statements consumed at Begining of Test.startTest() = ' +
                Limits.getDmlStatements() +
                'of ' +
                Limits.getLimitDmlStatements()
        );
        AsycnBatchPractice abp = new AsycnBatchPractice();
        Id batchId = Database.executeBatch(abp);
        system.debug(
            'DML Statements consumed before Test.stopTest() = ' +
                Limits.getDmlStatements() +
                'of ' +
                Limits.getLimitDmlStatements()
        );
        Test.stopTest();
        system.debug(
            'DML Statements consumed after Test.stopTest() = ' +
                Limits.getDmlStatements() +
                'of ' +
                Limits.getLimitDmlStatements()
        );
        List<Opportunity> checkOpp = [SELECT Id FROM Opportunity WHERE LeadSource = 'Web'];
        System.assertEquals(50, checkOpp.size(), 'Assert Failed');
    }
}
