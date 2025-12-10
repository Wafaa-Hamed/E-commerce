import 'package:flutter/widgets.dart';
import 'package:flutter_app/Models/ProductModel.dart';
import 'package:flutter_app/Models/UserModel.dart';

class ItemsModel {
  int? id;
  int? quantity;
  ProductModel? product;
  UserModel? user;

  ItemsModel({
    this.id,
    this.quantity,
    this.product,
    this.user,
  });

  ItemsModel copyWith({
    ValueGetter<int?>? id,
    ValueGetter<int?>? quantity,
    ValueGetter<ProductModel?>? product,
    ValueGetter<UserModel?>? user,
  }) {
    return ItemsModel(
      id: id != null ? id() : this.id,
      quantity: quantity != null ? quantity() : this.quantity,
      product: product != null ? product() : this.product,
      user: user != null ? user() : this.user,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'quantity': quantity,
      'product': product?.toMap(),
      'user': user?.toMap(),
    };
  }

factory ItemsModel.fromJson(Map<String, dynamic> json) {
  return ItemsModel(
    id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()),
    quantity: json['quantity'] is int ? json['quantity'] : int.tryParse(json['quantity'].toString()),
    product: json['product'] != null && json['product'] is Map<String, dynamic>
        ? ProductModel.fromJson(json['product'])
        : null,
    user: json['user'] != null && json['user'] is Map<String, dynamic>
        ? UserModel.fromJson(json['user'])
        : null,
  );
}


  @override
  String toString() {
    return 'Item(id: $id, quantity: $quantity, product: $product, user: $user)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is ItemsModel &&
        other.id == id &&
        other.quantity == quantity &&
        other.product == product &&
        other.user == user;
  }

  @override
  int get hashCode {
    return id.hashCode ^ quantity.hashCode ^ product.hashCode ^ user.hashCode;
  }
}
