import 'package:flutter/material.dart';
import '../models/user_model.dart';

class ProfileViewModel extends ChangeNotifier {
  UserModel? _user;
  bool _isEditing = false;
  bool _isLoading = false;

  UserModel? get user => _user;
  bool get isEditing => _isEditing;
  bool get isLoading => _isLoading;

  void loadUser(UserModel user) {
    _user = user;
    notifyListeners();
  }

  void toggleEdit() {
    _isEditing = !_isEditing;
    notifyListeners();
  }

  Future<void> updateProfile({
    String? name,
    String? phone,
    String? address,
  }) async {
    if (_user == null) return;

    _isLoading = true;
    notifyListeners();

    // Simulate save — replace with Firestore in Phase 2
    await Future.delayed(const Duration(milliseconds: 600));

    _user = _user!.copyWith(name: name, phone: phone, address: address);
    _isEditing = false;
    _isLoading = false;
    notifyListeners();
  }

  void clear() {
    _user = null;
    _isEditing = false;
    notifyListeners();
  }
}
