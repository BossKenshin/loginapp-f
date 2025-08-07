import '../entities/user.dart';

abstract class AuthRepository {
  Future<User?> login(String username, String password);
  Future<User?> signup(String username, String password);
  Future<List<User>> getAllUsers(); // Optional: if you want to fetch all users
}
