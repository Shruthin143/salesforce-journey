public class Electronics extends Product {
    public Electronics(string name, integer price){
        super(name, price);
    }
    
    public override void calculateDiscount(){
        system.debug('Model is '+ super.name+ 'Discount received is '+ super.price*0.1);
    }
}