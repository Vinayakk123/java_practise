
import java.util.*;
import java.util.stream.*;

class childeren {
    String name;
    String department;
    int marks;

    childeren(String name, String department, int marks) {
        this.name = name;
        this.department = department;
        this.marks = marks;
    }
}

public class practisesetStream{
    public static void main(String[] args) {

        List<childeren> students = Arrays.asList(
                new childeren("Mohid", "CSE", 85),
                new childeren("Rahul", "IT", 45),
                new childeren("Aman", "CSE", 90),
                new childeren("Karan", "IT", 65),
                new childeren("Rohit", "CSE", 35),
                new childeren("Priya", "IT", 95)
        );

        // 1. Names of all CSE students
        System.out.println("CSE Students: " +
                students.stream()
                        .filter(s -> s.department.equals("CSE"))
                        .map(s -> s.name)
                        .collect(Collectors.toList())
        );

        // 2. Count students scoring below 50
        System.out.println("Below 50: " +
                students.stream()
                        .filter(s -> s.marks < 50)
                        .count()
        );

        // 3. Names in uppercase, sorted A to Z
        System.out.println("Uppercase Names: " +
                students.stream()
                        .map(s -> s.name.toUpperCase())
                        .sorted()
                        .collect(Collectors.toList())
        );

        // 4. Lowest mark in the class
        System.out.println("Lowest Marks: " +
                students.stream()
                        .mapToInt(s -> s.marks)
                        .min()
        );

        // 5. Do all students have marks above 30?
        System.out.println("All above 30: " +
                students.stream()
                        .allMatch(s -> s.marks > 30)
        );

        // 6. Total marks of IT students only
        System.out.println("IT Total Marks: " +
                students.stream()
                        .filter(s -> s.department.equals("IT"))
                        .mapToInt(s -> s.marks)
                        .sum()
        );

        // 7. Second-highest scorer's name
        System.out.println("Second Highest: " +
                students.stream()
                        .sorted(Comparator.comparingInt(
                                (childeren s) -> s.marks).reversed())
                        .skip(1)
                        .findFirst()
                        .map(s -> s.name)
                        .orElse("Not Found")
        );
    }
}
