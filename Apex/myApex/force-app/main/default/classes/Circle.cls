public class Circle extends Shape {
    
    public Circle(decimal rad,decimal len, decimal bre){
        super(rad, len, bre);
    }
	
    public override Decimal calculateArea(){
        system.debug('This is through abstraction');
        return 3.14 * super.radius * super.radius;
    }
}