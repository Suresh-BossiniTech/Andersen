public with sharing class ace_FilesDao {

     
        public List<ace_File__c> saveAceFiles(List<ace_File__c> files){
            upsert files;
            return files;
        }

      public List<ace_File__c> fetchAceFilesVisibleToExternalAudiencesById(Set<Id> aceFileIds) {
          return [
              SELECT Id, Internal_Review_Status__c 
              FROM ace_File__c
              WHERE Internal_Review_Status__c = 'Approved' 
                AND Id IN :aceFileIds
          ];
      }

      public List<ace_File__c> fetchVisibleFiles() {
          return [
              SELECT Id, File_Name__c, Shared_File_Name__c, File_Type__c, Upload_Date__c,
                     Uploaded_By__r.Name, Work_Record__r.Name, Engagement__c, Engagement__r.Name
              FROM ace_File__c
              WHERE Uploaded_By__c != null AND Engagement__c != NULL
          ];
      }

      public List<ace_File__c> fetchFilesByEngagementId(Id engagementId) {
          return [
              SELECT Id, File_Name__c, Shared_File_Name__c, File_Type__c, Upload_Date__c,
                     Uploaded_By__r.Name, Work_Record__r.Name, Engagement__c
              FROM ace_File__c
              WHERE Engagement__c = :engagementId
          ];
      }

      public List<ClientDocumentCenterCtrl.EngagementSummary> fetchEngagementsWithFiles(Integer batchSize, Integer offset) {
          List<AggregateResult> results = [
              SELECT Engagement__c engagementId, Engagement__r.Name engagementName
              FROM ace_File__c
              WHERE Engagement__c != NULL
              GROUP BY Engagement__c, Engagement__r.Name
              ORDER BY Engagement__c
              LIMIT :batchSize
              OFFSET :offset
          ];

          List<ClientDocumentCenterCtrl.EngagementSummary> summaries = new List<ClientDocumentCenterCtrl.EngagementSummary>();
          for (AggregateResult ar : results) {
              ClientDocumentCenterCtrl.EngagementSummary summary = new ClientDocumentCenterCtrl.EngagementSummary();
              summary.engagementId = (String)ar.get('engagementId');
              summary.engagementName = (String)ar.get('engagementName');
              summaries.add(summary);
          }
          return summaries;
      } 
  }