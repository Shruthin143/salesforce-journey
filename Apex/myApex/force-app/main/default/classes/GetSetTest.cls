public class GetSetTest {
    
    string name;
    static integer age;
    public string color {get;private set;}
       
    public void setColor(string co){
        this.color = co;
    }
    
    public void setName(string name){
        this.name = name;
        setColor('white');
    }
    
    public string getName(){
        return this.name;
    }
    
    public static void setAge(integer age){
        GetSetTest.age = age;
    }
    
    public static integer getAge(){
        return GetSetTest.age;
    }

}