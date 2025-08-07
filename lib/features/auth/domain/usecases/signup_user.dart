import '../repositories/auth_repository.dart';
import '../entities/user.dart';
import '../../data/datasources/dbservice/database_service.dart';


class SignupUser {
  final AuthRepository repository;

  SignupUser(this.repository);

  Future<User?> call(String email, String password) {
    return repository.signup(email, password);
  }
}
