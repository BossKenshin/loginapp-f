import 'package:get_it/get_it.dart';
import 'features/auth/domain/usecases/login_user.dart';
import 'features/auth/domain/usecases/signup_user.dart';
import 'features/auth/domain/usecases/list_users.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/data/datasources/auth_remote_data_source.dart';
import 'features/auth/data/datasources/dbservice/database_service.dart';


final sl = GetIt.instance;

Future<void> init() async {

  
  // Bloc or Provider
  // (You can register blocs here if needed)

  // Bloc or Provider
  // (You can register blocs here if needed)

sl.registerLazySingleton<DatabaseService>(() => DatabaseServiceImpl());
sl.registerLazySingleton<AuthRemoteDataSource>(() => AuthRemoteDataSourceImpl());

  // Repositories
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));

  // Use cases
  sl.registerLazySingleton(() => LoginUser(sl()));
  sl.registerLazySingleton(() => SignupUser(sl()));
  sl.registerLazySingleton(() => ListUsers(sl()));



}
