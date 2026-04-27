public with sharing class AsyncQueaueablePractice implements Queueable {
    private List<Account> accList;
    private List<Opportunity> oppList;
    public AsyncQueaueablePractice(List<Account> accountList, List<Opportunity> opportunityList) {
        this.accList = accountList;
        this.oppList = opportunityList;
    }
    public void execute(QueueableContext quContext) {
        if (!accList.isEmpty() && !oppList.isEmpty()) {
            Integer oppCount = oppList.size();
            Integer accCount = accList.size();

            for (Integer i = 0; i < oppCount; i++) {
                Integer accIndexCount = Math.mod(i, accCount);
                oppList[i].AccountId = accList[accIndexCount].Id;
            }
        }

        update oppList;
    }
    //     List<Account> accList=[SELECT Id FROM Account WHERE AnnualRevenue>50000];
    // List<Opportunity> oppList=[SELECT Id, OwnerId FROM Opportunity WHERE Name LIKE 'Test%'];
    // AsyncQueaueablePractice aQP=new AsyncQueaueablePractice(accList,oppList);
    // Id queueJobId=System.enqueueJob(aQP);
}
