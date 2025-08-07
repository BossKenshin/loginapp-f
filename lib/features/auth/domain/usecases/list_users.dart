import '../repositories/auth_repository.dart';
import '../entities/user.dart';
import '../../data/datasources/dbservice/database_service.dart';


class ListUsers {
  final AuthRepository repository;

  ListUsers(this.repository);

  Future<List<User>> call() async {
    final accounts = await repository.getAllUsers();
    return accounts;
  }
}