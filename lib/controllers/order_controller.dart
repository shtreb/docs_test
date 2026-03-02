import 'package:flutter/foundation.dart';

import '../exceptions/api_exception.dart';
import '../models/order.dart';
import '../services/order_service.dart';

enum OrderState {
  initial,
  loading,
  success,
  error,
}

class OrderController extends ChangeNotifier {
  OrderController(this._orderService);

  final OrderService _orderService;

  OrderState _state = OrderState.initial;
  Order? _order;
  String _errorMessage = '';

  OrderState get state => _state;
  Order? get order => _order;
  String get errorMessage => _errorMessage;

  Future<void> submitOrder({required int userId, required int serviceId}) async {
    _state = OrderState.loading;
    _errorMessage = '';
    notifyListeners();

    try {
      _order = await _orderService.createOrder(userId: userId, serviceId: serviceId);
      _state = OrderState.success;
      _errorMessage = '';
    } on ApiException catch (e) {
      _state = OrderState.error;
      _errorMessage = e.message;
    }
    notifyListeners();
  }
}
