public class ContactTriggerHelper {
	////////////////////////BEFORE INSERT METHODS////////////////////////////       
    public static void beforeInsertCopyMailingAddress(List<Contact> contactsToInsert){
        Set<Id> conAccountIds = new Set<Id>();
                Map<Id, Account> accountsMap;
                for(Contact con : contactsToInsert){
                    if(con.AccountId != null){
                        conAccountIds.add(con.AccountId);
                    }            
                }
                accountsMap= new Map<Id, Account>([select id, Name, BillingCountry from Account where Id IN :conAccountIds]);
                for(Contact con : contactsToInsert){
                    if(con.AccountId != null && accountsMap.containsKey(con.AccountId) && (accountsMap.get(con.AccountId).BillingCountry) != null){                
                            con.MailingCountry = accountsMap.get(con.AccountId).BillingCountry;                
                    }
                }        
    }	 
    public static void beforeInsertDuplicateEmailCheck(List<Contact> contactsToInsert){
        Set<string> newEmailSet = new Set<string>();
        Set<string> existingEmailSet = new Set<string>();
        Set<string> seenEmails = new Set<String>();
        for(Contact con : contactsToInsert){
            if(!string.isBlank(con.Email)) newEmailSet.add(con.Email);
        }
        for(Contact con : [select id, email from Contact where email IN :newEmailSet]){
            existingEmailSet.add(con.Email);
        }
        for(Contact con : contactsToInsert){
            if(existingEmailSet.contains(con.Email) || seenEmails.contains(con.Email)){
                con.Email.addError('This email already exists on other Contact');
            }
            else{
                seenEmails.add(con.email);
            }
        }
    }
    public static void beforeInsertDuplicateNameEmailCheck(List<Contact> newContacts){
        Set<String> lastNames = new Set<String>();
        Set<String> emails = new Set<String>();
    
        for(Contact con : newContacts){
            if(!String.isBlank(con.lastName) && !String.isBlank(con.Email)){
                lastNames.add(con.lastName);
                emails.add(con.Email);
            }
        }
    
        Set<String> existingKeys = new Set<String>();
    
        for(Contact con : [SELECT Id, lastName, Email FROM Contact WHERE Name IN :lastNames AND Email IN :emails]){
            existingKeys.add(con.lastName.toLowerCase() +'|' +con.Email.toLowerCase());
        }
    
        Set<String> batchKeys = new Set<String>();
    
        for(Contact con : newContacts){
    
            if(String.isBlank(con.lastName) ||String.isBlank(con.Email))
            {
                continue;
            }
    
            String key = con.lastName.toLowerCase() +'|' + con.Email.toLowerCase();
    
            // already exists in Salesforce
            if(existingKeys.contains(key)){
                con.Email.addError('A Contact with the same Name and Email already exists.');
                continue;
            }
    
            // duplicate within Trigger.new
            if(batchKeys.contains(key)){
                con.Email.addError('Duplicate Name and Email found in this operation.');
                continue;
            }
    
            batchKeys.add(key);
        }
    }
    public static void beforeUpdateFaxUpdate(Map<Id, Contact> newContactsMap, Map<Id, Contact> oldContactsMap){
        for(Contact con : newContactsMap.values()){
            if(con.phone != null && oldContactsMap.get(con.Id).phone != con.phone){
                con.fax = con.phone;
		}
        }
    }
    
   ////////////////////////BEFORE DELETE METHODS////////////////////////////
    

