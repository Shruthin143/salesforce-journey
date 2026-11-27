public class Clothing extends Product {
    public Clothing(string name, integer price){
        super(name, price);
    }
    
    public override void calculateDiscount(){
        system.debug('Model is '+ super.name+ 'Discount received is '+ super.price*0.1);
    }
}