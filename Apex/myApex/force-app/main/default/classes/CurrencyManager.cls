public class CurrencyManager {

    public string name;
    public CurrencyManager(){        
        system.debug('Executing the Constructor block and name is '+name);
    }    
    
    {
        name = 'shr';
        system.debug('Executing the instance block');
    }
    
    static{
        system.debug('Executing the static block');
    }


}