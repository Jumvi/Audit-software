import 'package:flutter/cupertino.dart';

class ProviderManager extends ChangeNotifier {
  bool _isShow = false;
  String _messagePicture = '';
  bool _isLoading = false;
  bool _isFinish = false;

  bool get isShow => _isShow;

  String get messagePicture => _messagePicture;

  bool get isLoading => _isLoading;

  bool get isFinish => _isFinish;

  set isShow(bool value) {
    _isShow = value;
    notifyListeners();
  }

  set messagePicture(String value) {
    _messagePicture = value;
    notifyListeners();
  }

  set isLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  set isFinish(bool value) {
    _isFinish = value;
    notifyListeners();
  }
}
