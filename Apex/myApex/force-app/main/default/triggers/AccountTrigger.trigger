/*
	Test Class Name - AccountTriggerTest
*/
trigger AccountTrigger on Account (before insert, before update, before delete, after insert, after update, after delete, after undelete) {    
    AccountTriggerDispatcher.run(Trigger.operationType);
    //system.debug(Trigger.operationType);
}