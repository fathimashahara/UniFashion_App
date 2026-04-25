import 'package:flutter/material.dart';

class CheckoutViewModel extends ChangeNotifier {
  String _name = '';
  String _address = '';
  String _phone = '';
  String _paymentMethod = 'Cash on Delivery';
  bool _isLoading = false;
  bool _orderPlaced = false;

  String get name => _name;
  String get address => _address;
  String get phone => _phone;
  String get paymentMethod => _paymentMethod;
  bool get isLoading => _isLoading;
  bool get orderPlaced => _orderPlaced;

  bool get isFormValid =>
      _name.trim().isNotEmpty &&
      _address.trim().isNotEmpty &&
      _phone.trim().isNotEmpty;

  final List<String> paymentOptions = [
    'Cash on Delivery',
    'Credit Card',
    'Debit Card',
  ];

  void updateName(String v) {
    _name = v;
    notifyListeners();
  }

  void updateAddress(String v) {
    _address = v;
    notifyListeners();
  }

  void updatePhone(String v) {
    _phone = v;
    notifyListeners();
  }

  void updatePaymentMethod(String v) {
    _paymentMethod = v;
    notifyListeners();
  }

  Future<bool> placeOrder(double total) async {
    if (!isFormValid) return false;

    _isLoading = true;
    notifyListeners();

    // Simulate API call — replace with Firestore in Phase 2
    await Future.delayed(const Duration(seconds: 1));

    _isLoading = false;
    _orderPlaced = true;
    notifyListeners();
    return true;
  }

  void reset() {
    _name = '';
    _address = '';
    _phone = '';
    _paymentMethod = 'Cash on Delivery';
    _orderPlaced = false;
    _isLoading = false;
    notifyListeners();
  }
}
