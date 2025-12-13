import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/error_model.dart';

class ErrorService {
  final String _endpoint = 'https://auth.logiquecode.in/appApi/log-error';

  Future<void> logError(ErrorModel errorModel) async {
    try {
      final uri = Uri.parse(_endpoint);
      final body = jsonEncode(errorModel.toJson());

      print("📡 API: POST $uri");
      print("📦 Raw Body: $body");

      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: body,
      );

      print("📥 Response Code: ${response.statusCode}");
      print("📥 Response Body: ${response.body}");

      if (response.statusCode != 200) {
        throw Exception("Server error: ${response.statusCode}");
      }

      final result = jsonDecode(response.body);
      if (result['success'] != true) {
        throw Exception("Failed to log error");
      }
    } catch (e) {
      print("❌ Error logging failed: $e");
    }
  }
}
