public class AsyncContactDomainUpdate implements System.queueable {
	private Set<Id> conIds;
    public AsyncContactDomainUpdate(Set<Id> idSet){
        this.conIds = idSet;
    }
    
    public void execute(System.QueueableContext qc){
        List<Contact> contactsList = [select id, email, Email_Domain__c from Contact where Id IN :conIds ];
        List<Contact> contactsToUpdate = new List<Contact>();
        for(Contact con : contactsList){
            if(!String.isBlank(con.email)){
                con.Email_Domain__c = con.email.split('@')[1];
				contactsToUpdate.add(con);
            }
        }
        
        update contactsToUpdate;
    }
}