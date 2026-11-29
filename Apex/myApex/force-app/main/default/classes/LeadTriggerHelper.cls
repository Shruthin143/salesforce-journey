public class LeadTriggerHelper {
    ////////////////////////BEFORE INSERT METHODS////////////////////////////   
    public static void beforeInsertDuplicateEmailCompany(List<Lead> newLeads){
        set<string> emails = new set<string>();
        set<string> companies = new set<string>();
        set<string> existingKeys = new set<string>();
        set<string> currentBatchKeys = new set<string>();
        
        for(Lead ld : newLeads){
            if(!String.isBlank(ld.Email) && !String.isBlank(ld.Company)){
                emails.add(ld.Email);
                companies.add(ld.Company);
            }
        }
        
        List<Lead> existingLeads = [select id, email, company from Lead where email IN :emails and company IN :companies];
        if(existingLeads != null){
            for(Lead ld : existingLeads){
                string key = ld.Email +'|'+ ld.Company;
                existingKeys.add(key);
            }
        }
        
        for(Lead ld : newLeads){
            if(string.isBlank(ld.email) || string.isBlank(ld.Company)) continue;
            string key = ld.Email+'|'+ld.Company;
            if(existingKeys.contains(key)){
                ld.email.addError('A lead with this email and company is already existing');
            }
            
            if(currentBatchKeys.contains(key)){
                ld.Email.addError('There is an other lead with same email and company present in the current batch');
            }
            
            currentBatchKeys.add(key);
        }
    }
    
    public static void beforeInsertFillMatchingAccount(List<Lead> newLeads){
        Map<string, Id> accNameIds = new Map<string, Id>();
        Set<string> leadCompNames = new Set<string>();
        Set<String> existingAccNames = new Set<String>();
        List<Account> accNames;
        for(Lead ld : newLeads){
            if(!string.isBlank(ld.Company)){
                leadCompNames.add(ld.Company);
            }
        }
        system.debug('lead company names '+ leadCompNames);
        if(!leadCompNames.isEmpty()){
            accNames = [select id, Name from Account where Name IN :leadCompNames];
            system.debug('Accounts are '+accNames);
            if(!accNames.isEmpty()){
                for(Account acc : accNames){
                    accNameIds.put(acc.Name, acc.Id);
                }                
            }
		}
        for(Lead ld : newLeads){
            
            if(ld.Company == null) continue;
            system.debug('Lead name '+ld.name);
            system.debug('accNames keyset '+accNameIds);
            if(accNameIds.containsKey(ld.Company)){
                system.debug('last');
                ld.Matching_Account__c = accNameIds.get(ld.Company);
            }
        }
        
    }
    
   ////////////////////////BEFORE UPDATE METHODS////////////////////////////
    
   ////////////////////////BEFORE DELETE METHODS////////////////////////////
    

   ////////////////////////AFTER INSERT METHODS////////////////////////////  
    public static void sendEmailOnEmailOrPhoneBlank(Map<Id, Lead> newRecordsMap){
        List<Messaging.SingleEmailMessage> emails = new List<Messaging.SingleEmailMessage>();
        for(Lead ld : newRecordsMap.values()){            
            if(string.isBlank(ld.Email) || string.isBlank(ld.phone)){
                Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();
                email.setSubject('Important information is missing for '+ld.Name);
                email.setPlainTextBody('Hi Use, Email or Phone on Lead is missing');
                List<string> toAddress= new List<String>();
                toAddress.add(ld.OwnerId);
                email.setToAddresses(toAddress);
                email.setBccAddresses( new List<string>{'shruthin.tinku@gmail.com'} );
                emails.add(email);               
            }
        }
        List<Messaging.SendEmailResult> results = Messaging.sendEmail(emails);
        
        for(Messaging.SendEmailResult result : results){
            if(result.isSuccess()){
                system.debug('sent successfully');
            }else{
                system.debug('error from system side while sending email');
            }
        }
    }
    
   ////////////////////////AFTER UPDATE METHODS////////////////////////////  
    
   ////////////////////////AFTER DELETE METHODS//////////////////////////// 
   
   ////////////////////////AFTER UNDELETE METHODS////////////////////////////  
}