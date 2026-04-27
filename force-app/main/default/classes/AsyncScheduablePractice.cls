public with sharing class AsyncScheduablePractice implements Schedulable {
    public void execute(SchedulableContext sCont) {
        // List<Opportunity> oppRecod = [
        //     SELECT Id, Probability
        //     FROM Opportunity
        //     WHERE Name LIKE 'Test%'
        // ];
        // for (Opportunity opp : oppRecod) {
        //     opp.Probability = 50;
        // }
        // if (oppRecod.size() > 0) {
        //     update oppRecod;
        // }
        AsycnBatchPractice aBP = new AsycnBatchPractice();
        Database.executeBatch(aBP);
    }
}
