import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel?> login(String username, String password);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  @override
  Future<UserModel?> login(String username, String password) async {
    if (username == "admin@example.com" && password == "password") {
      return UserModel(username: username, password: password);
    } else {
      return null;
    }
  }
}
