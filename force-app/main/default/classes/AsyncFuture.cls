public with sharing class AsyncFuture {
    @future
    public static void countNumberOfAssociatedContacts(List<Id> accIdList) {
        List<Account> accList = [
            SELECT Id, (SELECT Id FROM Contacts)
            FROM Account
            WHERE Id IN :accIdList
        ];
        for (Account acc : accList) {
            if (acc.Contacts.size() > 0) {
                acc.Number_of_Contacts__c = acc.Contacts.size();
            }
        }
        if (!accList.isEmpty()) {
            Database.update(accList, false);
        }
    }
}
