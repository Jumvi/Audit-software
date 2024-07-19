import 'dart:convert';

import 'package:ngoka_software/models/preferences_manager/shared.dart';

import '../class_manager/pay_manager.dart';
import '../class_manager/user_manager.dart';

class MyPreferences {
  static const String _keyUsers = 'users';
  static const String _keyPay = 'pays';

  //// ----------- user -------------------////
  // Fonction pour ajouter un utilisateur
  static Future<void> addUser(User user) async {
    final String? usersString =
        PreferencesService.instance.getString(_keyUsers);
    List<User> users = [];
    if (usersString != null) {
      final List<dynamic> usersJson = json.decode(usersString);
      users = usersJson.map((userJson) => User.fromMap(userJson)).toList();
    }
    users.add(user);
    PreferencesService.instance.setString(
        _keyUsers, json.encode(users.map((u) => u.toMap()).toList()));
  }

  // Fonction pour récupérer tous les utilisateurs
  static Future<List<User>> getUsers() async {
    final String? usersString =
        PreferencesService.instance.getString(_keyUsers);
    if (usersString != null) {
      final List<dynamic> usersJson = json.decode(usersString);
      return usersJson.map((userJson) => User.fromMap(userJson)).toList();
    }
    return [];
  }

  // Fonction pour mettre à jour un utilisateur existant
  static Future<void> updateUser(User updatedUser) async {
    final String? usersString =
        PreferencesService.instance.getString(_keyUsers);
    if (usersString != null) {
      List<dynamic> usersJson = json.decode(usersString);
      List<User> users =
          usersJson.map((userJson) => User.fromMap(userJson)).toList();
      int index = users.indexWhere((user) => user.id == updatedUser.id);
      if (index != -1) {
        users[index] = updatedUser;
        PreferencesService.instance.setString(
            _keyUsers, json.encode(users.map((u) => u.toMap()).toList()));
      }
    }
  }

  // Fonction pour supprimer un utilisateur spécifique
  static Future<void> removeUser(int userId) async {
    final String? usersString =
        PreferencesService.instance.getString(_keyUsers);
    if (usersString != null) {
      List<dynamic> usersJson = json.decode(usersString);
      List<User> users =
          usersJson.map((userJson) => User.fromMap(userJson)).toList();

      users.removeWhere((user) => user.id == userId);

      PreferencesService.instance.setString(
          _keyUsers, json.encode(users.map((u) => u.toMap()).toList()));
    }
  }

  // Fonction pour effacer tous les utilisateurs
  static Future<void> clearUsers() async {
    PreferencesService.instance.remove(_keyUsers);
  }

  //// ---------- pay ----------- ////

  // Fonction pour ajouter un utilisateur
  static Future<void> addPayPerson(Pay pay) async {
    final String? paysString = PreferencesService.instance.getString(_keyPay);
    List<Pay> pays = [];
    if (paysString != null) {
      final List<dynamic> paysJson = json.decode(paysString);
      pays = paysJson.map((payJson) => Pay.fromMap(payJson)).toList();
    }
    pays.add(pay);
    PreferencesService.instance
        .setString(_keyPay, json.encode(pays.map((u) => u.toMap()).toList()));
  }

  // Fonction pour récupérer tous les utilisateurs
  static Future<List<Pay>> getPaysPerson() async {
    final String? paysString = PreferencesService.instance.getString(_keyPay);
    if (paysString != null) {
      final List<dynamic> paysJson = json.decode(paysString);
      return paysJson.map((payJson) => Pay.fromMap(payJson)).toList();
    }
    return [];
  }

  // Fonction pour supprimer un utilisateur spécifique
  static Future<void> removePay(int payId) async {
    final String? paysString = PreferencesService.instance.getString(_keyPay);
    if (paysString != null) {
      List<dynamic> paysJson = json.decode(paysString);
      List<Pay> pays = paysJson.map((payJson) => Pay.fromMap(payJson)).toList();

      pays.removeWhere((pay) => pay.id == payId);

      PreferencesService.instance.setString(
        _keyPay,
        json.encode(
          pays.map((u) => u.toMap()).toList(),
        ),
      );
    }
  }

  // Fonction pour effacer tous les utilisateurs
  static Future<void> clearPays() async {
    PreferencesService.instance.remove(_keyPay);
  }
}
