import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/order.dart';

part 'orders_api.g.dart';

@RestApi()
abstract class OrdersApi {
  factory OrdersApi(Dio dio, {String baseUrl}) = _OrdersApi;

  @POST('/api/orders')
  Future<Order> createOrder(
    @Body() Map<String, dynamic> body,
  );
}
