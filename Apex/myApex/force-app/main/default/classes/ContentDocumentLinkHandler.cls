public class ContentDocumentLinkHandler {
    ////////////////////////BEFORE INSERT METHODS////////////////////////////   
    public static void beforeInsert(){
        
    }
   ////////////////////////BEFORE UPDATE METHODS////////////////////////////
    public static void beforeUpdate(){
        
    }    
   ////////////////////////BEFORE DELETE METHODS////////////////////////////
    public static void beforeDelete(){
        
    }    

   ////////////////////////AFTER INSERT METHODS////////////////////////////  
    public static void afterInsert(Map<Id, ContentDocumentLink> newRecordsMap){
        ContentDocumentLinkHelper.afterInsertAttachFileToParentAccount(newRecordsMap);
    }
    
   ////////////////////////AFTER UPDATE METHODS////////////////////////////  
    public static void afterUpdate(Map<Id, ContentDocumentLink> newRecordsMap){
    }    
   ////////////////////////AFTER DELETE METHODS//////////////////////////// 
    public static void afterDelete(){
        
    }   
   ////////////////////////AFTER UNDELETE METHODS////////////////////////////  
    public static void afterUndelete(){
        
    }
}