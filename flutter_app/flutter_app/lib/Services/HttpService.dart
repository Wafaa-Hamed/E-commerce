import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:flutter_app/Models/CategoryModel.dart';
import 'package:flutter_app/Models/ItemsModel.dart';
import 'package:flutter_app/Models/OrderModel.dart';
import 'package:flutter_app/Models/ProductModel.dart';
import 'package:flutter_app/Models/UserModel.dart';
import 'package:http/http.dart' as http;

class HttpService {
  HttpService._();
  static final HttpService service = HttpService._();
  final BASE_URL = "http://10.0.2.2:8083";
  String token = "";

  int? cartId;
  bool cartCreated = false;

  login(Map<String, dynamic> data) async {
    final response = await http.post(Uri.parse("${BASE_URL}/rest/user/login"),
        headers: {"Content-Type": "application/json"}, body: jsonEncode(data));
    log(response.body);
    if (response.statusCode == 200) {
      token = jsonDecode(response.body)['token'];
    }
    return response;
  }

  Future<List<CategoryModel>> getCategories() async {
    final response = await http.get(Uri.parse("$BASE_URL/rest/category/"),
        headers: {"Content-Type": "application/json"});
    log("RESPONSE: ${response.body}");
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((e) => CategoryModel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load categories');
    }
  }

  Future<ItemsModel> addItems(int productId) async {
    // print("token value: $token");
    // print("token type: ${token.runtimeType}");

    try {
      final response = await http.post(
        Uri.parse("${BASE_URL}/rest/items/creat"),
        headers: {"Content-Type": "application/json", "auth": token},
        body: jsonEncode({"productId": productId}),
      );

      final decoded = jsonDecode(response.body);

      return ItemsModel.fromJson(decoded);
    } catch (e) {
      rethrow;
    }
  }

  signup(Map<String, dynamic> data) async {
    final response = await http.post(Uri.parse("${BASE_URL}/rest/user/signup"),
        headers: {"Content-Type": "application/json"}, body: jsonEncode(data));
    log(response.body);

    if (response.statusCode == 200) {
      token = jsonDecode(response.body)["token"];
    }
    return response;
  }

  Future<Map<String, dynamic>> verfiy(Map<String, dynamic> data) async {
    final res = await http.post(
      Uri.parse("${BASE_URL}/rest/user/verfiy"),
      headers: {"Content-Type": "application/json", "auth": token},
      body: jsonEncode(data),
    );

    if (res.statusCode == 200) {
      token = jsonDecode(res.body)['token'];
      return Map<String, dynamic>.from(jsonDecode(res.body)["user"]);
    } else {
      throw Exception("Verification failed: ${res.body}");
    }
  }

  remove(int itemId) async {
    final res = await http.delete(
      Uri.parse("${BASE_URL}/rest/items/delete/$itemId"),
      headers: {"Content-Type": "application/json"},
    );
    log("REMOVE RESPONSE: ${res.body}");

    if (res.statusCode == 200) {
      return ItemsModel.fromJson(jsonDecode(res.body));
    } else {
      return null;
    }
  }

  Future<List<ItemsModel>> userItems() async {
    final res = await http.get(
      Uri.parse("${BASE_URL}/rest/items/one"),
      headers: {
        "Content-Type": "application/json",
        "auth": token,
      },
    );

    if (res.statusCode == 200) {
      final List<dynamic> data = jsonDecode(res.body);

      return data.map((e) => ItemsModel.fromJson(e)).toList();
    } else {
      return [];
    }
  }

  getAllProducts() async {
    final res = await http.get(
      Uri.parse("${BASE_URL}/rest/product/"),
      headers: {
        "Content-Type": "application/json",
      },
    );
    if (res.statusCode == 200) {
      final List<dynamic> data = jsonDecode(res.body);
      return data.map((e) => ProductModel.fromJson(e)).toList();
    }
  }

  Future<OrderModel> creatOrder() async {
    final res = await http.post(
      Uri.parse("${BASE_URL}/rest/order/creat"),
      headers: {
        "Content-Type": "application/json",
        "auth": token,
      },
      
    );

    if (res.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(res.body);
      return OrderModel.fromJson(data);
    } else {
      throw Exception(
          'Failed to create order: ${res.statusCode} - ${res.body}');
    }
  }

  externalitems() async {
    final res = await http.get(Uri.parse("https://fakestoreapi.com/products"));
    if (res.statusCode == 200) {
      return jsonDecode(res.body);
    }
  }

  Future<UserModel> userInfo() async {
    final res =
        await http.get(Uri.parse("${BASE_URL}/rest/user/one"), headers: {
      "Content-Type": "application/json",
      "auth": token,
    });
    if (res.statusCode == 200) {
      return UserModel.fromJson(res.body);
    } else {
      throw Exception();
    }
  }

  Future<List<OrderModel>> userOrders() async {
    final res =
        await http.get(Uri.parse("${BASE_URL}/rest/order/one"), headers: {
      "Content-Type": "application/json",
      "auth": token,
    });
    if (res.statusCode == 200) {
      final List<dynamic> data = jsonDecode(res.body);
      return data.map((e) => OrderModel.fromJson(e)).toList();
    } else {
      throw Exception("");
    }
  }

  Future<UserModel> updatedUser(Map<String, dynamic> data, File? file) async {
    final req =
        http.MultipartRequest("PUT", Uri.parse("${BASE_URL}/rest/user/update"));
    req.headers["auth"] = token;
    // print(data.runtimeType);
    data.forEach((key, value) {
      req.fields[key] = value.toString();
    });
    if (file != null) {
      req.files.add(await http.MultipartFile.fromPath('file', file.path));
    }
    var sending = await req.send(); //ارسال الريكوست
    var response = await http.Response.fromStream(
        sending); // ب يرجع استجابة على شكل “تيار بيانات” لMultipartRequest لتحويل الرد لصيغه عاديه لانه
    if (response.statusCode == 200) {
      var jsonResponse = jsonDecode(response.body);
      return UserModel.fromJson(jsonResponse);
    } else {
      throw Exception("Failed to update user: ${response.body}");
    }
  }


  Future<ItemsModel> updateQuantity(int id,Map<String,dynamic> data) async{
    final res=await http.put(Uri.parse("${BASE_URL}/rest/items/update/${id}") ,headers: {
      "Content-Type": "application/json"},body:jsonEncode(data), );
      if(res.statusCode ==200){
         final Map<String, dynamic> data = jsonDecode(res.body);
      return ItemsModel.fromJson(data);
    } else {
      throw Exception(
          'Failed to create order: ${res.statusCode} - ${res.body}');
    }
      

  }
}
