import 'dart:convert';
import 'package:flutter/widgets.dart';
import 'package:flutter_app/Models/RoleModel.dart';

class UserModel {
  int? id;
  String? email;
  String? name;
  String? password;
  bool? isVerified;
  String? url; 
  RoleModel? role;

  UserModel({
    this.id,
    this.email,
    this.name,
    this.password,
    this.isVerified,
    this.url,
    this.role,
  });

  UserModel copyWith({
    ValueGetter<int?>? id,
    ValueGetter<String?>? email,
    ValueGetter<String?>? name,
    ValueGetter<String?>? password,
    ValueGetter<bool?>? isVerified,
    ValueGetter<String?>? url, 
    ValueGetter<RoleModel?>? role,
  }) {
    return UserModel(
      id: id != null ? id() : this.id,
      email: email != null ? email() : this.email,
      name: name != null ? name() : this.name,
      password: password != null ? password() : this.password,
      isVerified: isVerified != null ? isVerified() : this.isVerified,
      url: url != null ? url() : this.url, 
      role: role != null ? role() : this.role,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'password': password,
      'isVerified': isVerified,
      'url': url, 
      'role': role?.toMap(),
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id']?.toInt(),
      email: map['email'],
      name: map['name'],
      password: map['password'],
      isVerified: map['isVerified'],
      url: map['url'], 
      role: map['role'] != null ? RoleModel.fromMap(map['role']) : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory UserModel.fromJson(dynamic source) {
    if (source is String) {
      return UserModel.fromMap(json.decode(source));
    } else if (source is Map<String, dynamic>) {
      return UserModel.fromMap(source);
    } else {
      throw Exception("Invalid type for UserModel.fromJson");
    }
  }

  @override
  String toString() {
    return 'User(id: $id, email: $email, name: $name, password: $password, isVerified: $isVerified, url: $url, role: $role)'; // ✅ أضفنا url هنا
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is UserModel &&
        other.id == id &&
        other.email == email &&
        other.name == name &&
        other.password == password &&
        other.isVerified == isVerified &&
        other.url == url &&
        other.role == role;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        email.hashCode ^
        name.hashCode ^
        password.hashCode ^
        isVerified.hashCode ^
        url.hashCode ^ 
        role.hashCode;
  }
}
