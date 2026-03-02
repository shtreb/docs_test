import 'package:flutter/material.dart';

import '../controllers/order_controller.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({
    super.key,
    required this.controller,
    this.userId = 1,
    this.serviceId = 1,
  });

  final OrderController controller;
  final int userId;
  final int serviceId;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final isLoading = controller.state == OrderState.loading;
        final errorMessage = controller.errorMessage;
        final order = controller.order;

        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (isLoading)
                const Padding(
                  padding: EdgeInsets.only(bottom: 24),
                  child: Center(
                    child: Column(
                      children: [
                        CircularProgressIndicator(),
                        SizedBox(height: 16),
                        Text('Создание заказа...'),
                      ],
                    ),
                  ),
                ),
              if (errorMessage.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.red.shade100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.error_outline, color: Colors.red.shade700),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            errorMessage,
                            style: TextStyle(color: Colors.red.shade900),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              if (order != null && controller.state == OrderState.success)
                Padding(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Заказ #${order.orderId}', style: Theme.of(context).textTheme.titleMedium),
                          const SizedBox(height: 8),
                          Text('Статус: ${order.status}'),
                          if (order.paymentUrl != null)
                            Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: SelectableText('Оплата: ${order.paymentUrl}'),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              FilledButton(
                onPressed: isLoading ? null : () => controller.submitOrder(userId: userId, serviceId: serviceId),
                child: const Text('Создать заказ'),
              ),
              if (errorMessage.isNotEmpty) ...[
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: isLoading ? null : () => controller.submitOrder(userId: userId, serviceId: serviceId),
                  child: const Text('Повторить попытку'),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
