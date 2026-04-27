@isTest
public with sharing class AsyncScheduableTest {
    // @TestSetup
    // static void makeData() {
    //     List<Opportunity> oppRecord = new List<Opportunity>();
    //     for (Integer i = 0; i < 500; i++) {
    //         Opportunity opp = new Opportunity(
    //             Name = 'Test' + i,
    //             StageName = 'Prospecting',
    //             CloseDate = Date.today()
    //         );

    //         oppRecord.add(opp);
    //     }
    //     insert oppRecord;
    // }
    @isTest
    private static void queuableTest() {
        String sch = '0 0 0 21 2 ?';
        List<Opportunity> oppRecList = DataFactoryTest.createOpportunitiesTest(500, true);
        Test.startTest();
        String jobId = System.schedule('Process Opp', sch, new AsyncScheduablePractice());
        Test.stopTest();
        List<Opportunity> checkList = [SELECT Id FROM Opportunity WHERE Probability = 50];
        System.assertEquals(500, checkList.size(), 'Probability didnt changed');
    }
}
