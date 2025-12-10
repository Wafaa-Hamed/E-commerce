import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_app/Models/OrderItems.dart';
import 'package:flutter_app/Models/UserModel.dart';

class OrderModel {
  int? id;
  List<OrderItemsModel>? orderItems;
  UserModel? user;

  OrderModel({
    this.id,
    this.orderItems,
    this.user,
  });

  OrderModel copyWith({
    ValueGetter<int?>? id,
    ValueGetter<List<OrderItemsModel>?>? orderItems,
    ValueGetter<UserModel?>? user,
  }) {
    return OrderModel(
      id: id != null ? id() : this.id,
      orderItems: orderItems != null ? orderItems() : this.orderItems,
      user: user != null ? user() : this.user,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'orderItems': orderItems?.map((x) => x.toMap()).toList(),
      'user': user?.toMap(),
    };
  }

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()),
      orderItems: json['orderItems'] != null && json['orderItems'] is List
          ? List<OrderItemsModel>.from(
              (json['orderItems'] as List).map(
                (x) => OrderItemsModel.fromJson(
                  Map<String, dynamic>.from(x),
                ),
              ),
            )
          : null,
      user: json['user'] != null && json['user'] is Map<String, dynamic>
          ? UserModel.fromJson(Map<String, dynamic>.from(json['user']))
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  @override
  String toString() =>
      'OrderModel(id: $id, orderItems: $orderItems, user: $user)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is OrderModel &&
        other.id == id &&
        listEquals(other.orderItems, orderItems) &&
        other.user == user;
  }

  @override
  int get hashCode => id.hashCode ^ orderItems.hashCode ^ user.hashCode;
}
