@isTest
public class TestUtility {
    public static Account prepareAccount(string name, string industry, string rating){
        Account acc = new Account(Name = name, Industry = industry, Rating = rating);
        return acc;
    }
    public static Contact prepareContact(string lastName, string firstName, string email, string accountId){
        Contact con = new Contact(FirstName = firstName, LastName = lastName, Email=email, AccountId = accountId);
        return con;
    }    
    
}