import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:grocery_app/consts/firebase_consts.dart';
import 'package:grocery_app/models/orders_model.dart';

class OrdersProvider with ChangeNotifier {
  static List<OrderModel> _orders = [];
  DocumentSnapshot? _lastDocument;
  bool _hasMore = true;
  bool _isLoading = false;

  List<OrderModel> get getOrders {
    return _orders;
  }
  bool get hasMore => _hasMore;
  bool get isLoading => _isLoading;

  Future<void> fetchOrders({bool reset = false, int limit = 20}) async {
    final user = authInstance.currentUser;
    if (user == null) {
      _orders = [];
      _lastDocument = null;
      _hasMore = true;
      notifyListeners();
      return;
    }
    if (_isLoading) {
      return;
    }
    if (reset) {
      _orders = [];
      _lastDocument = null;
      _hasMore = true;
    }
    if (!_hasMore) {
      return;
    }
    _isLoading = true;
    notifyListeners();
    try {
      Query query = FirebaseFirestore.instance
          .collection('orders')
          .where('userId', isEqualTo: user.uid)
          .orderBy('orderDate', descending: true)
          .limit(limit);
      if (_lastDocument != null) {
        query = query.startAfterDocument(_lastDocument!);
      }
      final ordersSnapshot = await query.get();
      if (ordersSnapshot.docs.isEmpty) {
        _hasMore = false;
      } else {
        _lastDocument = ordersSnapshot.docs.last;
        for (final element in ordersSnapshot.docs) {
          _orders.add(
            OrderModel(
              orderId: element.get('orderId'),
              userId: element.get('userId'),
              productId: element.get('productId'),
              userName: element.get('userName'),
              price: element.get('price').toString(),
              imageUrl: element.get('imageUrl'),
              quantity: element.get('quantity').toString(),
              orderDate: element.get('orderDate'),
            ),
          );
        }
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
