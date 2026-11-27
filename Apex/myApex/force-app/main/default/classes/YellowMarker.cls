public class YellowMarker extends Marker{
    
    public YellowMarker(string name, string col){
        super(name, col);
	}
    
    public void features(){
        
        system.debug(super.markerName);
        system.debug(super.color);
        
        super.write();
    }
    
    public override void writeNew(){
        system.debug('Marker is dancing in the child class ');        
        super.writeNew();
    }
    
    

}