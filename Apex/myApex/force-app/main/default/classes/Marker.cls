global virtual class Marker {
	
    protected string markerName;
    protected string color;
    
    public Marker(string markerName, string color){
        this.markerName = markerName;
        this.color = color;
    }
    
    protected void write(){
        system.debug('Marker is writing');
    }
    
    global virtual void writeNew(){
        //test
        ////test
        ////test
        ////test
        system.debug('Marker can be overridden and can dance');
    }
    
    global virtual void testM(){
        system.debug('this is a test method in parent class');
    }
}