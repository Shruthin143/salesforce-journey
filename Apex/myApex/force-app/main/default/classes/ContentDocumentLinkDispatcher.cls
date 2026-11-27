public class ContentDocumentLinkDispatcher {
	public static void run(System.TriggerOperation opType){
        
        switch on opType{
            when BEFORE_INSERT{
                
			} 
            when BEFORE_UPDATE{

            } 
            when AFTER_INSERT{
				ContentDocumentLinkHandler.afterInsert((Map<Id, ContentDocumentLink>) Trigger.NewMap);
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