import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/dbservice/database_service.dart';

class AuthRepositoryImpl implements AuthRepository {

  
  final DatabaseService databaseService;

  AuthRepositoryImpl(this.databaseService);

  @override
  Future<User?> login(String username, String password) async {
    final account = await databaseService.login(
      username,
      password
    );

    // If match found, return User entity
    if (account.isNotEmpty) {
      return User(username: account.first['usernameOremail'], password: account.first['password']);
    }

    // If no match, return null (or throw if you prefer)
    return null;
  }

  @override
  Future<User?> signup(String usernameOrEmail, String password) async {
    final account = {
      'usernameOremail': usernameOrEmail,
      'password': password,
    };  
    final result = await databaseService.signupAccount(account);
    if (result.isNotEmpty) {
      final account = result.first; // Get the first account map
      return User(username: account['usernameOremail'], password:  account['password']);
    }
    return null;
  }
  @override
  Future<List<User>> getAllUsers() async {
    final accounts = await databaseService.getAccounts();
    return accounts.map((account) => User(username: account['usernameOremail'], password: account['password'])).toList();
  }

  
}
