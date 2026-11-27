public virtual class Vehicle2 {
	public string make;
    public string model;
    public string year;
    
    public Vehicle2(string make, string model, string year){
        this.make = make;
        this.model = model;
        this.year = year;
}
    
    public virtual void displayInfo(){
        system.debug('Make is '+this.make+ 'Model is '+this.model+ 'Year is '+this.year);
    }
}