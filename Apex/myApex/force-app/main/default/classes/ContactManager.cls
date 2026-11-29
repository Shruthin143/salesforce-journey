public class ContactManager {
    public static void createUser(List<Contact> newRecords){
        Profile p = [select id from Profile where name like '%Minimum%' limit 1];
        List<User> userList = new List<User>();
        for(Contact con : newRecords){
            //prepare the user record    
            String orgId = UserInfo.getOrganizationId();  
            String dateString =   
            String.valueof(Datetime.now()).replace(' ','').replace(':','').replace('-','');  
            Integer randomInt = Integer.valueOf(math.rint(math.random()*1000000));  
            String uniqueName = orgId + dateString + randomInt;  
            User tempUser = new User(  
                FirstName = con.firstName,  
                LastName = con.lastName,  
                email = con.email,  
                Username = uniqueName + '@sfdc' + orgId + '.org',  
                EmailEncodingKey = 'ISO-8859-1',  
                Alias = uniqueName.substring(18, 23),  
                TimeZoneSidKey = 'America/Los_Angeles',  
                LocaleSidKey = 'en_US',  
                LanguageLocaleKey = 'en_US',  
                ProfileId = p.Id
            ); 
            userList.add(tempUser);
  
        }
        insert userList;
    }
}