import 'package:flutter/foundation.dart';
import 'package:flutter_app/Models/ProductModel.dart';

class CategoryModel {
  int? id;
  String? name;
  String? url;
  List<ProductModel>? products;

  CategoryModel({
    this.id,
    this.name,
    this.url,
    this.products,
  });

  CategoryModel copyWith({
    ValueGetter<int?>? id,
    ValueGetter<String?>? name,
    ValueGetter<String?>? url,
    ValueGetter<List<ProductModel>?>? products,
  }) {
    return CategoryModel(
      id: id != null ? id() : this.id,
      name: name != null ? name() : this.name,
      url: url != null ? url() : this.url,
      products: products != null ? products() : this.products,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'url': url,
      'products': products?.map((x) => x.toMap()).toList(),
    };
  }

  // 👇 هنا التعديل المهم
  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'],
      url: json['url'],
      products: json['products'] != null
          ? List<ProductModel>.from(
              json['products'].map((x) => ProductModel.fromJson(x)))
          : [],
    );
  }

  @override
  String toString() {
    return 'Category(id: $id, name: $name, url: $url, products: $products)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is CategoryModel &&
        other.id == id &&
        other.name == name &&
        other.url == url &&
        listEquals(other.products, products);
  }

  @override
  int get hashCode {
    return id.hashCode ^ name.hashCode ^ url.hashCode ^ products.hashCode;
  }
}
