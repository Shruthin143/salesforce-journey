public class AccountRequestTriggerHandler {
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
    public static void afterInsert(Map<Id, Account_Request__c> newAccReqMap){
        AccountRequestTriggerHelper.afterInsertShareAccount(newAccReqMap);
        
    }
    
   ////////////////////////AFTER UPDATE METHODS////////////////////////////  
    public static void afterUpdate(){
        
    }    
   ////////////////////////AFTER DELETE METHODS//////////////////////////// 
    public static void afterDelete(){
        
    }   
   ////////////////////////AFTER UNDELETE METHODS////////////////////////////  
    public static void afterUndelete(){
        
    }
}