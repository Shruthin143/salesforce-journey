public class AccountBatchClass implements Database.Batchable<sObject>, Database.stateful{
    public integer batchesProcessed =0;
    public Database.QueryLocator start(Database.BatchableContext bContext){
        return Database.getQueryLocator([select id, name, email, title from Lead Limit 10]);
    }
	
    public void execute(Database.BatchableContext bContext, List<Lead> leadRecords){
        batchesProcessed++;
        system.debug(batchesProcessed + ' processed');
        for(Lead ld : leadRecords){
            system.debug(ld);
        }
    }
    
    public void finish(Database.BatchableContext bContext){
        
    }
}