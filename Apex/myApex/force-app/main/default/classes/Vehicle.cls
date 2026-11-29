public class Vehicle {
    String makeYear;
    Decimal minimumPrice;
    String modelName;
    public static String companyName;
    public static Vehicle getInstance() {
        return new Vehicle();
    }
    public Vehicle() {
        System.debug('Constructor is Executed!');
        // SOQL Query is Allowed
        // DML - Not Allowed/ Not Recommended
    }
    public void Vehicle() {
        System.debug('Method is Executed!');
    }
    public void printName() {}
}