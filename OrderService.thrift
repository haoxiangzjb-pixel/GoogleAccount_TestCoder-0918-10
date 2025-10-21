namespace java com.example.orderservice
namespace py order_service
namespace cpp order_service

// Типы ошибок
enum OrderErrorType {
    INVALID_ORDER = 1,
    PAYMENT_FAILED = 2,
    INSUFFICIENT_STOCK = 3,
    ORDER_NOT_FOUND = 4
}

exception OrderException {
    1: i32 code,
    2: string message,
    3: OrderErrorType errorType
}

// Статусы заказа
enum OrderStatus {
    PENDING = 1,
    CONFIRMED = 2,
    PROCESSING = 3,
    SHIPPED = 4,
    DELIVERED = 5,
    CANCELLED = 6
}

// Тип данных для товара в заказе
struct OrderItem {
    1: i64 productId,
    2: string productName,
    3: i32 quantity,
    4: double price
}

// Основной тип данных для заказа
struct Order {
    1: i64 orderId,
    2: string customerId,
    3: list<OrderItem> items,
    4: double totalAmount,
    5: OrderStatus status,
    6: string createdAt,
    7: string updatedAt
}

// Запрос на создание заказа
struct CreateOrderRequest {
    1: string customerId,
    2: list<OrderItem> items
}

// Ответ на создание заказа
struct CreateOrderResponse {
    1: Order order,
    2: bool success,
    3: string message
}

// Запрос на получение заказа
struct GetOrderRequest {
    1: i64 orderId
}

// Сервис для обработки заказов
service OrderService {
    // Создать новый заказ
    CreateOrderResponse createOrder(1: CreateOrderRequest request) throws (1: OrderException ex),
    
    // Получить информацию о заказе
    Order getOrder(1: GetOrderRequest request) throws (1: OrderException ex),
    
    // Обновить статус заказа
    bool updateOrderStatus(1: i64 orderId, 2: OrderStatus newStatus) throws (1: OrderException ex),
    
    // Получить все заказы клиента
    list<Order> getOrdersByCustomer(1: string customerId) throws (1: OrderException ex),
    
    // Отменить заказ
    bool cancelOrder(1: i64 orderId) throws (1: OrderException ex)
}