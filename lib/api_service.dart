import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Replace with your actual Azure Web App URL
  static const String baseUrl = 'https://your-free-azure-backend.azurewebsites.net/api';

  // 1. Fetch the live dashboard stats
  Future<Map<String, dynamic>> fetchLiveStats(String userId) async {
    final response = await http.get(
      // We pass the local timezone to trigger the midnight reset properly
      Uri.parse('$baseUrl/stats/$userId?age=21&heightCm=180&gender=male&timezoneOffsetHours=2'),
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load stats');
    }
  }

  // 2. Send the converted food log to SQL
  Future<void> logFood(String userId, String name, double weightGrams, int calories) async {
    await http.post(
      Uri.parse('$baseUrl/foodlogs'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'userId': userId,
        'foodName': name,
        'weightGrams': weightGrams,
        'calories': calories,
        'mealType': 'Snack',
        'entrySource': 'Manual'
      }),
    );
  }
}