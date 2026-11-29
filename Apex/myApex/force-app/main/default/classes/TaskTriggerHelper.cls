public class TaskTriggerHelper {
      ////////////////////////BEFORE INSERT METHODS////////////////////////////   
    
   ////////////////////////BEFORE UPDATE METHODS////////////////////////////
    
   ////////////////////////BEFORE DELETE METHODS////////////////////////////
    public static void beforeDeleteCheckUserProfile(Map<Id, Task> oldTaskMap){
        String profileName = [SELECT Name FROM Profile WHERE Id = :UserInfo.getProfileId()].Name;
        if(profileName != 'System Administrator'){
            for(Task t : oldTaskMap.values()){
                t.addError('Only System Administrators can delete tasks.');
            }
    	}
    }

   ////////////////////////AFTER INSERT METHODS////////////////////////////  

    
   ////////////////////////AFTER UPDATE METHODS////////////////////////////  
    
   ////////////////////////AFTER DELETE METHODS//////////////////////////// 
   
   ////////////////////////AFTER UNDELETE METHODS////////////////////////////  


}