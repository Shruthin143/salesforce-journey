public class LeadTriggerHandler {
    public static void beforeInsert(List<Lead> newList){
        LeadTriggerHelper.beforeInsertDuplicateEmailCompany(newList);
        LeadTriggerHelper.beforeInsertFillMatchingAccount(newList);
    }
    
    public static void beforeUpdate(Map<id, Lead> newMap, Map<id, Lead> oldMap){
    }
    
    public static void afterInsert(Map<id, Lead> newMap){
        LeadTriggerHelper.sendEmailOnEmailOrPhoneBlank(newMap);
    }
    public static void afterUpdate(Map<id, Lead> newMap, Map<id, Lead> oldMap){
    }
    
    public static void beforeDelete(Map<id, Lead> oldMap){
    }    
    
    public static void afterDelete(Map<id, Lead> oldMap){
    }
    public static void afterUndelete(Map<id, Lead> newMap){
    }
}