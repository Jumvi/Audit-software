import 'package:flutter/cupertino.dart';

class ProviderManager extends ChangeNotifier{

  bool _isShow = false;
  String _messagePicture = '';
  bool _isPaused = true;


  bool get isShow => _isShow;
  String get messagePicture => _messagePicture;

  bool get isPaused => _isPaused;


  set isShow(bool value) {
    _isShow = value;
    notifyListeners();
  }
  set messagePicture(String value) {
    _messagePicture = value;
    notifyListeners();
  }


  set isPaused(bool value) {
    _isPaused = value;
    notifyListeners();
  }
}
