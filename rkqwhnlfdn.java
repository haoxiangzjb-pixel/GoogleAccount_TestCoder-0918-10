import static org.junit.jupiter.api.Assertions.assertEquals;
import org.junit.jupiter.api.Test;

// Calculator class to be tested
class Calculator {
    public int add(int a, int b) {
        return a + b;
    }
}

public class rkqwhnlfdn {
    
    @Test
    public void testAddMethod() {
        Calculator calculator = new Calculator();
        
        // Test positive numbers
        assertEquals(5, calculator.add(2, 3));
        
        // Test negative numbers
        assertEquals(-1, calculator.add(-2, 1));
        
        // Test zero
        assertEquals(0, calculator.add(0, 0));
        assertEquals(5, calculator.add(5, 0));
        assertEquals(-3, calculator.add(0, -3));
        
        // Test large numbers
        assertEquals(200, calculator.add(100, 100));
    }
}