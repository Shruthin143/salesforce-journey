public class TaskTriggerDispatcher {
	public static void run(System.TriggerOperation opType){
        
        switch on opType{
            when BEFORE_INSERT{
                
			} 
            when BEFORE_UPDATE{

            } 
            when AFTER_INSERT{

            }
            when AFTER_UPDATE{
        
            }
            when BEFORE_DELETE{
        		TaskTriggerHandler.beforeDelete((Map<Id, Task>) Trigger.OldMap); 
            }
            when AFTER_DELETE{
        
            }
            
            
            when AFTER_UNDELETE{
                
            }
            when Else{
                system.debug('This is else part');
            }
        }
    }
}