   ////////////////////////AFTER INSERT METHODS////////////////////////////  
    public static void afterInsertCountRelatedContacts(Map<Id, Contact> newContactsMap){
        accountContactsHelper(newContactsMap, null);                  
    }
    public static void afterInsertUpdateAccInfoOnOpp(Map<Id, Contact> newContactsMap){
        Set<Id> accountIds = new Set<Id>();
        Map<Id, contact> contactsMap = new Map<Id, Contact>();
        List<Opportunity> oppsToUpdate = new List<Opportunity>();
        for(Contact con : newContactsMap.values()){
            if(con.AccountId != null){
                accountIds.add(con.AccountId);
                contactsMap.put(con.AccountId, con);
            }
        }
        Map<Id, Account> accountsInformation = new Map<Id, Account>([select id, name, industry, rating, phone from Account where Id IN :accountIds]);
        for(Opportunity opp : [select id, accountId, Account_Name__c, Account_Industry__c, Account_Rating__c, Account_Phone__c from Opportunity
                              	Where accountId IN : accountIds]){
              Account acc = accountsInformation.get(opp.AccountId);                      
              if(acc.Name !=null || acc.Industry != null || acc.Rating != null || acc.Phone != null){
                    opp.Account_Name__c = accountsInformation.get(opp.accountId).Name; 
                  opp.Account_Industry__c = accountsInformation.get(opp.accountId).Industry;
                  opp.Account_Rating__c = accountsInformation.get(opp.accountId).Rating;
                  opp.Account_Phone__c = accountsInformation.get(opp.accountId).Phone;
                  
                  oppsToUpdate.add(opp);
             }
        }
        
        update oppsToUpdate;
        
    }
    public static void afterInsertUpdatePrimaryContactOnAccount(Map<Id, Contact> newContactsMap){
        List<Account> accsToUpdate = new List<Account>();
        set<Id> accIds = new Set<Id>();
        for(Contact con : newContactsMap.values()){
            if(con.AccountId != null) accIds.add(con.AccountId);
        }
        Map<Id, Account> accs =new Map<Id, Account>([select id, Primary_Contact__c from Account where Id IN : accIds]);
        for(Contact con : newContactsMap.values()){
            if(con.AccountId != null){
                Account acc = accs.get(con.AccountId);
                acc.Primary_Contact__c = con.Id;
                accsToUpdate.add(acc);
            }
        }
        
        update accsToUpdate;
        
    }
    public static void afterInsertUpdateGenderCountOnAccount(Map<Id, Contact> newContactsMap){
        Set<Id> accIds = new Set<Id>();
        List<Account> accsToUpdateMale = new List<Account>();
        List<Account> accsToUpdateFemale = new List<Account>();
        for(Contact con : newContactsMap.values()){
            if(con.AccountId != null && con.Gender__c !=null) accIds.add(con.AccountId);
        }
        List<AggregateResult> aggResult = [select gender__c, count(Id) total, AccountId  
                                           from Contact where AccountId IN: accIds group by AccountId,gender__c];
        Map<Id, Account> accMap = new Map<Id, Account>([select id from Account where Id IN :accIds]);
        for(AggregateResult agr : aggResult){
            string gender = (string) agr.get('gender__c');
            Id accId = (Id)agr.get('AccountId');
            integer total = (integer) agr.get('total');
            
            Account acc = accMap.get(accId);
            if(gender == 'Male') {
                acc.Total_Male_Contacts__c = total;
                accsToUpdateMale.add(acc);
            }
            if(gender == 'Female') {
                acc.Total_Female_Contacts__c = total;
                accsToUpdateFemale.add(acc);
            }

        }
        update accsToUpdateMale;
        update accsToUpdateFemale;
    }
    public static void afterInsertUpdateDomainUsingQueueable(Map<Id, Contact> newContactsMap){
        AsyncContactDomainUpdate manager = new AsyncContactDomainUpdate(newContactsMap.keySet());
        Id jobId = system.enqueueJob(manager);
    }
    
   ////////////////////////AFTER UPDATE METHODS////////////////////////////  
       public static void afterUpdateCountRelatedContacts(Map<Id, Contact> newContactsMap, Map<Id, Contact> oldContactsMap){			
        	accountContactsHelper(newContactsMap, oldContactsMap);        
    } 
   ////////////////////////AFTER DELETE METHODS//////////////////////////// 
       public static void afterDeleteCountRelatedContacts(Map<Id, Contact> oldContactsMap){
        accountContactsHelper(null, oldContactsMap);
    }
   ////////////////////////AFTER UNDELETE METHODS////////////////////////////  
    public static void afterUndeleteCountRelatedContacts(Map<Id, Contact> newContactsMap){
        accountContactsHelper(newContactsMap, null);
    }
   //
   ////////////////////////HELPER METHODS ///////////////////////////////////
    public static void accountContactsHelper(Map<Id, Contact> newContactsMap, Map<Id, Contact> oldContactsMap){
        Map<Id, Integer> accContacts = new Map<Id, Integer>();
        List<Account> accountsToUpdate = new List<Account>();
        set<Id> accIds = new set<Id>();
        if(oldContactsMap != null && newContactsMap !=null){
            for(Contact con : newContactsMap.values()){  
            Contact oldCon = oldContactsMap.containsKey(con.id) ? oldContactsMap.get(con.id) : null;
                if(con.accountId != oldCon.accountId){
                    if(!string.isBlank(con.AccountId)) accIds.add(con.AccountId);
                    if(!string.isBlank(oldCon.AccountId)) accIds.add(oldCon.AccountId);
                   //system.debug('this is executing');
                }            
        	}
        }
        
        if(newContactsMap != null){
            for(Contact con : newContactsMap.values()){
            if(!string.isBlank(con.AccountId)){
                accIds.add(con.AccountId);
            }
       	 }
        }

        if(oldContactsMap != null){
             for(Contact con : oldContactsMap.values()){
                if(!string.isBlank(con.AccountId)){
                    accIds.add(con.AccountId);
                }
            }              
        }
 
           
        AggregateResult[] aggResult = [select AccountId, count(Id) contactCount from Contact Group by AccountId Having AccountId IN :accIds  ];
        if(aggResult.size() >0){
            for(AggregateResult ar : aggResult){
            Id accountId = (Id) ar.get('AccountId');
            Integer countContacts = (Integer) ar.get('contactCount');
            
            accContacts.put(accountId, countContacts);
        	}
        }
        
        if(accContacts.size() > 0){
            for(Account acc : [select id, Number_of_Contacts__c from Account where Id IN :accContacts.keySet()]){
                acc.Number_of_Contacts__c = accContacts.get(acc.id);
                accountsToUpdate.add(acc);
                accIds.remove(acc.Id);
            }
        }
        if(accIds.size() > 0){
            for(Id recordId : accIds){
                Account acc = new Account(Id = recordId, Number_of_Contacts__c=0 );
                accountsToUpdate.add(acc);
            }
        }
        update accountsToUpdate;
    }

}