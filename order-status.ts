/**
 * 订单状态枚举
 */
export enum OrderStatus {
  PENDING = 'PENDING',           // 待处理
  CONFIRMED = 'CONFIRMED',       // 已确认
  PROCESSING = 'PROCESSING',     // 处理中
  SHIPPED = 'SHIPPED',           // 已发货
  DELIVERED = 'DELIVERED',       // 已送达
  CANCELLED = 'CANCELLED',       // 已取消
  REFUNDED = 'REFUNDED'          // 已退款
}

// 示例用法
const currentOrderStatus: OrderStatus = OrderStatus.PENDING;
console.log(`当前订单状态: ${currentOrderStatus}`);

// 函数示例：根据订单状态执行不同操作
function handleOrderStatus(status: OrderStatus): string {
  switch (status) {
    case OrderStatus.PENDING:
      return '等待商家确认';
    case OrderStatus.CONFIRMED:
      return '商家已确认，准备处理';
    case OrderStatus.PROCESSING:
      return '正在处理订单';
    case OrderStatus.SHIPPED:
      return '订单已发货';
    case OrderStatus.DELIVERED:
      return '订单已送达';
    case OrderStatus.CANCELLED:
      return '订单已取消';
    case OrderStatus.REFUNDED:
      return '订单已退款';
    default:
      return '未知订单状态';
  }
}

// 测试函数
console.log(handleOrderStatus(OrderStatus.SHIPPED));