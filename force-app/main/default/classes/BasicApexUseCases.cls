public with sharing class BasicApexUseCases {
    //Create a method to take firstname,lastName & email, which createa contact record
    public static void createContactRecord(String fName, String lName, String email) {
        List<Contact> insertContactRecords = new List<Contact>();
        if (String.isNotBlank(lName)) {
            Contact con = new Contact();
            con.FirstName = fName;
            con.LastName = lName;
            con.Email = email;
            insertContactRecords.add(con);
            if (insertContactRecords.size() > 0) {
                insert insertContactRecords;
            }
        }
    }
    //Calculate simple interest
    public static Decimal calculateSimpleInterset(
        Double principalAmt,
        Decimal durationInYears,
        Decimal rOI
    ) {
        // Decimal intersetDuration = duration;
        // Date baseyear = Date.newInstance((2000), 1, 1);
        // system.debug('baseYear: ' + baseyear);
        // Integer numOfDays = (intersetDuration * 365.25).intValue();
        // System.debug('numOfDays: ' + numOfDays);
        // Date endDate = baseyear.addDays(numOfDays);
        // System.debug('endDate: ' + endDate);
        // Integer years = endDate.year() - baseyear.year();
        // Integer months = endDate.month() - baseyear.month();
        // Integer days = endDate.day() - baseyear.day();
        // System.debug('years' + years + '-- months' + months + '---days' + days);
        // Decimal totalTime = Decimal.valueOf(years) + (months / 12) + (days / 365);

        // Decimal simpleInt = (principalAmt * totalTime * rOI) / 100;
        // System.debug('simpleInt--' + simpleInt);
        Decimal duration = durationInYears;
        Decimal noOfDays = duration * 365;
        Integer yearsDuration = Math.floor((noOfDays / 365)).intValue();
        Decimal remainingDays = noOfDays - yearsDuration * 365;
        Integer remainingMonths = Math.floor(remainingDays / 30).intValue();
        Decimal finalDays = Math.floor(remainingDays - remainingMonths * 30);
        Decimal simpleInterest = (principalAmt * duration * rOI) / 100;
        System.debug(
            'yearsDuration--' +
                yearsDuration +
                ' remainingMonths---' +
                remainingMonths +
                ' finalDays--' +
                finalDays +
                ' simpleInterest--' +
                simpleInterest
        );
        return simpleInterest;
    }
    //Send email to the recipient address
    public static void sendEmailToCustomer(String emailId) {
        if (String.isNotBlank(emailId) && String.isNotEmpty(emailId)) {
            Messaging.SingleEmailMessage message = new Messaging.SingleEmailMessage();
            // Set the recipient's email address
            // Replace IDs with valid record IDs in your org.
            List<String> toAddressList = new List<String>{ emailId };
            message.toAddresses = toAddressList;
            message.subject = 'Test Message From APEX';
            message.plainTextBody = 'This is the message body and picked from APEX';
            Messaging.SingleEmailMessage[] messages = new List<Messaging.SingleEmailMessage>{
                message
            };
            Messaging.SendEmailResult[] results = Messaging.sendEmail(messages);
            if (results[0].success) {
                System.debug('The email was sent successfully.');
            } else {
                System.debug('The email failed to send: ' + results[0].errors[0].message);
            }
        }
    }
    //Method to get email of all contacts associated with an Account
    public static void getAllContactsOfAccount(String accName) {
        List<String> emailList = new List<String>();
        // List<Account> acc = [SELECT Id, Name FROM Account WHERE Name = :accName LIMIT 1];
        // if (acc.size() == 1) {
        //     List<Contact> conList = [
        //         SELECT Id, Name, Email
        //         FROM Contact
        //         WHERE AccountId = :acc[0].Id
        //     ];
        //     if (conList.size() > 0) {
        //         for (Contact conEmail : conList) {
        //             if (conEmail.Email != null) {
        //                 emailList.add(conEmail.Email);
        //             }
        //         }
        //     }
        // }
        if (accName != null) {
            List<Contact> conList = [SELECT Id, Email FROM Contact WHERE Account.Name = :accName];

            if (conList.size() > 0) {
                for (Contact conEmail : conList) {
                    if (conEmail.Email != null) {
                        emailList.add(conEmail.Email);
                    }
                }
            }
        }
        System.debug(emailList);
    }

    //Method with accountName and ContactName,Check any parent child relation exits
    public static Boolean checkParentChildRelationExists(String accName, String conName) {
        List<Contact> conRecords = [
            SELECT Id
            FROM Contact
            WHERE Name = :conName AND Account.Name = :accName
        ];
        if (conRecords.size() > 0) {
            return true;
        }
        return false;
    }

    //Check if a person Vote or not based on input age
    public static String checkVoteEligilibity(String dateOfBirth_MMDDYYYY) {
        Date dob = Date.parse(dateOfBirth_MMDDYYYY);
        Date todayDate = Date.today();
        Integer daysInBetween = dob.daysBetween(todayDate);
        Decimal eligilibty = daysInBetween / 365.25;
        if (eligilibty >= 18) {
            return 'Valid to Vote';
        }
        return 'Ineligible To Vote';
    }
    public class MyException extends Exception {
    }
    //split the bill ammount among the persons
    public static Decimal splitBillAmount(Integer noOfPersons, Decimal ammountBill) {
        if (noOfPersons != null & ammountBill != null) {
            return ammountBill / noOfPersons;
        } else {
            throw new MyException('noOfPersons & amountBill should not be empty');
        }
    }

    //checks number divisible by 7 & 11
    public static Boolean checkDivisibility(Integer num) {
        if (Math.mod(num, 77) == 0) {
            return true;
        }
        return false;
    }

    //Check whether a plant is indoor or outdoor using CusotmMetaData
    public static String checkPlantType(String ptName) {
        // Map<String, List<String>> plantType = new Map<String, List<String>>();
        // List<String> indoorPlantList = new List<String>{ 'Z Plant', 'Spider', 'Pothos' };
        // List<String> outdoorPlantList = new List<String>{ 'Peace Lily', 'Anthurium', 'Orchid' };
        // plantType.put('Indoor Plant', indoorPlantList);
        // plantType.put('Outdoor Plant', outdoorPlantList);
        // for (String key : plantType.keySet()) {
        //     List<String> plantList = plantType.get(key);
        //     for (String plantResult : plantList) {
        //         if (plantResult == ptName) {
        //             return key;
        //         }
        //     }
        // }
        // List<PlantType__mdt> plantType = [
        //     SELECT Id, MasterLabel, Plant_Types__c
        //     FROM PlantType__mdt
        // ];
        // for (PlantType__mdt plantT : plantType) {
        //     if ((String)plantT.MasterLabel == ptName) {
        //         return plantT.Plant_Types__c;
        //     }
        // }
        List<PlantType__mdt> platInf = [
            SELECT Id, MasterLabel, Plant_Types__c
            FROM PlantType__mdt
            WHERE MasterLabel = :ptName
        ];
        if (platInf.size() == 1) {
            return platInf[0].Plant_Types__c;
        }
        return 'Not Found';
    }
    //method for acronyms using Custom Settings
    public static String getAcronym(String acroynm) {
        List<Acronyms__c> fullForm = [
            SELECT Id, Name, FullVersion__c
            FROM Acronyms__c
            WHERE Name = :acroynm
            LIMIT 1
        ];
        if (fullForm.size() == 1) {
            return fullForm[0].FullVersion__c;
        }
        return 'No Such Acroynm Present';
    }

    //Identify last 5 created tasks today
    public static List<Task> lastTasksCreated() {
        List<Task> todayCreatedTasks = [
            SELECT Id, Subject
            FROM Task
            WHERE CreatedDate = TODAY
            ORDER BY Subject DESC
            LIMIT 2
        ];
        if (todayCreatedTasks.size() > 0) {
            return todayCreatedTasks;
        }
        return null;
    }
    //full name from email id firstName_lastName@abc.com
    public static String getNameFromEmail(String emailId) {
        string fullName = '';
        if (String.isNotBlank(emailId)) {
            String name = emailId.substringBefore('@');
            // List<String> strName = name.split('_');
            // if (strName.size() == 2) {
            //     fullName = strName[0] + ' ' + strName[1];
            // }
            fullName = name.replace('_', ' ');
        }
        return fullName;
    }
    //generates fibonacci series list up to a number
    public static List<Integer> fibonacciNumbers(Integer num) {
        List<Integer> fibList = new List<Integer>();
        Integer a = 0, b = 1;
        fibList.add(a);
        fibList.add(b);
        for (Integer i = 2; i <= num; i++) {
            Integer c = a + b;
            a = b;
            b = c;
            fibList.add(c);
        }
        return fibList;
    }
    //method to return sum of all number
    public static Integer sumOfAllNumbers(Integer num) {
        return num * (num + 1) / 2;
    }
    //find min and max numbers from the list
    public static void minAndMax() {
        List<Integer> num = new List<Integer>{ 2, 5, 1, 4 };
        num.sort();
        Integer min = num[0];
        Integer max = num[num.size() - 1];
        System.debug(min + '*********' + max);
    }
    //find logIn user details(take help of UserInfo class)
    public static void fetchingUserInformation() {
        String localInfo = UserInfo.getLocale();
        String timeZoneInfo = String.valueOf(UserInfo.getTimeZone());
        String userIdInfo = UserInfo.getUserId();
        User userInformation = [SELECT Id, LastLoginDate FROM User WHERE Id = :userIdInfo];
        String userLastLoginInfo = '';
        if (userInformation != null) {
            userLastLoginInfo = String.valueOf(userInformation.LastLoginDate);
        }
        System.debug(userLastLoginInfo);
    }
    //find the object dynamically
    public static String fetchObjectTypeDynamically(Id providedId) {
        String givenId = String.valueOf(providedId);
        Map<String, Schema.SObjectType> gd = Schema.getGlobalDescribe();
        for (Schema.SObjectType objType : gd.values()) {
            Schema.DescribeSObjectResult objDescb = objType.getDescribe();
            if (objDescb.isAccessible()) {
                if (givenId.left(3) == objDescb.getKeyPrefix()) {
                    return String.valueOf(objDescb.getSObjectType());
                }
            }
        }
        return 'No Object of provided Id';
    }
    //check Lead duplicate when a new Lead creates

    public static Boolean checkDuplicateLead(Lead leadDuplicateCheck) {
        List<Lead> checkDup = [
            SELECT Id
            FROM Lead
            WHERE
                Id != :leadDuplicateCheck.Id
                AND Name = :leadDuplicateCheck.Name
                AND Email = :leadDuplicateCheck.Email
        ];
        if (checkDup.size() == 0) {
            return false;
        }
        return true;
    }
    //Check whether 2 contacts have same account type
    public static Boolean checkContactAccount(Contact con1, Contact con2) {
        if (con1 != null && con2 != null) {
            if (con1.AccountId == con2.AccountId) {
                return true;
            }
        }
        return false;
    }

    //method to find higest Revenue Account
    public static Account higestRevenueAccount() {
        List<Account> accList = [
            SELECT Id, AnnualRevenue
            FROM Account
            WHERE AnnualRevenue != NULL
            ORDER BY AnnualRevenue DESC
            LIMIT 1
        ];
        if (accList.size() == 1) {
            return accList[0];
        }
        return null;
    }

    //merge all cases associated to 2 different queue to the list and return
}
