public with sharing class CaseTriggerHandler {
    public static void beforeDeleteHandler(List<Case> records) {
        List<Id> caseIds = new List<Id>();
        Id currentUserProfileId = UserInfo.getProfileId();
        List<Profile> profileIds = [
            SELECT Id
            FROM Profile
            WHERE Name = 'System Administrator'
            LIMIT 1
        ];
        if (profileIds[0].Id != currentUserProfileId) {
            for (Case caseRecord : records) {
                caseRecord.addError('You do not have right permission');
            }
        }
    }
}
