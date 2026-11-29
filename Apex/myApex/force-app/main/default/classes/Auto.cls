public class Auto implements Transport {

    public string transportType(){
        system.debug('Travelling in Auto');
        return 'auto rikshaw';
    }
    
    public integer kilometers(){
        system.debug('Travelled for 10 kms in Auto');
        return 10;
    }
 
}