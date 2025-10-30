import 'package:dartz/dartz.dart';
import 'package:flowva/features/common/model/app_base_response.dart';
import 'package:flowva/features/onbaording/data/signup_repository/signup_repository.dart';
import 'package:flowva/network/supabase_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SignupRepositoryImpl extends SignupRepository{
  final supabase = Supabase.instance.client;

  Future<Either<String, String>> signUp({required String email, required String pass}) async {
    try {

      final response = await supabase.auth.signUp(email: email, password: pass);
      print(response.user);
      if (response.user != null) {
        final loginRes = await supabase.auth.signInWithPassword(
          email: email,
          password: pass,
        );
        return Right(response.user!.id);
      } else {
        return Left("Invalid credentials");
      }
    } on AuthException catch (e) {
      return Left(e.message);
    } catch (e) {
      return Left("Unexpected error: $e");
    }
  }
}
