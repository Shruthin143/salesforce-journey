public class SOQLDemo {
    	
    public static void query(string industry){
        List<Account> accList = [select id, Name from Account where Industry =: industry];
        system.debug(accList);
    }
    
    public static void aggregate(){
        List<AggregateResult> ag = [select count(Id) recs, sum(Amount) total from Opportunity group by AccountId];
        system.debug(ag);
        for(AggregateResult a : ag){
            system.debug('Total records are '+ a.get('recs'));
            system.debug('Total amount is '+a.get('total'));
        }
    }
    
    public static void searchRecords(string word){
        string wordRefined = '%'+word+'%';
        system.debug([select name from Account where name Like :wordRefined]);
    }

}