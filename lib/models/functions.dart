import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../main.dart';

class AllFunction {
  // -------- fonction pour fermer un textField-------
  void closeKeyboard(BuildContext context) {
    FocusScope.of(context).requestFocus(FocusNode());
  }

  Future<Uint8List?> getImage() async {
    try {
      FilePickerResult? result =
      await FilePicker.platform.pickFiles(type: FileType.image);

      if (result != null) {
        if (kIsWeb) {
          // Sur le Web, on retourne les bytes de l'image
          Uint8List? pickedImageBytes = result.files.single.bytes;
          if (pickedImageBytes != null) {
            log('Image sélectionnée sur le Web.');
            return pickedImageBytes; // Retourner les bytes
          } else {
            print('No image selected.');
            return null;
          }
        } else {
          // Sur mobile/desktop, on retourne le chemin du fichier
          String? filePath = result.files.single.path;
          if (filePath != null) {
            final fileBytes = await File(filePath).readAsBytes();
            return fileBytes;
          } else {
            print('No image selected.');
            return null;
          }
        }
      } else {
        print('No image selected.');
        return null;
      }
    } catch (e) {
      log("Error: $e");
      return null;
    }
  }

  String uint8ListToString(Uint8List data) {
    return base64Encode(data); // Conversion en base64
  }
  Uint8List stringToUint8List(String base64String) {
    return base64Decode(base64String); // Décodage du base64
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
