@isTest
public class BasicApexUseCasesTest {
    @isTest
    public static void createContactRecord_Test() {
        String fName = 'mark';
        String lName = 'Peter';
        String email = 'mark.Peter@gmail.com';
        test.startTest();
        BasicApexUseCases.createContactRecord(fName, lName, email);
        test.stopTest();
        List<Contact> testContact = [
            SELECT Id, FirstName, LastName, Email
            FROM Contact
            WHERE FirstName = :fName AND LastName = :lName AND Email = :email
        ];
        System.assertEquals(
            1,
            testContact.size(),
            'Only a single Contact Should have been created'
        );
    }
    @isTest
    public static void calculateSimpleInterset_HappyPath() {
        Double principalAmt = 10000;
        Decimal durationInYears = 10;
        Decimal rOI = 10;
        test.startTest();
        Decimal result = BasicApexUseCases.calculateSimpleInterset(
            principalAmt,
            durationInYears,
            rOI
        );
        test.stopTest();
        System.assertEquals(10000, result, 'The SI for give is not matched');
    }
    @isTest
    public static void calculateSimpleInterset_negitivePath() {
        Double principalAmt = 10000;
        Decimal durationInYears = 4.5;
        Decimal rOI = 10;
        test.startTest();
        Decimal result = BasicApexUseCases.calculateSimpleInterset(
            principalAmt,
            durationInYears,
            rOI
        );
        test.stopTest();
        System.assertNotEquals(10000, result, 'The SI for give is not matched');
    }
}
