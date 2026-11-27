public class AsyncContactManager implements System.queueable {
    private List<Contact> contactsList;
    public AsyncContactManager(List<Contact> contactsList){
		this.contactsList = contactsList;
    }
    public void execute(System.QueueableContext qc){
        Id jobId = qc?.getJobId();
		List<AsyncApexJob> jobDetails = [SELECT Id, CreatedDate,
                                            CreatedById, JobType, ApexClassId, ApexClass.Name,
                                            Status, JobItemsProcessed,
                                            TotalJobItems, NumberOfErrors, CompletedDate,
                                            MethodName, ExtendedStatus,
                                            ParentJobId, LastProcessed, LastProcessedOffset,
                                            CronTriggerId
                                            FROM AsyncApexJob
                                            WHERE Id =:jobId
                                          ];
        System.debug( JSON.serializePretty(jobDetails) );
        //System.debug(name);
        System.debug( JSON.serializePretty(this.contactsList) );       
        system.debug('Job Id is '+jobId);
        system.debug('from execute');
        processLogic();
    }
    
    public void processLogic(){
        system.debug('from processLogic method');
        system.debug(this.contactsList);
    }
}