// Определение Thrift-сервиса для обработки заказов

namespace py order_service
namespace java com.example.orderservice
namespace cpp order_service

// Структура для товара в заказе
struct Item {
  1: i32 id,
  2: string name,
  3: double price,
  4: i32 quantity
}

// Структура для пользователя
struct User {
  1: i32 id,
  2: string name,
  3: string email
}

// Структура для заказа
struct Order {
  1: i32 id,
  2: User user,
  3: list<Item> items,
  4: double total_amount,
  5: string status,  // e.g., "pending", "processing", "shipped", "delivered"
  6: i64 created_at
}

// Исключение для ошибок
exception OrderNotFoundException {
  1: string message
}

exception InvalidOrderException {
  1: string message
}

// Сервис для обработки заказов
service OrderService {
  // Создать новый заказ
  Order createOrder(1: Order order) throws (1: InvalidOrderException e),
  
  // Получить заказ по ID
  Order getOrder(1: i32 orderId) throws (1: OrderNotFoundException e),
  
  // Обновить статус заказа
  bool updateOrderStatus(1: i32 orderId, 2: string status) throws (1: OrderNotFoundException e),
  
  // Получить все заказы пользователя
  list<Order> getOrdersByUser(1: i32 userId) throws (1: OrderNotFoundException e),
  
  // Получить все заказы
  list<Order> getAllOrders()
}