interface  add{
    void sum(int a ,int b);
}
public class Lambdafunc {
    public static void main(String[] args){
        add obj= (a,b)->{

            System.out.println("the sum of both "+ a+" and " +b+ " is :"+ (a+b));

        };
        obj.sum(1,2);
    }
}
