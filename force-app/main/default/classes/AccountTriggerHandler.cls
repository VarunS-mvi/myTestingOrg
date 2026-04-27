public with sharing class AccountTriggerHandler {
    public static void beforeUpdateHandler(List<Account> newAccRecords) {
        for (Account newAccRecord : newAccRecords) {
            if (
                newAccRecord.Industry == 'Agriculture' &&
                newAccRecord.Type == 'Customer - Direct' &&
                newAccRecord.Ownership == 'Private'
            ) {
                newAccRecord.addError(
                    'Indsutry=Agriculture, Type=Customer - Direct & OwnerShip=Private Is not allowed'
                );
            }
        }
    }
    public static void afterInsertHandler(List<Account> newAccRecords) {
        List<Contact> newConList = new List<Contact>();
        for (Account eachNewAcc : newAccRecords) {
            if (eachNewAcc.Number_Of_Contacts__c != null) {
                for (Integer i = 0; i < eachNewAcc.Number_Of_Contacts__c; i++) {
                    Contact newCon = new Contact();
                    newCon.LastName = eachNewAcc.Name + i;
                    newCon.AccountId = eachNewAcc.Id;
                    newConList.add(newCon);
                }
            }
        }
        if (!newConList.isEmpty()) {
            insert newConList;
        }
    }
    public static void afterUpdateHandler(
        List<Account> newAccRecords,
        Map<Id, Account> oldAccRecords
    ) {
        List<Id> accIds = new List<Id>();
        List<Id> accDeleteIds = new List<Id>();
        Map<Id, Account> mapAcc = new Map<Id, Account>();
        Decimal absDeleteCount = 0;
        List<Contact> newConList = new List<Contact>();
        for (Account accEach : newAccRecords) {
            if (accEach.Website != oldAccRecords.get(accEach.Id).Website) {
                accIds.add(accEach.Id);
                mapAcc.put(accEach.Id, accEach);
            }
            if (
                accEach.Number_Of_Contacts__c != null &&
                accEach.Number_Of_Contacts__c != oldAccRecords.get(accEach.Id).Number_Of_Contacts__c
            ) {
                Decimal createConCount =
                    accEach.Number_Of_Contacts__c -
                    oldAccRecords.get(accEach.Id).Number_Of_Contacts__c;
                if (createConCount > 0) {
                    //5-2=3
                    for (Integer i = 0; i < createConCount; i++) {
                        Contact newCon = new Contact();
                        newCon.LastName = accEach.Name;
                        newCon.AccountId = accEach.Id;
                        newConList.add(newCon);
                    }
                    if (!newConList.isEmpty()) {
                        insert newConList;
                    }
                }
                if (createConCount < 0) {
                    //2-5=-3

                    absDeleteCount = Math.abs(createConCount);

                    accDeleteIds.add(accEach.Id);
                }
            }
        }
        List<Contact> conList = [
            SELECT Id, Email, AccountId
            FROM Contact
            WHERE AccountId IN :accIds
        ];
        List<Contact> conDeleteList = [
            SELECT Id, Email, AccountId
            FROM Contact
            WHERE AccountId IN :accDeleteIds
        ];
        if (!conList.isEmpty()) {
            for (Contact con : conList) {
                con.Email = mapAcc.get(con.AccountId).Website;
            }
            update conList;
        }
        if (!conDeleteList.isEmpty()) {
            List<Contact> deleteList = new List<Contact>();
            for (Integer i = 0; i < absDeleteCount; i++) {
                deleteList.add(conDeleteList[i]);
            }
            if (!deleteList.isEmpty()) {
                delete deleteList;
            }
        }
    }
}
