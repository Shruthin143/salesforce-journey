public class LeadTriggerDispatcher {
	public static void run(System.TriggerOperation opType){
        
        switch on opType{
            when BEFORE_INSERT{
                LeadTriggerHandler.beforeInsert(Trigger.new);
			} 
            when BEFORE_UPDATE{

            } 
            when AFTER_INSERT{
				LeadTriggerHandler.afterInsert((Map<id, Lead>)Trigger.newMap);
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