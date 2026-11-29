/* 
	Description: Test class for AccountTrigger (Apex Trigger)
*/
@isTest
public class AccountTriggerTest {
    @TestSetup
    public static void setUpData(){
        List<Account> accList = new List<Account>();
        Account acc = new Account(Name ='Salesforce from Test class', 
                                  Rating='Hot',
                                  Number_of_Location__c=2, 
                                  Sales_Rep__c= '005gL00000JWngzQAD',
                                  ownerId = '005gL00000Jr4wzQAB');
        accList.add(acc);
        Account acc2 = new Account(Name ='Salesforce from Test class', Rating='Hot');
        accList.add(acc2);
        Test.startTest();
        Database.insert(accList, false);
        Test.stopTest();

    }
	@isTest
    public static void handleBeforeInsertTest(){
		system.debug('test');
        Account acc3 = new Account(Name ='Salesforce from Test class', Rating='Hot');
        try{
            insert acc3;
        }catch(DmlException e){
            System.assertEquals('You cannot create a duplicate record', e.getDmlMessage(0));
        }
        

    }
   
    @isTest
    public static void handleBeforeUpdateTest(){
		List<Account> accountsList = [select id, Industry from Account where Name = 'Salesforce from Test class'];
        system.debug(accountsList);
        for(Account acc : accountsList){
			acc.Industry = 'Banking';
            acc.OwnerId = '005gL00000Jr4wzQAB';
            acc.Sales_Rep__c= '005gL00000LIP3tQAH';
             
        }
        
        Test.startTest();
        update accountsList;
        Test.stopTest();
    }
     
    @isTest
    public static void handleAfterDeleteTest(){
        List<Account> accountsList = [select id, Industry from Account where Name = 'Salesforce from Test class'];    
        Test.startTest();
        delete accountsList;
        Test.stopTest();
    }

    @isTest
    public static void handleAfterUnDeleteTest(){
        List<Account> accountsList = [select id, Industry from Account where Name = 'Salesforce from Test class'];  
        Account acc = accountsList.get(0);
        delete acc;
        try{
            undelete acc;
        }catch(DmlException e){
            System.assertEquals('You cannot create a duplicate record', e.getDmlMessage(0));
        }
        
        /*
        try{
            insert acc3;
        }catch(DmlException e){
            System.assertEquals('You cannot create a duplicate record', e.getDmlMessage(0));
        }
        List<Account> accList = new List<Account>();
        accList.add(acc);
        AccountTriggerHandler.afterUndelete(accList);     
		*/
    }

}