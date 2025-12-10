import 'package:flutter/widgets.dart';
import 'package:flutter_app/Models/CategoryModel.dart';

class ProductModel {
  int? id;
  double? price;
  String? name;
  String? url;
  CategoryModel? category;

  ProductModel({
    this.id,
    this.price,
    this.name,
    this.url,
    this.category,
  });

  ProductModel copyWith({
    ValueGetter<int?>? id,
    ValueGetter<double?>? price,
    ValueGetter<String?>? name,
    ValueGetter<String?>? url,
    ValueGetter<CategoryModel?>? category,
  }) {
    return ProductModel(
      id: id != null ? id() : this.id,
      price: price != null ? price() : this.price,
      name: name != null ? name() : this.name,
      url: url != null ? url() : this.url,
      category: category != null ? category() : this.category,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'price': price,
      'name': name,
      'url': url,
      'category': category?.toMap(),
    };
  }

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()),
      price: json['price'] != null
          ? double.tryParse(json['price'].toString())
          : null,
      name: json['name']?.toString(),
      url: json['url'] is String
          ? json['url']
          : null,
      category: (json['category'] != null && json['category'] is Map<String, dynamic>)
          ? CategoryModel.fromJson(Map<String, dynamic>.from(json['category']))
          : null,
    );
  }

  @override
  String toString() {
    return 'Product(id: $id, name: $name, price: $price, url: $url, category: $category)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is ProductModel &&
        other.id == id &&
        other.price == price &&
        other.name == name &&
        other.url == url &&
        other.category == category;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        price.hashCode ^
        name.hashCode ^
        url.hashCode ^
        category.hashCode;
  }
}
