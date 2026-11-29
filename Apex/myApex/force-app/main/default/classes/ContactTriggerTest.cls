@IsTest
public class ContactTriggerTest {
	
    @TestSetup
    public static void setupDate(){
        Account acc = TestUtility.prepareAccount('Salesforce', 'Education', 'Hot');
        insert acc;
        List<Contact> cons = new List<Contact>();
        for(integer i=0; i<2; i++){
            Contact con = TestUtility.prepareContact('last'+i, 'first'+1, 'ghr'+'@gmail.com', acc.Id);
            cons.add(con);
        }
        try{
        	Test.startTest();
        	insert cons;
        	Test.stopTest();             
        }catch(System.Exception err){
           system.debug(err);
        }

    }
    
    @isTest
    public static void t(){
        Account acc = [select id from Account where name like '%Salesforce%'];
        system.debug(acc);
    }
}