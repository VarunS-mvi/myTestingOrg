@isTest
public class AsyncFutureTest {
    @isTest
    private static void countNumberOfAssociatedContactsTest() {
        List<Account> accRec = new List<Account>();
        for (integer i = 0; i < 250; i++) {
            accRec.add(new Account(Name = 'Test' + i, Rating = 'Hot'));
        }
        if (!accRec.isEmpty()) {
            insert accRec;
        }
        List<Contact> conRec = new List<Contact>();
        List<Id> accIds = new List<Id>();
        integer accCount = 10;
        for (Account acc : accRec) {
            for (integer i = 0; i < 5; i++) {
                conRec.add(new Contact(FirstName = acc.Name, LastName = 'Test' + i));
            }
            accCount--;
            accIds.add(acc.Id);
        }
        insert conRec;
        Test.startTest();
        AsyncFuture.countNumberOfAssociatedContacts(accIds);
        Test.stopTest();
        List<Account> acc = [SELECT Id, Number_of_Contacts__c FROM Account WHERE Id = :accIds];
        System.assertNotEquals(1, acc[0].Number_of_Contacts__c, 'Number of contacts are not equal');
    }
}
