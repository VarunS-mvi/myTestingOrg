@isTest
public with sharing class DataFactoryTest {
    public static List<Opportunity> createOpportunitiesTest(Integer count, Boolean insertRecords) {
        List<Opportunity> oppRecord = new List<Opportunity>();
        for (Integer i = 0; i < count; i++) {
            Opportunity opp = new Opportunity(
                Name = 'Test' + i,
                StageName = 'Prospecting',
                CloseDate = Date.today()
            );

            oppRecord.add(opp);
        }
        if (insertRecords) {
            insert oppRecord;
        }
        return oppRecord;
    }
}
