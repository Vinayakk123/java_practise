import java.util.ArrayList;
import java.util.List;
import java.util.Scanner;

class Student {
    private final String name;
    private final int marks;

    public Student(String name, int marks) {
        this.name = name;
        this.marks = marks;
    }

    public String getName() {
        return name;
    }

    public int getMarks() {
        return marks;
    }
}

public class StreamPractise {
    public static void main(String[] args) {
        try (Scanner scanner = new Scanner(System.in)) {
            System.out.print("Enter number of students: ");
            int numberOfStudents = scanner.nextInt();

            List<Student> students = new ArrayList<>();

            for (int i = 1; i <= numberOfStudents; i++) {
                System.out.print("Enter student " + i + " name: ");
                String name = scanner.next();

                System.out.print("Enter student " + i + " marks: ");
                int marks = scanner.nextInt();

                students.add(new Student(name, marks));
            }

            List<Student> studentsAbove77 = students.stream()
                    .filter(student -> student.getMarks() > 77)
                    .collect(ArrayList::new, ArrayList::add, ArrayList::addAll);

            System.out.println("\nUsing Java Streams");
            System.out.println("Students scoring above 77:");

            studentsAbove77.forEach(student ->
                    System.out.println(student.getName() + " : " + student.getMarks())
            );
        }
    }
}