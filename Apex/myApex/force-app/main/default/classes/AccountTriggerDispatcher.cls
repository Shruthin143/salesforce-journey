public class AccountTriggerDispatcher{
    
    public static void run(System.TriggerOperation opType){
        
        switch on opType{
            when BEFORE_INSERT{
            	AccountTriggerHandler.beforeInsert(Trigger.New);
			} 
            when BEFORE_UPDATE{
            	AccountTriggerHandler.beforeUpdate((Map<id, Account>) Trigger.NewMap, (Map<id, Account>) Trigger.OldMap);
			} 
            when AFTER_INSERT{
            	AccountTriggerHandler.afterInsert((Map<id, Account>) Trigger.NewMap, (Map<id, Account>) Trigger.OldMap, Trigger.New);

			}
            when AFTER_UPDATE{
            	AccountTriggerHandler.afterUpdate((Map<id, Account>) Trigger.NewMap, (Map<id, Account>) Trigger.OldMap);
			}            
            when AFTER_UNDELETE{
            	AccountTriggerHandler.afterUndelete(Trigger.New);                
            }
            when Else{
                system.debug('This is else part');
            }
		}
    }
}