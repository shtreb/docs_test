import 'orders_api.dart';
import '../models/order.dart';

/// Мок [OrdersApi]: не выполняет реальный запрос, возвращает задержанный ответ.
class OrdersApiMock implements OrdersApi {
  OrdersApiMock();

  @override
  Future<Order> createOrder(Map<String, dynamic> body) async {
    await Future<void>.delayed(const Duration(milliseconds: 1000));
    return Order(
      orderId: 12345,
      status: 'pending',
      paymentUrl: 'https://pay.example.com/order/12345',
    );
  }
}
