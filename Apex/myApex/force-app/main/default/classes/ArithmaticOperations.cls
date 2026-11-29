public class ArithmaticOperations {
    public string name;
    public static string secondName;
    public static integer salary;
    static string range;
    
    public ArithmaticOperations(){
        system.debug('Printing from constructor');
    }
    
    public ArithmaticOperations(string givenName, integer givenSalary){
        name = givenName;
        secondName = givenName;
        salary = givenSalary;
        
        system.debug('Age is '+secondName+' and salary is '+salary+ ' and name is '+name);
    }
    public void sum(integer num1, integer num2){
        system.debug(num1+num2);
    }
    
    public static void test(){
        //sum(1,3);
        //system.debug(name);
    }
}