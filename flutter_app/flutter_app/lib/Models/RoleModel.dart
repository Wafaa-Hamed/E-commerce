import 'dart:convert';

import 'package:flutter/widgets.dart';

class RoleModel {
  int? id;
  String? name;
  RoleModel({
    this.id,
    this.name,
  });

  RoleModel copyWith({
    ValueGetter<int?>? id,
    ValueGetter<String?>? name,
  }) {
    return RoleModel(
      id: id != null ? id() : this.id,
      name: name != null ? name() : this.name,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
    };
  }

  factory RoleModel.fromMap(Map<String, dynamic> map) {
    return RoleModel(
      id: map['id']?.toInt(),
      name: map['name'],
    );
  }

  String toJson() => json.encode(toMap());

  factory RoleModel.fromJson(String source) =>
      RoleModel.fromMap(json.decode(source));

  @override
  String toString() => 'Role(id: $id, name: $name)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is RoleModel && other.id == id && other.name == name;
  }

  @override
  int get hashCode => id.hashCode ^ name.hashCode;
}
