import 'dart:developer';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../main.dart';

class AllFunction {
  // -------- fonction pour fermer un textField-------
  void closeKeyboard(BuildContext context) {
    FocusScope.of(context).requestFocus(FocusNode());
  }

  Future<String> getImage() async {
    try {
      FilePickerResult? result =
          await FilePicker.platform.pickFiles(type: FileType.image);
      if (result != null && result.files.single.path != null) {
        File pickedImage = File(result.files.single.path!);
        return pickedImage.path;
      } else {
        print('No image selected.');
        return '';
      }
    } catch (e) {
      log("Error: $e");
      return '';
    }
  }

  String formatDateTime(DateTime now) {
    String formattedDate =
        "${now.day}/${now.month}/${now.year}";
    return formattedDate;
  }

  String formatDouble(double value) {
    return value.toStringAsFixed(2);
  }
}
