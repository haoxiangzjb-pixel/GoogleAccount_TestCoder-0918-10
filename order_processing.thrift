namespace java com.example.order
namespace py order_service

// Enum for order status
enum OrderStatus {
    PENDING = 1,
    CONFIRMED = 2,
    PROCESSING = 3,
    SHIPPED = 4,
    DELIVERED = 5,
    CANCELLED = 6
}

// Struct for order items
struct OrderItem {
    1: i32 productId,
    2: string productName,
    3: i32 quantity,
    4: double price
}

// Struct for customer information
struct Customer {
    1: i64 customerId,
    2: string name,
    3: string email,
    4: string address
}

// Struct for order
struct Order {
    1: i64 orderId,
    2: Customer customer,
    3: list<OrderItem> items,
    4: double totalAmount,
    5: OrderStatus status,
    6: string createdAt,
    7: string updatedAt
}

// Exception for order-related errors
exception OrderException {
    1: string message,
    2: i32 errorCode
}

// Main service definition
service OrderService {
    // Create a new order
    i64 createOrder(1: Customer customer, 2: list<OrderItem> items) throws (1: OrderException ex),
    
    // Get order by ID
    Order getOrder(1: i64 orderId) throws (1: OrderException ex),
    
    // Update order status
    void updateOrderStatus(1: i64 orderId, 2: OrderStatus status) throws (1: OrderException ex),
    
    // Cancel order
    void cancelOrder(1: i64 orderId) throws (1: OrderException ex),
    
    // Get all orders for a customer
    list<Order> getOrdersByCustomer(1: i64 customerId) throws (1: OrderException ex),
    
    // Get all orders with specific status
    list<Order> getOrdersByStatus(1: OrderStatus status) throws (1: OrderException ex)
}