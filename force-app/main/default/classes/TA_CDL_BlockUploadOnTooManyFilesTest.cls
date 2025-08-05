@isTest
public class TA_CDL_BlockUploadOnTooManyFilesTest {

    @isTest
    static void testUploadAllowed() {
        ace_File__c file = new ace_File__c(Type__c = 'Tax Equalization');
        insert file;

        ContentVersion version = new ContentVersion(
            Title = 'Test Doc',
            PathOnClient = 'test.txt',
            VersionData = Blob.valueOf('Test file content')
        );
        insert version;

        Id docId = [SELECT ContentDocumentId FROM ContentVersion WHERE Id = :version.Id].ContentDocumentId;

        ContentDocumentLink cdl = new ContentDocumentLink(
            LinkedEntityId = file.Id,
            ContentDocumentId = docId,
            ShareType = 'V',
            Visibility = 'AllUsers'
        );

        TA_CDL_BlockUploadOnTooManyFiles validator = new TA_CDL_BlockUploadOnTooManyFiles();
        validator.BeforeInsert(new List<ContentDocumentLink>{ cdl });

        System.assertEquals(false, cdl.getErrors().size() > 0, 'Should not block first upload');
    }

    @isTest
    static void testUploadBlockedDueToExistingCDL() {
        ace_File__c file = new ace_File__c(Type__c = 'Other');
        insert file;

        ContentVersion existingVersion = new ContentVersion(
            Title = 'Existing File',
            PathOnClient = 'existing.pdf',
            VersionData = Blob.valueOf('Existing content')
        );
        insert existingVersion;

        Id existingDocId = [SELECT ContentDocumentId FROM ContentVersion WHERE Id = :existingVersion.Id].ContentDocumentId;

        ContentDocumentLink existingCdl = new ContentDocumentLink(
            LinkedEntityId = file.Id,
            ContentDocumentId = existingDocId,
            ShareType = 'V',
            Visibility = 'AllUsers'
        );
        insert existingCdl;

        ContentVersion newVersion = new ContentVersion(
            Title = 'New File',
            PathOnClient = 'new.pdf',
            VersionData = Blob.valueOf('New content')
        );
        insert newVersion;

        Id newDocId = [SELECT ContentDocumentId FROM ContentVersion WHERE Id = :newVersion.Id].ContentDocumentId;

        ContentDocumentLink newCdl = new ContentDocumentLink(
            LinkedEntityId = file.Id,
            ContentDocumentId = newDocId,
            ShareType = 'V',
            Visibility = 'AllUsers'
        );

        TA_CDL_BlockUploadOnTooManyFiles validator = new TA_CDL_BlockUploadOnTooManyFiles();
        validator.BeforeInsert(new List<ContentDocumentLink>{ newCdl });

        System.assertEquals(true, newCdl.getErrors().size() > 0, 'Should block second upload');
        System.assertEquals('This is the error for shared files', newCdl.getErrors()[0].getMessage());
    }
}