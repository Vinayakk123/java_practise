import java.time.Period;
import java.util.Date;
import java.time.LocalDate;
import java.time.LocalTime;
public class Optionalclass {
    public static void main(String[] args){
        String name = null;



       Date d = new Date();
       System.out.println("Using Date" + d );

       //using localDate old api
        LocalDate localDate = LocalDate.now();
        System.out.println("Using LocalDate: " +localDate);

        LocalTime localTime = LocalTime.now();
        System.out.println("Using LocalTime: " +localTime);

        Period period = Period.of(2026,12,26);
        System.out.println("using period :"+ period);





    }
}
