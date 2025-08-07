import '../../domain/entities/user.dart';

class UserModel extends User {
  UserModel({required String username, required String password}) : super(username: username, password: password);
}
