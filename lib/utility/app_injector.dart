import 'package:flowva/features/onbaording/data/signup_repository/signup_repository.dart';
import 'package:flowva/features/onbaording/data/signup_repository/signup_repository_impl.dart';
import 'package:get_it/get_it.dart';
final sl = GetIt.instance;

// Initialize all dependencies.
//We register all lazy singleletons to boost performance
// meaning , getit would instruct object on demand
Future<void> init() async {
  sl.registerLazySingleton<SignupRepository>(() => SignupRepositoryImpl());
}