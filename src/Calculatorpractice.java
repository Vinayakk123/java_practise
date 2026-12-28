
import java.util.Scanner;

class Calculator {

    void sum(int a, int b) {
        System.out.println("Addition: " + (a + b));
    }

    void sub(int a, int b) {
        System.out.println("Subtraction: " + (a - b));
    }

    void multiplication(int a, int b) {
        System.out.println("Multiplication: " + (a * b));
    }
}

public class Calculatorpractice {

    public static void main(String[] args) {

        // Creating object
        Calculator c = new Calculator();

        // Calling methods
        c.sum(4, 5);
        c.sub(4, 5);
        c.multiplication(4, 5);
        System.out.println("Enter two numbers for addition:");
    }
}