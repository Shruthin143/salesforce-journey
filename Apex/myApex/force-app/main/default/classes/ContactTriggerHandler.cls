public class ContactTriggerHandler {
    public static void beforeInsert(List<Contact> contactsToInsert){
        ContactTriggerHelper.beforeInsertCopyMailingAddress(contactsToInsert);
		//ContactTriggerHelper.beforeInsertDuplicateEmailCheck(contactsToInsert);     
        ContactTriggerHelper.beforeInsertDuplicateNameEmailCheck(contactsToInsert); 
    }
    
    public static void beforeUpdate(Map<id, contact> newMap, Map<id, contact> oldMap){
        //ContactTriggerHelper.beforeUpdateDuplicateEmailCheck(newMap, oldMap);
        ContactTriggerHelper.beforeUpdateFaxUpdate(newMap, oldMap);
    }
    
    public static void afterInsert(Map<id, contact> newMap){
        ContactTriggerHelper.afterInsertCountRelatedContacts(newMap);
        ContactTriggerHelper.afterInsertUpdateAccInfoOnOpp(newMap);
        ContactTriggerHelper.afterInsertUpdatePrimaryContactOnAccount(newMap);
        ContactTriggerHelper.afterInsertUpdateGenderCountOnAccount(newMap);
        ContactTriggerHelper.afterInsertUpdateDomainUsingQueueable(newMap);
    }
    public static void afterUpdate(Map<id, contact> newMap, Map<id, contact> oldMap){
        ContactTriggerHelper.afterUpdateCountRelatedContacts(newMap, oldMap);
    }
    public static void afterDelete(Map<id, contact> oldMap){
		 ContactTriggerHelper.afterDeleteCountRelatedContacts(oldMap);       
    }
    public static void afterUndelete(Map<id, contact> newMap){
		 ContactTriggerHelper.afterUndeleteCountRelatedContacts(newMap);       
    }
    
}