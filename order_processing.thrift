namespace java com.example.order
namespace py order_service
namespace cpp order

// Типы ошибок
enum OrderErrorType {
  INVALID_ORDER = 1,
  PAYMENT_FAILED = 2,
  INSUFFICIENT_STOCK = 3,
  UNKNOWN_ERROR = 4
}

// Статус заказа
enum OrderStatus {
  PENDING = 1,
  CONFIRMED = 2,
  PROCESSING = 3,
  SHIPPED = 4,
  DELIVERED = 5,
  CANCELLED = 6
}

// Информация о товаре в заказе
struct OrderItem {
  1: i32 product_id,
  2: string product_name,
  3: i32 quantity,
  4: double price
}

// Информация о заказе
struct Order {
  1: i64 order_id,
  2: string customer_id,
  3: list<OrderItem> items,
  4: double total_amount,
  5: string shipping_address,
  6: OrderStatus status,
  7: i64 created_at,
  8: i64 updated_at
}

// Объект ошибки
exception OrderException {
  1: OrderErrorType error_type,
  2: string error_message
}

// Объект результата
struct OrderResult {
  1: bool success,
  2: string message,
  3: Order order
}

// Сервис для обработки заказов
service OrderService {
  // Создать заказ
  OrderResult create_order(
    1: string customer_id,
    2: list<OrderItem> items,
    3: string shipping_address
  ) throws (1: OrderException ex),

  // Получить информацию о заказе
  OrderResult get_order(
    1: i64 order_id
  ) throws (1: OrderException ex),

  // Обновить статус заказа
  OrderResult update_order_status(
    1: i64 order_id,
    2: OrderStatus status
  ) throws (1: OrderException ex),

  // Отменить заказ
  OrderResult cancel_order(
    1: i64 order_id
  ) throws (1: OrderException ex),

  // Получить список заказов клиента
  list<Order> get_customer_orders(
    1: string customer_id
  ) throws (1: OrderException ex)
}