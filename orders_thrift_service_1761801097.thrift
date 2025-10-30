namespace java com.example.orderservice
namespace py order_service
namespace cpp order_service

// Define an OrderStatus enum
enum OrderStatus {
  PENDING = 1,
  CONFIRMED = 2,
  SHIPPED = 3,
  DELIVERED = 4,
  CANCELLED = 5
}

// Define an Order struct
struct Order {
  1: i64 id,
  2: string customerName,
  3: string customerEmail,
  4: list<string> items,
  5: double totalAmount,
  6: string currency = "USD",
  7: i64 createdAt,
  8: OrderStatus status = OrderStatus.PENDING
}

// Define exceptions
exception OrderNotFoundException {
  1: string message
}

exception InvalidOrderException {
  1: string message
}

// Define the service interface
service OrderService {
  // Create a new order
  Order createOrder(1: Order order) throws (1: InvalidOrderException e),
  
  // Get an order by ID
  Order getOrder(1: i64 orderId) throws (1: OrderNotFoundException e),
  
  // Update an order's status
  bool updateOrderStatus(1: i64 orderId, 2: OrderStatus newStatus) throws (1: OrderNotFoundException e),
  
  // Cancel an order
  bool cancelOrder(1: i64 orderId) throws (1: OrderNotFoundException e),
  
  // Get all orders for a customer
  list<Order> getOrdersByCustomer(1: string customerEmail),
  
  // Get all orders
  list<Order> getAllOrders()
}