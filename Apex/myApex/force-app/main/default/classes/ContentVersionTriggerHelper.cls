public class ContentVersionTriggerHelper {
    ////////////////////////BEFORE INSERT METHODS////////////////////////////   
    
   ////////////////////////BEFORE UPDATE METHODS////////////////////////////
    
   ////////////////////////BEFORE DELETE METHODS////////////////////////////
    

   ////////////////////////AFTER INSERT METHODS////////////////////////////  
    public static void afterInsertCreatePublicLink(Map<Id, ContentVersion> newRecordsMap){
        system.debug('Entered the afterInsert event');
        Map<Id, ContentVersion> cdMap = new Map<Id, ContentVersion>();
        List<Public_File_Links__c> publicFiles = new List<Public_File_Links__c>();
        List<ContentDistribution> cdList = new List<ContentDistribution>();
        for(ContentVersion cv : newRecordsMap.values()){
            String objectName = cv.FirstPublishLocationId.getSObjectType().getDescribe().getName();
            system.debug('first attached object name '+objectName);
            if(objectName == 'Account'){
                cdMap.put(cv.ContentDocumentId, cv);
                ContentDistribution cd = new ContentDistribution();
                cd.ContentVersionId = cv.Id;
                cd.Name = cv.Title;
                cd.PreferencesAllowViewInBrowser = true;
                cd.PreferencesNotifyOnVisit = false;
                
                cdList.add(cd);
            }
        }
        insert cdList;
        if(!cdMap.isEmpty()){
            for(ContentDistribution cdb : [select id,ContentDocumentId, DistributionPublicUrl,contentDownloadUrl 
                                           from ContentDistribution 
                                           where ContentDocumentId IN :cdMap.Keyset() ]){
                ContentVersion cv = cdMap.get(cdb.ContentDocumentId);
				Public_File_Links__c pf = new Public_File_Links__c();
				pf.File_Title__c = cv.Title;
				pf.Link_to_File__c = cdb.contentDownloadUrl;
				publicFiles.add(pf);                                               
            }
            insert publicFiles;
        }
    }
    
   ////////////////////////AFTER UPDATE METHODS////////////////////////////  
    
   ////////////////////////AFTER DELETE METHODS//////////////////////////// 
   
   ////////////////////////AFTER UNDELETE METHODS////////////////////////////  
}