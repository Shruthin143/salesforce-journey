public abstract class Shape {
    
    public Decimal radius;
    public Decimal length;
    public Decimal breadth;
    
    public Shape(Decimal r, Decimal l, decimal b){
        this.radius = r;
        this.length = l;
        this.breadth = b;
    }
    public abstract Decimal calculateArea();
    

}