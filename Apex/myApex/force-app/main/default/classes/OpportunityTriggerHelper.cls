public class OpportunityTriggerHelper {
    ////////////////////////BEFORE INSERT METHODS////////////////////////////   
    public static void beforeInsertCalculateDicount(List<Opportunity> newOpps){
        for(Opportunity opp : newOpps){
            if(opp.Discount__c != null && opp.Amount !=null){
                opp.Discounted_Price__c = opp.Amount *(100-opp.Discount__c)/100;
            }
        }
    }
    
    public static void beforeInsertCheckAccountActive(List<Opportunity> newOpps){
        //This checks if the Parent Account is active, if not an error will be thrown. Opp can be added seperately with empty account
        Set<Id> accountIds = new Set<Id>();
        for(Opportunity opp : newOpps){
            if(opp.accountId != null){
                accountIds.add(opp.AccountId);
            }
        }
        Map<Id, Account> existingAccountsMap = new Map<Id, Account>([select id,Active__c  from Account where Id IN :accountIds]);
        for(Opportunity opp : newOpps){
            if(opp.accountId != null && existingAccountsMap.get(opp.AccountId).Active__c == 'No'){
                opp.Name.addError('The parent Account is not active, make sure the account is active');
            }
        }
    }
    
    public static void beforeInsertUpdateOppActive(List<Opportunity> newOpps){
        //This checks if the Parent Account is active, then any opportunity that is getting added under the account will have Active field to Yes.
        Set<Id> accountIds = new Set<Id>();
        for(Opportunity opp : newOpps){
            if(opp.accountId != null){
                accountIds.add(opp.AccountId);
            }
        }
        Map<Id, Account> existingAccountsMap = new Map<Id, Account>([select id,Active__c  from Account where Id IN :accountIds]);
        for(Opportunity opp : newOpps){
            if(opp.accountId != null && existingAccountsMap.get(opp.AccountId).Active__c == 'Yes'){
                opp.Active__c = 'Yes';
            }
        }
    }
    
     public static void beforeInsertUpdateOppAmount(List<Opportunity> newOpps){
        //This checks if Amount field is blank and sets to 1000 if it is blank before insert.
        for(Opportunity opp : newOpps){
            if(opp.Amount == null){
                opp.Amount = 1000;
            }
        }
    }
   ////////////////////////BEFORE UPDATE METHODS////////////////////////////
    public static void beforeUpdateStageAmountCheck(Map<Id, Opportunity> newOppsMap, Map<Id, Opportunity> oldOppsMap){
        //users will not be able to add amount when the Stage is 'Closed Won' and it should throw an error
        for(Opportunity opp : newOppsMap.values()){
            if(opp.StageName == 'Closed Won' && 
               (opp.Amount != oldOppsMap.get(opp.Id).Amount 
                || opp.AccountId <> oldOppsMap.get(opp.Id).AccountId)){
                opp.Amount.addError('You cannot add amount when it is at ClosedWon stage');
            }
        }
    }
   ////////////////////////BEFORE DELETE METHODS////////////////////////////
    

   ////////////////////////AFTER INSERT METHODS////////////////////////////  
    public static void afterInsertCreateTaskIfNoAccount(Map<Id, Opportunity> newOppsMap, Map<Id, Opportunity> oldOppsMap){
        List<Task> tasksToCreate = new List<Task>();
        
        for(Opportunity opp : newOppsMap.values()){
            if(opp.AccountId == null){
                Task t = new Task();
                t.subject = 'Opportunity is created without Account';
                t.description = 'Opportunity is created without Account, Please assign the Correct account to Opportunity';
                t.ActivityDate = Date.today().addDays(7);
                t.Status = 'Not Started';
                t.Priority = 'High';
                //t.whoId = opp.CreatedById;                
                t.whatId = opp.Id;

                
                tasksToCreate.add(t);
            }
        }
        insert tasksToCreate;
    }
    
    public static void afterInsertRollUpOpenClosedAmountstoAccount(Map<Id, Opportunity> newOppsMap){
        rollUpOpenClosedAmountstoAccountHelper(newOppsMap, null);
    }
    
    public static void afterInsertCreateProduct(Map<Id, Opportunity> newOppsMap){
        List<Product2> productsToInsert = new List<Product2>();
       	List<PricebookEntry> pbes = new List<PricebookEntry>();
        set<string> prodNames = new set<string>();
        for(Opportunity opp : newOppsMap.values()){
            if(!string.isBlank(opp.Product_Name__c) && opp.Create_Line_Items__c == True){
                Product2 prod = new Product2();
                prod.name = opp.Product_Name__c;
                prodNames.add(opp.Name);
                productsToInsert.add(prod);
            }
        }
        insert productsToInsert;
        for(Product2 prod : [Select id, name from Product2 where Name IN :prodNames]){
            PricebookEntry pbe = new PricebookEntry();
            pbe.Product2Id = prod.Id;
            pbe.IsActive = true;
            
            pbes.add(pbe);
        }
        insert pbes;
    }
    
    public static void afterInsertUpdateDateOnAccount(Map<Id, Opportunity> newOppsMap){
        accountMinMaxDateFieldUpdateHelper(newOppsMap);
    }
        
    
   ////////////////////////AFTER UPDATE METHODS////////////////////////////
    public static void afterUpdateRollUpOpenClosedAmountstoAccount(Map<Id, Opportunity> newOppsMap, Map<Id, Opportunity> oldOppsMap){
        rollUpOpenClosedAmountstoAccountHelper(newOppsMap, oldOppsMap);
    }
    
   ////////////////////////AFTER DELETE METHODS//////////////////////////// 
    public static void afterDeleteRollUpOpenClosedAmountstoAccount(Map<Id, Opportunity> oldOppsMap){
        rollUpOpenClosedAmountstoAccountHelper(oldOppsMap, null);
    }
    
    public static void afterDeleteCreateRecord(Map<Id, Opportunity> oldOppsMap){
        List<Deleted_Opportunity__c> deletedOppsToInsert = new List<Deleted_Opportunity__c>();
        for(Opportunity opp : oldOppsMap.values()){
            Deleted_Opportunity__c dOpp = new Deleted_Opportunity__c();
            dOpp.Opp_Id__c = opp.Id;
            dOpp.Opp_Name__c = opp.Name;
            dOpp.StageName__c = opp.StageName;
            dOpp.Opp_Amount__c = opp.Amount;
            dOpp.Opp_Account__c = opp.AccountId ?? '';
            deletedOppsToInsert.add(dOpp);
        }   
        
        insert deletedOppsToInsert;
    }
   ////////////////////////AFTER UNDELETE METHODS//////////////////////////// 
   public static void afterUnDeleteRollUpOpenClosedAmountstoAccount(Map<Id, Opportunity> newOppsMap){
        rollUpOpenClosedAmountstoAccountHelper(newOppsMap, null);
    }
    
    public static void afterDeleteRemoveDelOppRecord(Map<Id, Opportunity> newOppsMap){
        List<Deleted_Opportunity__c> recordsToDelete = new List<Deleted_Opportunity__c>();
        set<string> oppIds = new set<string>();
        for(Opportunity opp : newOppsMap.values()){
             oppIds.add((string)(opp.Id));           
        }
        
        Delete [select id, Opp_Id__c from Deleted_Opportunity__c where Opp_Id__c IN :oppIds];
    }
   //
   ////////////////////////HELPER METHODS//////////////////////////////////
    public static void rollUpOpenClosedAmountstoAccountHelper(Map<Id, Opportunity> newOppsMap, Map<Id, Opportunity> oldOppsMap){
        Set<Id> accountIds = new Set<Id>();
        List<Account> accountsToUpdateClosed = new List<Account>();        
        List<Account> accountsToUpdateOpened = new List<Account>();        

        if(OldOppsMap == null){
            for(Opportunity opp : newOppsMap.values()){
            if(opp.AccountId != null){
                accountIds.add(opp.AccountId);
                }            
                
            }
        }else{
            for(Opportunity opp : newOppsMap.values()){
                if((opp.AccountId != oldOppsMap.get(opp.Id).AccountId)
                  || opp.Amount != oldOppsMap.get(opp.Id).Amount
                  || opp.StageName != oldOppsMap.get(opp.Id).stageName){
                      
                          accountIds.add(opp.AccountId);
                          accountIds.add(oldOppsMap.get(opp.Id).AccountId);
                      
                   }
            }
        }      
        
        List<Opportunity> completeOpenOpps = [select id, Amount, AccountId from Opportunity 
                                              where AccountId IN :accountIds 
                                              AND stageName NOT IN ('Closed Won', 'Closed Lost')];
        List<Opportunity> completeClosedOpps = [select id, Amount, AccountId from Opportunity 
                                              where AccountId IN :accountIds 
                                              AND stageName IN ('Closed Won', 'Closed Lost')];
        
        AggregateResult[] aggResultClosed = [select AccountId, sum(Amount) totalSum 
                                             from opportunity where Id IN :completeClosedOpps
                                             Group by AccountId                                             
                                             ];
        AggregateResult[] aggResultOpened = [select AccountId, sum(Amount) totalSum  
                                             from opportunity where Id IN :completeOpenOpps 
                                             Group by AccountId];
        
        if(aggResultClosed.size() >0){
            for(AggregateResult ar : aggResultClosed){
                Account acc = new Account(Id =(Id)ar.get('AccountId'), Sum_of_Closed_Opps__c =(Decimal)ar.get('totalSum'));
                accountsToUpdateClosed.add(acc);
            }            
        }
        if(aggResultOpened.size() > 0){
            for(AggregateResult ar : aggResultOpened){
                Account acc = new Account(Id =(Id)ar.get('AccountId'), Sum_of_Open_Opps__c =(Decimal)ar.get('totalSum'));
                accountsToUpdateOpened.add(acc);
            }            
        }
        
        update accountsToUpdateClosed;
        update accountsToUpdateOpened;

    }
    
    public static void accountMinMaxDateFieldUpdateHelper(Map<Id, Opportunity> oppsMap){
        Set<Id> accountIds = new Set<Id>();
        List<Account> accsToUpdateMinDate = new List<Account>();
        List<Account> accsToUpdateMaxDate = new List<Account>();
        for(Opportunity opp : oppsMap.values()){
            if(opp.AccountId != null){
                accountIds.add(opp.AccountId);
            }
        }
        List<AggregateResult> aggResults = [select AccountId, MIN(createdDate) min from Opportunity where AccountId IN : accountIds group by AccountId];
        if(!aggResults.isEmpty()){
            for(AggregateResult agr : aggResults){
                datetime minDate = (Datetime)agr.get('min');
                Id accId = (Id)agr.get('AccountId');
                Account acc = new Account(Id = accId, Opp_Min_Date__c = minDate.date());
                accsToUpdateMinDate.add(acc);
            }
        }
        List<AggregateResult> aggResults2 = [select AccountId, Max(createdDate) max from Opportunity where AccountId IN : accountIds group by AccountId];
        if(!aggResults2.isEmpty()){
            for(AggregateResult agr : aggResults2){
                datetime maxDate = (Datetime)agr.get('max');
                Id accId = (Id)agr.get('AccountId');
                Account acc = new Account(Id = accId, Opp_Max_Date__c = maxDate.date());
                accsToUpdateMaxDate.add(acc);
            }
        }
        
        update accsToUpdateMinDate;
        update accsToUpdateMaxDate;
    }
}