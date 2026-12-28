
@FunctionalInterface
interface Hello {
    void sayHello();
}

interface Welcome {
    void sayWelcome(String name);
}
interface Mul{
    void multiply(int a ,int b );
}

public class lambdafunction2 {
    public static void main(String[] args) {

        Welcome w = (String name) -> {
            System.out.println("Welcome " + name + "!");
        };

        w.sayWelcome("Mohid");

        Mul m = (int a, int b)->{
            System.out.println("multiplication of " + a + " and " + b + " is :" + (a*b));
        };
        m.multiply(45 ,34);

    }
}
