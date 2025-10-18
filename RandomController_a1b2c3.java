import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@RestController
@SpringBootApplication
public class RandomController_a1b2c3 {

    @GetMapping("/hello")
    public String sayHello() {
        return "Hello from Spring Boot REST controller!";
    }
    
    @GetMapping("/info")
    public String getInfo() {
        return "This is a sample Spring Boot application with a REST endpoint.";
    }

    public static void main(String[] args) {
        SpringApplication.run(RandomController_a1b2c3.class, args);
    }
}