import '../models/user_model.dart';
import '../services/user_service.dart';

class UserRepository {
  final UserService userService;

  UserRepository({required this.userService});

  Future<List<UserModel>> fetchUsers({int page = 1, int limit = 20}) async {
    try {
      final response = await userService.getUsers(page: page, limit: limit);

      if (response is List) {
        return response
            .map((json) => UserModel.fromJson(json))
            .toList();
      }
      return [];
    } catch (e) {
      throw Exception('Repository Error: $e');
    }
  }
}
