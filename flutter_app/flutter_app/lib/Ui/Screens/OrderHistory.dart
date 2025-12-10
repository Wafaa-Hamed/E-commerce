import 'package:flutter/material.dart';
import 'package:flutter_app/Providers/AppProvider.dart';
import 'package:provider/provider.dart';

class Orderhistory extends StatelessWidget {
  const Orderhistory({super.key});

  @override
  Widget build(BuildContext context) {
    Provider.of<AppProvider>(context, listen: false).userorders();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            InkWell(
              child: Icon(
                Icons.arrow_back,
                color: Colors.white,
              ),
              onTap: () {
                Navigator.of(context).pop();
              },
            ),
            SizedBox(
              width: 10,
            ),
            Text(
              "Order History",
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      body: Consumer<AppProvider>(
        builder: (context, provider, child) {
          if (provider.orders.isEmpty) {
            return const Center(child: Text("NO ORDERS !!"));
          }

          return ListView.builder(
            itemCount: provider.orders.length,
            itemBuilder: (context, index) {
              final order = provider.orders[index];
              final totalQuantity = order.orderItems!.fold<int>(
                0,
                (sum, item) => sum + (item.quantity ?? 0),
              );
              return Card(
                child: ListTile(
                    title: Text("Order ID: ${order.id}"),
                    subtitle: Text(
                        "the number of products: ${totalQuantity}"),
                    trailing: Text(
                        'Total cost: \$${provider.tolalMethod2(order).toStringAsFixed(2)}')),
              );
            },
          );
        },
      ),
    );
  }
}
