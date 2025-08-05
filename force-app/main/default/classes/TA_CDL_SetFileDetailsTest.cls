@isTest
public class TA_CDL_SetFileDetailsTest {
    
    private static User createStandardUser() {
        Profile p = [SELECT Id FROM Profile WHERE Name = 'Standard User' LIMIT 1];
        User u = new User(
            Alias = 'stdusr',
            Email = 'standarduser@example.com',
            EmailEncodingKey = 'UTF-8',
            LastName = 'Standard',
            LanguageLocaleKey = 'en_US',
            LocaleSidKey = 'en_US',
            ProfileId = p.Id,
            TimeZoneSidKey = 'America/Los_Angeles',
            UserName = 'testsduser001@example.com'
        );
        insert u;
        return u;
    }

    @isTest
    static void testAfterInsertLogic_ContentDocumentLink() {
        User stdUser = createStandardUser();

        System.runAs(stdUser) {
            ace_File__c aceFile = new ace_File__c(Type__c  = 'Tax Equalization');
            insert aceFile;

            ContentVersion cv = new ContentVersion(
                Title = 'TestFile.pdf',
                PathOnClient = 'TestFile.pdf',
                VersionData = Blob.valueOf('Sample content')
            );
            insert cv;

            cv = [SELECT Id, ContentDocumentId FROM ContentVersion WHERE Id = :cv.Id];

            ContentDocumentLink cdl = new ContentDocumentLink(
                ContentDocumentId = cv.ContentDocumentId,
                LinkedEntityId = aceFile.Id,
                ShareType = 'V',
                Visibility = 'AllUsers'
            );

            Test.startTest();
            insert cdl;
            Test.stopTest();

            ace_File__c updatedFile = [
                SELECT Id, File_Name__c, File_Size__c, File_Type__c, Upload_Date__c, Uploaded_By__c
                FROM ace_File__c
                WHERE Id = :aceFile.Id
            ];

            System.assertEquals('TestFile.pdf', updatedFile.File_Name__c, 'File name should match');
            System.assertNotEquals(null, updatedFile.File_Size__c, 'File size should be populated');
            System.assertEquals(stdUser.Id, updatedFile.Uploaded_By__c, 'Uploader should match current user');
        }
    }
}