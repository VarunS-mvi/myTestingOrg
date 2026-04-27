@isTest
public with sharing class AsyncQueaueablePracticeTest {
    @TestSetup
    static void oppData() {
        List<Opportunity> oppRecords = new List<Opportunity>();
        for (Integer i = 0; i < 500; i++) {
            Opportunity opp = new Opportunity(
                Name = 'Test' + i,
                StageName = 'Prospecting',
                CloseDate = Date.today().addDays(-7)
            );
            oppRecords.add(opp);
        }
        insert oppRecords;
        List<Account> accRecords = new List<Account>();
        for (Integer i = 0; i < 100; i++) {
            Account acc = new Account(Name = 'Test' + i, AnnualRevenue = 200000);
        }
        insert accRecords;
    }

    @isTest
    private static void AsyncQueaueablePracticeTesting() {
        List<Account> accRecords = [SELECT Id FROM Account WHERE AnnualRevenue > 50000];
        List<Opportunity> oppRecords = [
            SELECT Id, OwnerId
            FROM Opportunity
            WHERE Name LIKE 'Test%'
        ];
        AsyncQueaueablePractice aQP = new AsyncQueaueablePractice(accRecords, oppRecords);
        Test.startTest();
        System.enqueueJob(aQP);
        Test.stopTest();
        System.assertEquals(
            accRecords[0].Id,
            oppRecords[0].AccountId,
            'Record Account Id are not Assigned'
        );
    }
}
