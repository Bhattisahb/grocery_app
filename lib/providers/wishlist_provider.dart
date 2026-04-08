import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:grocery_app/consts/firebase_consts.dart';
import 'package:grocery_app/models/wishlist_model.dart';

class WishlistProvider with ChangeNotifier {
  Map<String, WishlistModel> _wishlistItems = {};

  Map<String, WishlistModel> get getWishlistItems {
    return _wishlistItems;
  }

  // void addRemoveProductToWishlist({required String productId}) {
  //   if (_wishlistItems.containsKey(productId)) {
  //     removeOneItem(productId);
  //   } else {
  //     _wishlistItems.putIfAbsent(
  //         productId,
  //         () => WishlistModel(
  //             id: DateTime.now().toString(), productId: productId));
  //   }
  //   notifyListeners();
  // }

  final userCollection = FirebaseFirestore.instance.collection('users');

  Future<void> fetchWishlist() async {
    final User? user = authInstance.currentUser;
    if (user == null) {
      _wishlistItems.clear();
      notifyListeners();
      return;
    }
    final DocumentSnapshot userDoc = await userCollection.doc(user.uid).get();
    if (!userDoc.exists) {
      _wishlistItems.clear();
      notifyListeners();
      return;
    }
    final data = userDoc.data() as Map<String, dynamic>?;
    final List<dynamic> userWish =
        (data?['userWish'] as List<dynamic>?) ?? <dynamic>[];
    _wishlistItems.clear();
    for (final item in userWish) {
      if (item is Map<String, dynamic>) {
        final String? productId = item['productId'] as String?;
        if (productId == null) {
          continue;
        }
        _wishlistItems.putIfAbsent(
          productId,
          () => WishlistModel(
            id: item['wishlistId'] as String? ?? '',
            productId: productId,
          ),
        );
      }
    }
    notifyListeners();
  }

  Future<void> removeOneItem({
    required String wishlistId,
    required String productId,
  }) async {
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
      'userWish': FieldValue.arrayRemove([
        {
          'wishlistId': wishlistId,
          'productId': productId,
        }
      ])
    });
    _wishlistItems.remove(productId);
    await fetchWishlist();
    notifyListeners();
  }

  Future<void> clearOnlineWishlist() async {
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
      'userWish': [],
    });
    _wishlistItems.clear();
    notifyListeners();
  }

  void clearLocalWishlist() {
    _wishlistItems.clear();
    notifyListeners();
  }
}
