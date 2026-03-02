import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://10.0.2.2:3000"; // Android emulator

  static Future<void> registerUser({
    required String role,
    required String fullName,
    required String phone,
    String? village,
    String? aadhaar,
    String? staffId,
    String? officeLocation,
    required String password,
  }) async {
    final res = await http.post(
      Uri.parse("$baseUrl/register"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "role": role,
        "fullName": fullName,
        "phone": phone,
        "village": village,
        "aadhaar": aadhaar,
        "staffId": staffId,
        "officeLocation": officeLocation,
        "password": password,
      }),
    );

    print("📤 API RESPONSE: ${res.body}");

    if (res.statusCode != 200 && res.statusCode != 201) {
      throw Exception("Registration failed");
    }
  }
}
