import 'dart:convert';
import 'package:http/http.dart' as http;

class UserService {
  final String baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<List<dynamic>> getUsers({int page = 1, int limit = 5}) async {
    final response = await http.get(
      //Uri.parse('$baseUrl/users?_page=$page&_limit=$limit'),
      Uri.parse('$baseUrl/users'),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load users');
    }
  }
}
