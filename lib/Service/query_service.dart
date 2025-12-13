import 'dart:convert';
import 'package:http/http.dart' as http;
import '../Model/query_model.dart';

class QueryService {
  final String apiUrl = 'https://auth.logiquecode.in/appApi/customer_query';

  Future<Map<String, dynamic>> submitQuery(QueryModel queryModel) async {
    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(queryModel.toJson()),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception("Failed with status: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Network error: $e");
    }
  }
}
