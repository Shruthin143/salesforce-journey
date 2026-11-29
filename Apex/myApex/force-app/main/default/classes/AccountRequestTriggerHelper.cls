public class AccountRequestTriggerHelper {
    ////////////////////////BEFORE INSERT METHODS////////////////////////////   
    
   ////////////////////////BEFORE UPDATE METHODS////////////////////////////
    
   ////////////////////////BEFORE DELETE METHODS////////////////////////////
    

   ////////////////////////AFTER INSERT METHODS////////////////////////////  
    public static void afterInsertShareAccount(Map<Id, Account_Request__c> newAccReqMap){
        List<AccountShare> accShares = new List<AccountShare>();
        for(Account_Request__c accReq : newAccReqMap.values()){
            if(accReq.Account__c != null && accReq.User__c <> null){
                AccountShare accShare = new AccountShare();
                accShare.AccountId = accReq.Account__c;
                accShare.UserOrGroupId = accReq.User__c;
                accShare.AccountAccessLevel = accReq.Access_Level__c;
                accShare.RowCause = 'Manual';
                accShare.AccountAccessLevel = 'Read';                
                accShare.OpportunityAccessLevel = 'Edit';                
                accShare.CaseAccessLevel = 'Edit';                
                //accShare.ContactAccessLevel = 'ControlledByParent';                
                accShares.add(accShare);
            }
                         
        }
        insert accShares;  
    }
    
   ////////////////////////AFTER UPDATE METHODS////////////////////////////  
    
   ////////////////////////AFTER DELETE METHODS//////////////////////////// 
   
   ////////////////////////AFTER UNDELETE METHODS////////////////////////////  
}