import 'dart:convert';

import 'package:app_economia/components/server_info.dart';
import 'package:app_economia/models/user.dart';
import 'package:flutter/material.dart';

import 'package:http/http.dart' as http;

class UserProvider extends ChangeNotifier {
  late Future<List<User>> _users;

  Future<List<User>> get users => _users;

  void loadUsers(String search) {
    _users = _fetchUsers(search);
  }

  Future<List<User>> _fetchUsers(String search) async {
    final response = await http.get(
      Uri.parse(search.isEmpty
          ? "${ServerInfo.address}/api/users"
          : "${ServerInfo.address}/api/users/search/$search"),
      headers: {
        'API-TOKEN': ServerInfo.token,
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> usersJson = json.decode(response.body);
      return usersJson.map((dynamic user) => User.fromJson(user)).toList();
    } else {
      throw Exception('Failed to load users');
    }
  }
}
