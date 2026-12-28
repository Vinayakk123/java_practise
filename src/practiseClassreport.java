
import java.util.*;
import java.util.stream.*;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;

class children {
    String name;
    String branch;
    int marks;

    children(String name, String branch, int marks) {
        this.name = name;
        this.branch = branch;
        this.marks = marks;
    }
}

public class practiseClassreport {
    public static void main(String[] args) {


        // 1. Create 10 students
        List<children> students = Arrays.asList(
                new children("Aman", "CSE", 85),
                new children("Rahul", "CSE", 35),
                new children("Priya", "IT", 90),
                new children("Neha", "IT", 75),
                new children("Mohit", "CSE", 100),
                new children("Karan", "AIML", 30),

                // 4 additional students
                new children("Riya", "AIML", 65),
                new children("Arjun", "CSE", 55),
                new children("Sneha", "IT", 100),
                new children("Vikas", "AIML", 45)
        );

        // 2. Print today's date
        LocalDate today = LocalDate.now();

        DateTimeFormatter formatter =
                DateTimeFormatter.ofPattern("dd-MM-yyyy");

        System.out.println("Result report - " +
                today.format(formatter));

        System.out.println("--------------------------------");

        // 3. Print all names in one comma-separated line
        String names = students.stream()
                .map(s -> s.name)
                .collect(Collectors.joining(", "));

        System.out.println("All Students: " + names);

        // 4. Count students in each branch
        Map<String, Long> branchCount = students.stream()
                .collect(Collectors.groupingBy(
                        s -> s.branch,
                        Collectors.counting()
                ));

        System.out.println("\nBranch-wise Student Count:");
        branchCount.forEach((branch, count) ->
                System.out.println(branch + " : " + count));

        // 5. Average marks per branch
        Map<String, Double> averageMarks = students.stream()
                .collect(Collectors.groupingBy(
                        s -> s.branch,
                        Collectors.averagingInt(s -> s.marks)
                ));

        System.out.println("\nAverage Marks per Branch:");
        averageMarks.forEach((branch, avg) ->
                System.out.printf("%s : %.1f%n", branch, avg));

        // 6. Separate Pass and Fail students
        List<children> pass = students.stream()
                .filter(s -> s.marks >= 40)
                .collect(Collectors.toList());

        List<children> fail = students.stream()
                .filter(s -> s.marks < 40)
                .collect(Collectors.toList());

        System.out.println("\nPass Students:");
        pass.forEach(s -> System.out.println(s.name));

        System.out.println("\nFail Students:");
        fail.forEach(s -> System.out.println(s.name));

        // 7. Find student who scored 100 using Optional
        Optional<children> topper = students.stream()
                .filter(s -> s.marks == 100)
                .findFirst();

        System.out.println("\nStudent Scoring 100:");

        System.out.println(
                topper.map(s -> s.name).orElse("None")
        );
        System.out.println("\n--------------------------------");
    }
}
