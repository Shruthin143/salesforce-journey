public class StudentTriggerHelper {
    ////////////////////////BEFORE INSERT METHODS////////////////////////////   
    
   ////////////////////////BEFORE UPDATE METHODS////////////////////////////
    
   ////////////////////////BEFORE DELETE METHODS////////////////////////////
    

   ////////////////////////AFTER INSERT METHODS////////////////////////////  
    public static void afterInsertShareRecord(Map<Id, Student__c> newRecordsMap){
        Id profileId = [select id, Name from Profile where Name ='Standard User'].Id;
        List<User> usersList = [select id, Name from User where id =:profileId ];
        List<student__Share> sharesToInsert = new List<student__Share>();
        for(Student__c stu : newRecordsMap.values()){
            for(User us : usersList){
                Student__Share ss = new Student__Share();
                ss.parentId = stu.Id;
                ss.UserOrGroupId = us.Id;
                ss.AccessLevel = 'Edit';
                ss.RowCause = 'Manual';
                
                sharesToInsert.add(ss);
            }
            
        }
        insert sharesToInsert;
    }
    
   ////////////////////////AFTER UPDATE METHODS////////////////////////////  
    
   ////////////////////////AFTER DELETE METHODS//////////////////////////// 
   
   ////////////////////////AFTER UNDELETE METHODS////////////////////////////  
}