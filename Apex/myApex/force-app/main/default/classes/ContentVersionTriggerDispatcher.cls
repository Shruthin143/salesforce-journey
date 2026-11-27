public class ContentVersionTriggerDispatcher {
	public static void run(System.TriggerOperation opType){
        
        switch on opType{
            when BEFORE_INSERT{
                
			} 
            when BEFORE_UPDATE{

            } 
            when AFTER_INSERT{
                system.debug('after insert');
				ContentVersionTriggerHandler.afterInsert((Map<Id, ContentVersion>) Trigger.newMap);
            }
            when AFTER_UPDATE{
        
            }
            when BEFORE_DELETE{
        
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