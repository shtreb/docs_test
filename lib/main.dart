import 'package:flutter/material.dart';

import 'api/orders_api_mock.dart';
import 'controllers/order_controller.dart';
import 'services/order_service.dart';
import 'widgets/order_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Заказы',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const _OrderPage(),
    );
  }
}

class _OrderPage extends StatefulWidget {
  const _OrderPage();

  @override
  State<_OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<_OrderPage> {
  late final OrderController _controller;

  @override
  void initState() {
    super.initState();
    _controller = OrderController(OrderService(OrdersApiMock()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Создание заказа'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: OrderScreen(
        controller: _controller,
        userId: 1,
        serviceId: 1,
      ),
    );
  }
}
