trigger AccountRequestTrigger on Account_Request__c (before insert, before update, before delete, after insert, after update, after delete, after undelete) {    
    AccountRequestTriggerDispatcher.run(Trigger.operationType);
}