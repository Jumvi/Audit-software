import 'package:flutter/material.dart';

class AllFunction{
  // -------- fonction pour fermer un textField-------
  void closeKeyboard(BuildContext context) {
    FocusScope.of(context).requestFocus(FocusNode());
  }
}