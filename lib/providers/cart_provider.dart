import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:grocery_app/consts/firebase_consts.dart';
import 'package:grocery_app/models/cart_model.dart';

class CartProvider with ChangeNotifier {
  Map<String, CartModel> _cartItems = {};

  Map<String, CartModel> get getCartItems {
    return _cartItems;
  }

  // void addProductsToCart({
  //   required String productId,
  //   required int quantity,
  // }) {
  //   _cartItems.putIfAbsent(
  //     productId,
  //     () => CartModel(
  //       id: DateTime.now().toString(),
  //       productId: productId,
  //       quantity: quantity,
  //     ),
  //   );
  //   notifyListeners();
  // }

  final userCollection = FirebaseFirestore.instance.collection('users');
  Future<void> fetchCart() async {
    final User? user = authInstance.currentUser;
    if (user == null) {
      _cartItems.clear();
      notifyListeners();
      return;
    }
    final DocumentSnapshot userDoc = await userCollection.doc(user.uid).get();
    if (!userDoc.exists) {
      _cartItems.clear();
      notifyListeners();
      return;
    }
    final data = userDoc.data() as Map<String, dynamic>?;
    final List<dynamic> userCart =
        (data?['userCart'] as List<dynamic>?) ?? <dynamic>[];
    _cartItems.clear();
    for (final item in userCart) {
      if (item is Map<String, dynamic>) {
        final String? productId = item['productId'] as String?;
        if (productId == null) {
          continue;
        }
        _cartItems.putIfAbsent(
          productId,
          () => CartModel(
            id: item['cartId'] as String? ?? '',
            productId: productId,
            quantity: (item['quantity'] as num?)?.toInt() ?? 0,
          ),
        );
      }
    }
    notifyListeners();
  }

  void reduceQuantityByOne(String productId) {
    _cartItems.update(
      productId,
      (value) => CartModel(
        id: value.id,
        productId: productId,
        quantity: value.quantity - 1,
      ),
    );

    notifyListeners();
  }

  void increaseQuantityByOne(String productId) {
    _cartItems.update(
      productId,
      (value) => CartModel(
        id: value.id,
        productId: productId,
        quantity: value.quantity + 1,
      ),
    );
    notifyListeners();
  }

  Future<void> removeOneItem(
      {required String cartId,
      required String productId,
      required int quantity}) async {
    final User? user = authInstance.currentUser;
    await userCollection.doc(user!.uid).set({
      'id': user.uid,
      'email': user.email ?? '',
      'name': user.displayName ?? '',
      'userWish': [],
      'userCart': [],
      'createdAt': Timestamp.now(),
    }, SetOptions(merge: true));
    await userCollection.doc(user!.uid).update({
      'userCart': FieldValue.arrayRemove([
        {'cartId': cartId, 'productId': productId, 'quantity': quantity}
      ])
    });
    _cartItems.remove(productId);
    await fetchCart();
    notifyListeners();
  }

  Future<void> clearOnlineCart() async {
    final User? user = authInstance.currentUser;
    await userCollection.doc(user!.uid).set({
      'id': user.uid,
      'email': user.email ?? '',
      'name': user.displayName ?? '',
      'userWish': [],
      'userCart': [],
      'createdAt': Timestamp.now(),
    }, SetOptions(merge: true));
    await userCollection.doc(user!.uid).update({
      'userCart': [],
    });
    _cartItems.clear();
    notifyListeners();
  }

  void clearLocalCart() {
    _cartItems.clear();
    notifyListeners();
  }
}
