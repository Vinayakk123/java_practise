import java.util.*;
import java.util.function.*;
class students{
    String name ;
    int marks;
    String gender;

    students(String name , int marks , String gender ){
        this.name = name ;
        this.marks = marks ;
        this.gender = gender ;

    }
    @Override
    public String toString(){
        return name + " " + marks + " " + gender ;
    }

}
public class PractiseExercise {
    public static void main(String[] args){
        List<students> students = new ArrayList<>();
        students.add(new students("mohid", 90,"male"));
        students.add(new students( "shriyansh",  89,  "male"));

        students.add(new students("kamal ", 77 , "male"));
        students.add(new students("keshavi", 78, "female"));
        students.add(new students("aman" , 89, "male"));
        students.add(new students("ayan" , 87, "male"));


        System.out.println("All students");
        students.forEach(System.out::println);






    }
}
