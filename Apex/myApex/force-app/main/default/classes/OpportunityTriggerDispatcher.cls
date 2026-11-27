public class OpportunityTriggerDispatcher {
	public static void run(System.TriggerOperation opType){
        
        switch on opType{
            when BEFORE_INSERT{
                OpportunityTriggerHandler.beforeInsertOperations(Trigger.New);
			} 
            when BEFORE_UPDATE{
				OpportunityTriggerHandler.beforeUpdateOperations((Map<id, Opportunity>)Trigger.newMap, (Map<id, Opportunity>)Trigger.oldMap);
            } 
            when AFTER_INSERT{
				OpportunityTriggerHandler.afterInsertOperations((Map<id, Opportunity>)Trigger.newMap, (Map<id, Opportunity>)Trigger.oldMap);
            }
            when AFTER_UPDATE{
        		OpportunityTriggerHandler.afterUpdateOperations((Map<id, Opportunity>)Trigger.newMap, (Map<id, Opportunity>)Trigger.oldMap);
            }
            when BEFORE_DELETE{
        
            }
            when AFTER_DELETE{
        		OpportunityTriggerHandler.afterDeleteOperations((Map<id, Opportunity>)Trigger.oldMap);
            }
            
            
            when AFTER_UNDELETE{
                OpportunityTriggerHandler.afterUnDeleteOperations((Map<id, Opportunity>)Trigger.newMap);
            }
            when Else{
                system.debug('This is else part');
            }
        }
    }
}