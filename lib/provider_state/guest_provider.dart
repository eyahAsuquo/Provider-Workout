import 'package:flutter/material.dart';
import 'package:guest_list_app/models/guest.dart';

class GuestProvider extends ChangeNotifier {
  final List<Guest> _guest = [];

  List<Guest> get guest => _guest;

  int get totalGuest => _guest.length;

  int get vipCount => _guest.where((g) => g.isVip).length;

  bool isDuplicate(String name) {
    return _guest.any(
      (guestName) => guestName.name.toLowerCase() == name.toLowerCase().trim(),
    );
  }

  void addGuest(String name) {
    _guest.add(Guest(name: name));
    notifyListeners();
  }

  void toggleView(int index) {
    _guest[index].isVip = !_guest[index].isVip;
    notifyListeners();
  }

  void removeGuest(int index) {
    _guest.removeAt(index);
    notifyListeners();
  }
}
