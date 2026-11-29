public class OpportunityTriggerHandler {
    ////////////////////////BEFORE INSERT METHODS////////////////////////////   
    public static void beforeInsertOperations(List<Opportunity> newOpps){
    OpportunityTriggerHelper.beforeInsertCalculateDicount(newOpps);
	OpportunityTriggerHelper.beforeInsertCheckAccountActive(newOpps);    
    OpportunityTriggerHelper.beforeInsertUpdateOppActive(newOpps); 
    OpportunityTriggerHelper.beforeInsertUpdateOppAmount(newOpps); 
    }
   ////////////////////////BEFORE UPDATE METHODS////////////////////////////
    public static void beforeUpdateOperations(Map<id, Opportunity> newMap, Map<id, Opportunity> oldMap){
    	OpportunityTriggerHelper.beforeUpdateStageAmountCheck(newMap,  oldMap);
        
    }
   ////////////////////////BEFORE DELETE METHODS////////////////////////////
    

   ////////////////////////AFTER INSERT METHODS////////////////////////////  
    public static void afterInsertOperations(Map<id, Opportunity> newMap, Map<id, Opportunity> oldMap){
		OpportunityTriggerHelper.afterInsertCreateTaskIfNoAccount(newMap, oldMap);        
        OpportunityTriggerHelper.afterInsertRollUpOpenClosedAmountstoAccount(newMap);
        OpportunityTriggerHelper.afterInsertCreateProduct(newMap);
        OpportunityTriggerHelper.afterInsertUpdateDateOnAccount(newMap);
    }
    
   ////////////////////////AFTER UPDATE METHODS////////////////////////////  
   public static void afterUpdateOperations(Map<id, Opportunity> newMap, Map<id, Opportunity> oldMap){
   		OpportunityTriggerHelper.afterUpdateRollUpOpenClosedAmountstoAccount(newMap,oldMap );
    }
    
   ////////////////////////AFTER DELETE METHODS//////////////////////////// 
   public static void afterDeleteOperations(Map<id, Opportunity> oldMap){
   		OpportunityTriggerHelper.afterDeleteRollUpOpenClosedAmountstoAccount(oldMap );
        OpportunityTriggerHelper.afterDeleteCreateRecord(oldMap);
    }
    
   ////////////////////////AFTER UNDELETE METHODS////////////////////////////  
   public static void afterUnDeleteOperations(Map<id, Opportunity> newMap){
   		OpportunityTriggerHelper.afterDeleteRollUpOpenClosedAmountstoAccount(newMap );
        OpportunityTriggerHelper.afterDeleteRemoveDelOppRecord(newMap );
    }
}