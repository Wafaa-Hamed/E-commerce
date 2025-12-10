import 'package:flutter/widgets.dart';
import 'package:flutter_app/Models/ProductModel.dart';
import 'package:flutter_app/Models/OrderModel.dart';

class OrderItemsModel {
  int? id;
  int? quantity;
  ProductModel? product;
  OrderModel? order;

  OrderItemsModel({
    this.id,
    this.quantity,
    this.product,
    this.order,
  });

  OrderItemsModel copyWith({
    ValueGetter<int?>? id,
    ValueGetter<int?>? quantity,
    ValueGetter<ProductModel?>? product,
    ValueGetter<OrderModel?>? order,
  }) {
    return OrderItemsModel(
      id: id != null ? id() : this.id,
      quantity: quantity != null ? quantity() : this.quantity,
      product: product != null ? product() : this.product,
      order: order != null ? order() : this.order,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'quantity': quantity,
      'product': product?.toMap(),
      'order': order?.toMap(),
    };
  }

  factory OrderItemsModel.fromJson(Map<String, dynamic> json) {
    return OrderItemsModel(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()),
      quantity: json['quantity'] is int
          ? json['quantity']
          : int.tryParse(json['quantity'].toString()),
      product: json['product'] != null && json['product'] is Map<String, dynamic>
          ? ProductModel.fromJson(
              Map<String, dynamic>.from(json['product']),
            )
          : null,
      order: json['order'] != null && json['order'] is Map<String, dynamic>
          ? OrderModel.fromJson(
              Map<String, dynamic>.from(json['order']),
            )
          : null,
    );
  }

  @override
  String toString() {
    return 'OrderItem(id: $id, quantity: $quantity, product: $product, order: $order)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is OrderItemsModel &&
        other.id == id &&
        other.quantity == quantity &&
        other.product == product &&
        other.order == order;
  }

  @override
  int get hashCode {
    return id.hashCode ^ quantity.hashCode ^ product.hashCode ^ order.hashCode;
  }
}
