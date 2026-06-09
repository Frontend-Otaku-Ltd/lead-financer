@IsTest
private class CaseTriggerHandlerTest {

    @IsTest
    static void appliesDefaultsWhenFieldsBlank() {
        Case c = new Case(Subject = 'Need help');

        Test.startTest();
        insert c;
        Test.stopTest();

        Case inserted = [SELECT Priority, Origin FROM Case WHERE Id = :c.Id];
        System.assertEquals('Medium', inserted.Priority, 'Priority should default to Medium');
        System.assertEquals('Web', inserted.Origin, 'Origin should default to Web');
    }

    @IsTest
    static void preservesProvidedValues() {
        Case c = new Case(Subject = 'Urgent issue', Priority = 'High', Origin = 'Phone');

        Test.startTest();
        insert c;
        Test.stopTest();

        Case inserted = [SELECT Priority, Origin FROM Case WHERE Id = :c.Id];
        System.assertEquals('High', inserted.Priority, 'Existing priority should be preserved');
        System.assertEquals('Phone', inserted.Origin, 'Existing origin should be preserved');
    }

    @IsTest
    static void handlesBulkInsert() {
        List<Case> cases = new List<Case>();
        for (Integer i = 0; i < 200; i++) {
            cases.add(new Case(Subject = 'Bulk ' + i));
        }

        Test.startTest();
        insert cases;
        Test.stopTest();

        Integer defaulted = [SELECT COUNT() FROM Case WHERE Priority = 'Medium' AND Origin = 'Web'];
        System.assertEquals(200, defaulted, 'All bulk Cases should receive defaults');
    }
}
