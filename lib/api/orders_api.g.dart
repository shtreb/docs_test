// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'orders_api.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _OrdersApi implements OrdersApi {
  _OrdersApi(this._dio, {String? baseUrl}) {
    this.baseUrl = baseUrl ?? _dio.options.baseUrl;
    _dio.options.baseUrl = this.baseUrl;
  }

  final Dio _dio;
  late String baseUrl;

  @override
  Future<Order> createOrder(Map<String, dynamic> body) async {
    const path = '/api/orders';
    final result = await _dio.post<Map<String, dynamic>>(
      path,
      data: body,
      options: Options(method: 'POST'),
    );
    return Order.fromJson(result.data!);
  }
}
