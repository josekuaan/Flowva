import 'package:dartz/dartz.dart';

abstract class SignupRepository {
  Future<Either<String, String>> signUp({
    required String email,
    required String pass,
  });
}
