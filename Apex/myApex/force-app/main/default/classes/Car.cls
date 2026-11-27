public class Car extends Vehicle2{
	public integer numberOfDoors;
    
    public Car(string make, string model, string year, integer numDoors){
        super(make, model, year);
        this.numberOfDoors = numDoors;
    }
    
    public override void displayInfo(){
        system.debug('Make is '+super.make+ 'Model is '+super.model+ 'Year is '+super.year + 'Number of doors '+ this.numberOfDoors);
    }
}