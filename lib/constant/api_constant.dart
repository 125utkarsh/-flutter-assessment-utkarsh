
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConstant {

  // static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  static final String baseUrl = dotenv.env['BASE_URL']!;
  static final String users = '$baseUrl/users';
}
