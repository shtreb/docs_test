import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';

import '../api/orders_api.dart';
import '../exceptions/api_exception.dart';
import '../models/order.dart';

/// Сообщение при отсутствии подключения к интернету.
const String noConnectionMessage = 'Нет подключения к интернету. Проверьте сеть и попробуйте снова.';

/// Сервис создания заказа: timeout 10 сек, обработка 200/400+, отсутствие интернета.
class OrderService {
  OrderService(this._api, {Connectivity? connectivity})
      : _connectivity = connectivity ?? Connectivity();

  final OrdersApi _api;
  final Connectivity _connectivity;

  static const _timeout = Duration(seconds: 10);

  /// Проверяет наличие подключения к интернету через connectivity_plus.
  Future<bool> get hasConnection async {
    final results = await _connectivity.checkConnectivity();
    return results.any((r) => r != ConnectivityResult.none);
  }

  /// Создаёт заказ. При ошибке выбрасывает [ApiException].
  Future<Order> createOrder({
    required int userId,
    required int serviceId,
  }) async {
    if (!await hasConnection) {
      throw const ApiException(noConnectionMessage);
    }
    try {
      final order = await _api
          .createOrder({'userId': userId, 'serviceId': serviceId})
          .timeout(_timeout);
      return order;
    } on TimeoutException {
      throw const ApiException('Превышено время ожидания (10 сек)');
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.unknown) {
        throw const ApiException(noConnectionMessage);
      }
      if (e.response != null && e.response!.statusCode != null && e.response!.statusCode! >= 400) {
        final msg = _parseErrorMessage(e.response!.data);
        throw ApiException(msg);
      }
      throw ApiException(e.message ?? 'Ошибка сети');
    }
  }

  static String _parseErrorMessage(dynamic data) {
    if (data == null) return 'Ошибка сервера';
    if (data is String) return data;
    if (data is Map) {
      final msg = data['message'] ?? data['error'] ?? data['detail'];
      if (msg != null) return msg.toString();
    }
    return 'Ошибка сервера';
  }
}
