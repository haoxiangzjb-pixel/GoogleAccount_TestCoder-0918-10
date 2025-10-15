namespace py order_service
namespace java com.example.order_service

// Определение структуры заказа
struct Order {
    1: i32 id,
    2: string customer_name,
    3: string customer_email,
    4: list<OrderItem> items,
    5: double total_amount,
    6: string status,
    7: i64 created_at
}

// Определение структуры элемента заказа
struct OrderItem {
    1: i32 product_id,
    2: string product_name,
    3: i32 quantity,
    4: double price
}

// Определение исключения для ошибок
exception OrderException {
    1: string message
}

// Определение сервиса для обработки заказов
service OrderService {
    // Создание нового заказа
    i32 createOrder(1: Order order) throws (1: OrderException ex),

    // Получение заказа по ID
    Order getOrderById(1: i32 id) throws (1: OrderException ex),

    // Обновление статуса заказа
    void updateOrderStatus(1: i32 id, 2: string status) throws (1: OrderException ex),

    // Получение всех заказов для клиента
    list<Order> getOrdersByCustomer(1: string customer_email) throws (1: OrderException ex),

    // Удаление заказа по ID
    void deleteOrder(1: i32 id) throws (1: OrderException ex)
}