import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_app/Enums/filter_type.dart';
import 'package:flutter_app/Models/CategoryModel.dart';
import 'package:flutter_app/Models/ItemsModel.dart';
import 'package:flutter_app/Models/OrderModel.dart';
import 'package:flutter_app/Models/ProductModel.dart';
import 'package:flutter_app/Models/UserModel.dart';
import "package:flutter_app/Services/HttpService.dart";
import 'package:http/http.dart';

class AppProvider extends ChangeNotifier {
  final nameController = TextEditingController();
  final passwordController = TextEditingController();
  final emailController = TextEditingController();
  final codeController = TextEditingController();
  final pageController = PageController();
  final pageControllerH = PageController();
  int currentIndex = 0;
  int selectindex = -1;
  String name = '';
  Set<int> addedItems = {};
  List<CategoryModel> categories = [];
  List<ItemsModel> cartListt = [];
  List<ProductModel> products = [];
  List externalIrems = [];
  dynamic userInfo;
  bool isDarkMode = false;
  List<OrderModel> orders=[];
  int flage = 0;
  FilterType currentFilter = FilterType.all;

   filterType(FilterType type) {
    currentFilter = type;
    externalApi();
  }

  SwitchMode(value) {
    isDarkMode = value;
    notifyListeners();
  }

  Future<void> loadCategories() async {
    final data = await HttpService.service.getCategories();
    categories = data;
    notifyListeners();
  }

  signUp() async {
    final res = await HttpService.service.signup(<String, dynamic>{
      "name": nameController.text,
      "email": emailController.text,
      "password": passwordController.text
    });
    return res;
  }

  logIn() async {
    final res = await HttpService.service.login(<String, dynamic>{
      "email": emailController.text,
      "password": passwordController.text
    });
    return res;
  }

  verfiy() async {
    final res = await HttpService.service
        .verfiy(<String, dynamic>{"code": codeController.text});
        
    return res;
  }

  RootIndex(int index) {
    currentIndex = index;
    notifyListeners();
  }

  PageCont(int index) {
    pageController.jumpToPage(index);
    notifyListeners();
  }

  selectIndex(int index) {
    selectindex = index;
    notifyListeners();
  }

  setname(String name) {
    this.name = name;
    notifyListeners();
  }

  setFlag(bool flage) {
    flage = true;
    notifyListeners();
  }

  additem(int id) async {
    await HttpService.service.addItems(id);
    final data = await HttpService.service.userItems();
    cartListt = data;
    addedItems.add(id);
    notifyListeners();
  }

  bool isCartFetched = false;
  Future<void> loadItems() async {
    if (!isCartFetched) {
      final data = await HttpService.service.userItems();
      cartListt = data;
      isCartFetched = true;
      notifyListeners();
    }
  }

  double tolalMethod() {
    double total = 0;
    for (var item in cartListt) {
      total += (item.product!.price as num) * (item.quantity as num);
    }
    return total;
  }

  double tolalMethod2(OrderModel order) {
    double total = 0;
    for (var item in order.orderItems!) {
      total += (item.product!.price as num) * (item.quantity as num);
    }
    return total;
  }

  removeFromCart(id) async {
    final res = await HttpService.service.remove(id);
    if (res != null) {
      final productId = cartListt
          .firstWhere(
            (el) => el.id == id,
            orElse: () => ItemsModel(),
          )
          .product
          ?.id;

      cartListt.removeWhere((elment) => elment.id == id);

      if (productId != null) {
        addedItems.remove(productId);
      }

      notifyListeners();
    }
  }

  incQuantity(id)async {
    int index = cartListt.indexWhere((el) => el.id == id);

    await HttpService.service.updateQuantity(id, {"quantity":(cartListt[index].quantity ?? 0) +
          1});
   
    if (index != -1) {
      cartListt[index].quantity = (cartListt[index].quantity ?? 0) +
          1; //إذا quantity كانت null، رح يستخدم 0 بدلها.
    }
      notifyListeners();
    }
  

  decQuantity(id)async {
    int index = cartListt.indexWhere((el) => el.id == id);
     await HttpService.service.updateQuantity(id, {"quantity":(cartListt[index].quantity ?? 0) -
          1});
    if (index != -1 && (cartListt[index].quantity! > 1)) {
      cartListt[index].quantity = (cartListt[index].quantity ?? 0) - 1;
      notifyListeners();
    }
  }

  allProducts() async {
    final data = await HttpService.service.getAllProducts();
    products = data;
    notifyListeners();
  }

  Future<void> checkOut() async {
    if (cartListt.isEmpty) return;

    try {
      await HttpService.service.creatOrder();

      cartListt.clear();
      addedItems.clear();
      notifyListeners();
    } catch (e) {
      print("Checkout failed: $e");
    }
  }

  externalApi() async {
    final data = await HttpService.service.externalitems();
    switch (currentFilter) {
      case FilterType.electronics:
        externalIrems =
            data.where((item) => item["category"] == "electronics").toList();
        break;
      case FilterType.jewelery:
        externalIrems =
            data.where((item) => item["category"] == "jewelery").toList();
        break;
      case FilterType.mensClothing:
        externalIrems =
            data.where((item) => item["category"] == "men's clothing").toList();
        break;
      case FilterType.highestRating:
        data.sort((a, b) =>
            (b["rating"]["rate"] as num).compareTo(a["rating"]["rate"]));
        externalIrems = data;
        break;

      case FilterType.all:
      default:
        externalIrems = data;
        break;
    }
    notifyListeners();
  }

  userInformation() async {
    final users = await HttpService.service.userInfo();
    userInfo = users;
    notifyListeners();
  }

  userorders() async {
    final user_orders = await HttpService.service.userOrders();
    orders = user_orders;
    notifyListeners();
  }

  updateUserInfo(Map<String, dynamic> data, File? file) async {
    final updatedUser = await HttpService.service.updatedUser(data, file);
    userInfo = updatedUser;
    notifyListeners();
  }

  setProfilePicture(String path) {
    userInfo.url = path;
    notifyListeners();
  }

  logout() {
    userInfo = null;
    orders .clear();
    cartListt.clear();
    addedItems.clear();

    HttpService.service.token = "";

    currentIndex = 0;
    selectindex = -1;

    notifyListeners();
  }
}
