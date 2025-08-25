import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/order_provider.dart';
import '../models/order.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final orderProvider = Provider.of<OrderProvider>(context);
    final orders = orderProvider.orders;
    return Scaffold(
      appBar: AppBar(title: const Text('Order History')),
      body: Container(
        color: Colors.white,
        child: orders.isEmpty
            ? const Center(child: Text('No orders yet'))
            : ListView.builder(
                itemCount: orders.length,
                itemBuilder: (context, index) {
                  final order = orders[index];
                  return Card(
                    margin: const EdgeInsets.all(8),
                    child: ExpansionTile(
                      title: Text('Order #${order.id}'),
                      subtitle: Text(
                        'Total: \$${order.totalPrice.toStringAsFixed(2)}',
                      ),
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16.0,
                            vertical: 8.0,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Date: 	${order.dateTime.toLocal()}'),
                              Text('Address: 	${order.address}'),
                              Text('Payment: 	${order.paymentMethod}'),
                              const SizedBox(height: 8),
                              ...order.items.map(
                                (item) => Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '${item.foodItem.name} x${item.quantity}',
                                    ),
                                    Text(
                                      '\$${item.totalPrice.toStringAsFixed(2)}',
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
      ),
    );
  }
}
