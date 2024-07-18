import 'dart:convert';

import 'package:ngoka_software/models/preferences_manager/shared.dart';

import '../class_manager/user_manager.dart';

class MyPreferences {
  static const String _keyUsers = 'users';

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

  // Fonction pour supprimer un utilisateur spécifique
  static Future<void> removeUser(int userId) async {
    final String? usersString = PreferencesService.instance.getString(_keyUsers);
    if (usersString != null) {
      List<dynamic> usersJson = json.decode(usersString);
      List<User> users = usersJson.map((userJson) => User.fromMap(userJson)).toList();

      users.removeWhere((user) => user.id == userId);

      PreferencesService.instance.setString(_keyUsers, json.encode(users.map((u) => u.toMap()).toList()));
    }
  }

  // Fonction pour effacer tous les utilisateurs
  static Future<void> clearUsers() async {
    PreferencesService.instance.remove(_keyUsers);
  }
}
