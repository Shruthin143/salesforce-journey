public class AbstractDiscount {
    
    public static void init(){
        List<Product> products = new List<Product>();
        
        Product elec = new Electronics('TV', 1000);
        Product cloth = new Clothing('Cotton', 2000);
        
        products.add(elec);
        products.add(cloth);
        
        for(Product prod : products){
            prod.calculateDiscount();
        }
    }

}