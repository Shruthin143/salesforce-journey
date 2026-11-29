public class ContentDocumentLinkHelper {
 	////////////////////////BEFORE INSERT METHODS////////////////////////////   
    
   ////////////////////////BEFORE UPDATE METHODS////////////////////////////
    
   ////////////////////////BEFORE DELETE METHODS////////////////////////////
    

   ////////////////////////AFTER INSERT METHODS////////////////////////////  

    
   ////////////////////////AFTER UPDATE METHODS////////////////////////////  
        public static void afterInsertAttachFileToParentAccount(Map<Id, ContentDocumentLink> newRecordsMap){
        List<ContentDocumentLink> linksToInsert = new List<ContentDocumentLink>();
        set<Id> accountIds = new Set<Id>();
        set<Id> taskIds = new Set<Id>();
        set<Id> caseIds = new Set<Id>();
        set<Id> eventIds = new Set<Id>();
        Map<Id, ContentDocumentLink> idCdls = new Map<Id, ContentDocumentLink>();
        for(ContentDocumentLink cdl : newRecordsMap.values()){
            if(cdl.LinkedEntityId == null) continue;
            String objectName = cdl.LinkedEntityId.getSObjectType().getDescribe().getName();            
            if(cdl.LinkedEntityId <> null){
                //system.debug('ObjectName is '+ objectName);
                idCdls.put(cdl.LinkedEntityId, cdl);
                if(objectName == 'Task'){
                    system.debug('Task found');
					taskIds.add(cdl.LinkedEntityId);
                }else if(objectName == 'Case'){
                	caseIds.add(cdl.LinkedEntityId);
                }else if(objectName == 'Event'){
                    eventIds.add(cdl.LinkedEntityId);
                }
            }
        }
        for(Task t : [select id, whatId from Task where Id IN :taskIds]){
        	String objectName = t.whatId.getSObjectType().getDescribe().getName();
            ContentDocumentLink cdl = idCdls.get(t.Id);
            if(objectName == 'Account'){
                ContentDocumentLink newCdl = new ContentDocumentLink(LinkedEntityId = t.WhatId,
                                                                     ContentDocumentId = cdl.ContentDocumentId,
                                                                     ShareType = cdl.ShareType,
                                                                     visibility = cdl.Visibility);   
                linksToInsert.add(newCdl);
            }
        }
        insert linksToInsert;
    }
   ////////////////////////AFTER DELETE METHODS//////////////////////////// 
   
   ////////////////////////AFTER UNDELETE METHODS////////////////////////////  

}