public class ContactTriggerDispatcher {
    public static void run(System.TriggerOperation opType){
        
        switch on opType{
            when BEFORE_INSERT{
                ContactTriggerHandler.beforeInsert(Trigger.new);
			} 
            when BEFORE_UPDATE{
				ContactTriggerHandler.beforeUpdate((Map<Id, Contact>) Trigger.NewMap, (Map<Id, Contact>) Trigger.OldMap);
            } 
            when AFTER_INSERT{
				ContactTriggerHandler.afterInsert((Map<Id, Contact>) Trigger.NewMap);
                //ContactManager.createUser(Trigger.New);
            }
            
            when AFTER_UPDATE{
                ContactTriggerHandler.afterUpdate((Map<Id, Contact>) Trigger.NewMap,(Map<Id, Contact>) Trigger.OldMap);
            }
            
            when AFTER_DELETE{
				ContactTriggerHandler.afterDelete((Map<Id, Contact>) Trigger.OldMap);
            }
            when AFTER_UNDELETE{
				ContactTriggerHandler.afterUndelete((Map<Id, Contact>) Trigger.NewMap);
            }
            when Else{
                system.debug('This is else part');
            }
		}
    }
}