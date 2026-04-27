public with sharing class ContactTriggerHandler {
    public static void beforeInsertHandler(List<Contact> newContactRecords) {
        List<Contact> conList = [SELECT LastName, Phone, Email FROM Contact LIMIT 50000];
        for (Contact newConRecord : newContactRecords) {
            if (newConRecord.AccountId == null) {
                newConRecord.addError('Parent Account is required');
                break;
            }
            for (Contact con : conList) {
                if (
                    con.LastName == newConRecord.LastName &&
                    con.Phone == newConRecord.Phone &&
                    con.Email == newConRecord.Email
                ) {
                    newConRecord.addError('LastName/Phone/Email is already exists');
                }
            }
        }
    }
    public static void afterInsertHandler(List<Contact> newContRecords) {
        List<Group> contactPublicShareGroupId = [
            SELECT Id
            FROM Group
            WHERE Name = 'Contact Innovator Group'
            LIMIT 1
        ];
        List<ContactShare> contactShareList = new List<ContactShare>();
        for (Contact newConRec : newContRecords) {
            ContactShare conShare = new ContactShare();
            conShare.ContactId = newConRec.Id;
            conShare.UserOrGroupId = contactPublicShareGroupId[0].Id;
            conShare.RowCause = 'Manual';
            conShare.ContactAccessLevel = 'Edit';
            contactShareList.add(conShare);
        }
        if (!contactShareList.isEmpty()) {
            insert contactShareList;
        }
    }
    public static void afterUpdateHandler(List<Contact> newRecds, Map<Id, Contact> oldRecords) {
        Set<Id> accIds = new Set<Id>();
        for (Contact conRec : newRecds) {
            if (
                conRec.AccountId != null && conRec.Phone != oldRecords.get(conRec.Id).Phone ||
                conRec.Email != oldRecords.get(conRec.Id).Email
            ) {
                accIds.add(conRec.AccountId);
            }
        }
        List<Account> accList = [SELECT Id, OwnerId FROM Account WHERE Id IN :accIds];
        List<Id> userId = new List<Id>();
        for (Account acc : accList) {
            userId.add(acc.OwnerId);
        }
    }
}
