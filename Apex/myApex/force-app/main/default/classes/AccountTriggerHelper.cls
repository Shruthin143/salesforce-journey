public class AccountTriggerHelper {
    
    ////////////////////////BEFORE INSERT METHODS////////////////////////////
    public static void beforeInsertIndustryFilling(List<Account> accounts){
        for(Account acc : accounts){            
            acc.industry = 'Education';  
        }	
    }
    public static void beforeInsertDuplicateCheck(List<Account> accounts){
        Map<string, string> nameRating = new Map<string, string>();
        set<string> names = new set<string>();
        set<string> rating = new set<string>();
        set<string> namesRatingSeen = new Set<string>();
        for(Account acc : accounts){
            if(!String.isBlank(acc.Name)) names.add(acc.name);
            if(!String.isBlank(acc.Rating)) rating.add(acc.rating);
        }
        for(Account acc : [select id, name, rating from Account where name IN :names AND rating IN :rating]){
            if(!String.isBlank(acc.Name) && !String.isBlank(acc.Rating)) nameRating.put(acc.name, acc.rating);
        }
        for(Account acc : accounts){
            if(acc.Name == null || acc.Rating == null) continue;
            string nameRate = acc.name+acc.rating;
            if(acc.rating == nameRating.get(acc.name) || namesRatingSeen.contains(nameRate)){
                acc.Name.addError('You cannot create a duplicate record');
            }else{
                namesRatingSeen.add(nameRate);
            }
        }
    }
    public static void beforeInsertUpdateSalesRep(List<Account> accounts){
        for(Account acc : accounts){
            if(acc.OwnerId != null){
                acc.Sales_Rep__c = acc.OwnerId;
            }
        }
    }
    
    
   ////////////////////////BEFORE UPDATE METHODS////////////////////////////
    public static void beforeUpdateBillingAdress(Map<Id, Account> accountsMap){
        for(Account acc : accountsMap.values()){            
            acc.BillingCountry = acc.ShippingCountry;            
        }
    }
    
    public static void beforeUpdateSalesRep(Map<Id, Account> newAccountsMap, Map<Id, Account> oldAccountsMap){
        for(Account acc : newAccountsMap.values()){
            if(acc.OwnerId != null && acc.Sales_Rep__c != oldAccountsMap.get(acc.Id).Sales_Rep__c){
                acc.Sales_Rep__c = acc.OwnerId;
            }
        }
    }
    
    public static void beforeUpdateDuplicateCheck(Map<Id, Account> newAccountsMap, Map<Id, Account> oldAccountsMap){
       // Map<Id, string> newNameRatingMap = new Map<Id, string>();
		Map<string, string> nameRatingMap = new Map<string, string>();    
        Map<string, Account> existingCombination = new Map<string, Account>();
        for(Account acc : newAccountsMap.values()){
            Account accOld = oldAccountsMap.get(acc.id);
            if(acc.name != accOld.name || acc.rating != accOld.rating ){
           //     newNameRatingMap.put(acc.Id, acc.name+acc.rating);
                nameRatingMap.put(acc.name, acc.rating);
            }
        }
        
        List<Account> existingRecords =[select id, name, rating from Account where name IN :nameRatingMap.keyset() AND rating IN :nameRatingMap.values()];
        for(Account acc : existingRecords){
			string nameRate = acc.name+acc.rating;
            existingCombination.put(nameRate, acc);
        }
        
        for(Account acc : newAccountsMap.values()){
            Account accOld = oldAccountsMap.get(acc.id);
            string newNameRate = acc.name+acc.Rating;
            if((acc.name != accOld.name || acc.rating != accOld.rating) && existingCombination.containsKey(newNameRate) && existingCombination.get(newNameRate).Id != acc.id ){
                acc.Name.addError('There already exists a record with this name and rating');
            }
        }
    }
    
   ////////////////////////BEFORE DELETE METHODS////////////////////////////
    

   ////////////////////////AFTER INSERT METHODS////////////////////////////  
    public static void afterInsertTaskCreation(Map<Id, Account> accountsMap){
        List<Task> taskList = new List<Task>();
        for(Account acc : accountsMap.values()){
            Task t = new Task();
            t.subject = 'Created from Apex Trigger';
            t.Status = 'Not Started';
            t.WhatId = acc.Id;
            
            taskList.add(t);
        }
        
        insert taskList;
    }
    
    public static void afterInsertActiveFieldUpdateOnConOpp(Map<Id, Account> newAccountsMap, Map<Id, Account> oldAccountsMap){
        //Updates Active field on Opportunity and Contact whenever there is change on parent Account Active field        
       // updateActiveFieldOnConOpp(newAccountsMap, oldAccountsMap);
    }
    
    public static void afterInsertCreateLocations(List<Account> accounts){
        List<Location__c> locationsToBeAdded = new List<Location__c>();
        for(Account acc : accounts){
            System.debug(LoggingLevel.ERROR,'Account Id=' + acc.Id +', Name=' + acc.Name +', Number=' + acc.NumberofLocations__c);
            system.debug('entered loop and number of locations is '+ acc.Number_of_Location__c);
            if(acc.Number_of_Location__c != null){
                for(integer i=1; i<= acc.Number_of_Location__c; i++){
                    Location__c loc = new Location__c();
                    loc.name = 'Location '+ i+': of '+acc.Name;
                    loc.Account__c = acc.Id;
                    locationsToBeAdded.add(loc);
                }
                
            }            
        }
        insert locationsToBeAdded;
    }
    
   ////////////////////////AFTER UPDATE METHODS////////////////////////////  
    public static void afterUpdateActiveFieldUpdateOnConOpp(Map<Id, Account> newAccountsMap, Map<Id, Account> oldAccountsMap){
        //Updates Active field on Opportunity and Contact whenever there is change on parent Account Active field        
        updateActiveFieldOnConOpp(newAccountsMap, oldAccountsMap);
    }
    
    public static void afterUpdateOppOwnerChange(Map<Id, Account> newUpdatedAccountsMap, Map<Id, Account> oldUpdatedAccountsMap){
        List<Account> newUpdatedAccounts = [select id, OwnerId, 
                                         (select id, AccountId, ownerId from Contacts ),
                                         (select id, AccountId, ownerId from Opportunities )
                                         from Account where Id IN: newUpdatedAccountsMap.keyset()];
        List<Opportunity> oppsList = new List<Opportunity>();
        List<Contact> consList = new List<Contact>();
        
        for(Account acc : newUpdatedAccounts){
            if(acc.contacts != null){
                for(Contact con : acc.Contacts){
                    if(acc.ownerId != oldUpdatedAccountsMap.get(acc.Id).ownerId ){
                        con.ownerId = acc.OwnerId;
                        consList.add(con);
                    }
            	}
            }
            if(acc.opportunities != null){
                for(Opportunity opp : acc.Opportunities){
                    if(acc.ownerId != oldUpdatedAccountsMap.get(acc.Id).ownerId ){
                        opp.ownerId = acc.OwnerId;
                        oppsList.add(opp);
                    }
            	}
            }
            
        }
        
        update consList;
        update oppsList;
    }
    
    public static void afterUpdateOwnershipPrivate(Map<Id, Account> newUpdatedAccountsMap, Map<Id, Account> oldUpdatedAccountsMap){
        List<Opportunity> oppsToUpdate = new List<Opportunity>();
        Set<Id> accIds = new Set<Id>();
        Map<Id, Opportunity> oppsMap = new Map<Id, Opportunity>([select id, stageName, createdDate 
                                                                 from Opportunity where AccountId IN : newUpdatedAccountsMap.keyset()]);
        for(Account acc : newUpdatedAccountsMap.values()){
            Account oldAcc = oldUpdatedAccountsMap.get(acc.Id);
            if(acc.Ownership != oldAcc.Ownership && acc.Ownership == 'Private'){
                accIds.add(acc.Id);
            }
        }
        if(!accIds.isEmpty()){
            for(Opportunity opp : [select id,AccountId, stageName, createdDate, closeDate from Opportunity where AccountId IN :accIds]){
                if(opp.stageName != 'Closed Won' && opp.CreatedDate.date() < Date.today().addDays(-30)){
                    opp.StageName = 'Closed Lost';
                    oppsToUpdate.add(opp);
                }
            }
        }
        
        update oppsToUpdate;
        
    }
   ////////////////////////AFTER DELETE METHODS////////////////////////////  
   ////////////////////////AFTER UNDELETE METHODS////////////////////////////  
   //
   //
   //
   ///////////////////////HELPER METHODS///////////////////////////////////
   public static void updateActiveFieldOnConOpp(Map<Id, Account> newAccountsMap, Map<Id, Account> oldAccountsMap){
        //Updates Active field on Opportunity and Contact whenever there is change on parent Account Active field
        Set<Id> accountIds = new Set<Id>();
        List<Contact> contactsToUpdate = new List<Contact>();
        List<Opportunity> oppsToUpdate = new List<Opportunity>();
        for(Account acc : newAccountsMap.values()){
            if(acc.id != null){ 
                if(acc.Active__c != oldAccountsMap?.get(acc.Id)?.Active__c){
                    accountIds.add(acc.Id);
                }
            }
        }
        List<Account> accConOppsList = [select id, Active__c, (select id, Active__c from Contacts), (select Id, Active__c from Opportunities)
                                       from Account where Id IN :accountIds];
        if(accConOppsList != null){
            for(Account acc : accConOppsList){
                for(Contact con : acc.Contacts){
                    con.active__c = acc.Active__c;
                    contactsToUpdate.add(con);
                }
                for(Opportunity opp : acc.Opportunities){
                    opp.active__c = acc.Active__c;
                    oppsToUpdate.add(opp);
                }
            }
        }
        update contactsToUpdate;
        update oppsToUpdate;           
        
    }


}