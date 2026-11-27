public abstract class Product {
	public string name;
    public integer price;
    
    public Product(string name, integer price){
        this.name = name;
        this.price =price;
    }
    
    public abstract void calculateDiscount();
}