import 'dart:convert';
import 'package:http/http.dart' as http;

class RecapApi {
  // Android emulator reaches the host computer through 10.0.2.2.
  // Change this to your deployed HTTPS API URL for production.
  static const String baseUrl = String.fromEnvironment(
    'RECAP_API_URL',
    defaultValue: 'http://10.0.2.2:8000',
  );

  static Future<String> generate({
    required String title,
    required String sourceText,
    required String language,
    required String length,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/recaps/generate'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'title': title,
        'source_text': sourceText,
        'language': language,
        'length': length,
      }),
    ).timeout(const Duration(seconds: 90));

    final body = jsonDecode(response.body) as Map<String, dynamic>;
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception(body['detail'] ?? 'Unable to generate recap.');
    }
    return body['recap'] as String;
  }
}
