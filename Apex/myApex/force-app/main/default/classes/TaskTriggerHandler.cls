public class TaskTriggerHandler {
    ////////////////////////BEFORE INSERT METHODS////////////////////////////   
    public static void beforeInsert(){
        
    }
   ////////////////////////BEFORE UPDATE METHODS////////////////////////////
    public static void beforeUpdate(){
        
    }    
   ////////////////////////BEFORE DELETE METHODS////////////////////////////
    public static void beforeDelete(Map<Id, Task> oldTaskMap){
        TaskTriggerHelper.beforeDeleteCheckUserProfile(oldTaskMap);
    }    

   ////////////////////////AFTER INSERT METHODS////////////////////////////  
    public static void afterInsert(){
        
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