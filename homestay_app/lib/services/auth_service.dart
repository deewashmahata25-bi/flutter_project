import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:my_app/model/user_model.dart';

class AuthService {
  static const String loginUrl = "https://api.escuelajs.co/api/v1/auth/login";
  static const String profileUrl =
      "https://api.escuelajs.co/api/v1/auth/profile";
  static const String refreshUrl =
      "https://api.escuelajs.co/api/v1/auth/refresh-token";

  Future<AuthTokens> login(String email, String password) async {
    final response = await http.post(
      Uri.parse(loginUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"email": email, "password": password}),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return AuthTokens.fromJson(jsonDecode(response.body));
    }

    if (response.statusCode == 401) {
      throw Exception("Invalid email or password");
    }

    throw Exception(
      "Login failed: ${response.statusCode} ${response.body}",
    );
  }

  Future<UserModel> getProfile(String accessToken) async {
    final response = await http.get(
      Uri.parse(profileUrl),
      headers: {"Authorization": "Bearer $accessToken"},
    );

    if (response.statusCode == 200) {
      return UserModel.fromJson(jsonDecode(response.body));
    }

    throw Exception(
      "Failed to load profile: ${response.statusCode} ${response.body}",
    );
  }

  Future<AuthTokens> refreshToken(String refreshToken) async {
    final response = await http.post(
      Uri.parse(refreshUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"refreshToken": refreshToken}),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return AuthTokens.fromJson(jsonDecode(response.body));
    }

    throw Exception(
      "Failed to refresh token: ${response.statusCode} ${response.body}",
    );
  }
}
