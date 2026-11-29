public class AccountTriggerHandler {
    
    public static void beforeInsert(List<Account> accounts){
        AccountTriggerHelper.beforeInsertIndustryFilling(accounts);
        AccountTriggerHelper.beforeInsertDuplicateCheck(accounts);
        AccountTriggerHelper.beforeInsertUpdateSalesRep(accounts);
    }
    
    public static void beforeUpdate(Map<Id, Account> newAccountsMap, Map<Id, Account> oldAccountsMap){
        AccountTriggerHelper.beforeUpdateBillingAdress(newAccountsMap);
        AccountTriggerHelper.beforeUpdateDuplicateCheck(newAccountsMap,oldAccountsMap);
        AccountTriggerHelper.beforeUpdateSalesRep(newAccountsMap,oldAccountsMap);
    }
    
    public static void afterInsert(Map<Id, Account> newAccountsMap, Map<Id, Account> oldAccountsMap, List<Account> newAccounts ){        
        AccountTriggerHelper.afterInsertTaskCreation(newAccountsMap);
		AccountTriggerHelper.afterInsertActiveFieldUpdateOnConOpp(newAccountsMap, oldAccountsMap);
		AccountTriggerHelper.afterInsertCreateLocations(newAccounts);        
    }
    public static void afterUpdate(Map<Id, Account> newAccountsMap, Map<Id, Account> oldAccountsMap ){        
		AccountTriggerHelper.afterUpdateActiveFieldUpdateOnConOpp(newAccountsMap, oldAccountsMap);       
        AccountTriggerHelper.afterUpdateOppOwnerChange(newAccountsMap, oldAccountsMap);
        AccountTriggerHelper.afterUpdateOwnershipPrivate(newAccountsMap, oldAccountsMap);

    }    
    
    public static void afterUndelete(List<Account> accounts){
        AccountTriggerHelper.beforeInsertDuplicateCheck(accounts);
    }
}