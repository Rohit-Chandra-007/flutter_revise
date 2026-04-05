import 'dart:convert';
import 'dart:developer' as developer;

import 'package:flutter_revise/user.dart';
import 'package:http/http.dart' as http;

Future<User> getUser(int id) async {
  final url = Uri.parse("https://jsonplaceholder.typicode.com/users/$id");

  try {
    final response = await http.get(
      url,
      headers: {'User-Agent': 'FlutterApp/1.0', 'Accept': 'application/json'},
    );

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      return User.fromJson(jsonData);
    } else {
      developer.log("HTTP Error: ${response.statusCode}", name: "api_service");
      developer.log("Response body: ${response.body}", name: "api_service");
      throw Exception("Server error: ${response.statusCode}");
    }
  } catch (e, stackTrace) {
    developer.log(
      "Failed to fetch user",
      error: e,
      stackTrace: stackTrace,
      name: "api_service",
    );
    throw Exception("Failed to fetch user: $e");
  }
}
