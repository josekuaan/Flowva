import 'dart:convert';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flowva/features/common/data/constants.dart';
import 'package:flowva/features/common/model/app_base_response.dart';
import 'package:flowva/features/onbaording/data/model/user_profile.dart';
import 'package:flowva/features/onbaording/data/signup_repository/signup_repository.dart';
import 'package:flowva/network/supabase_service.dart';
import 'package:path/path.dart';
import 'package:flowva/session/session_manager.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SignupRepositoryImpl extends SignupRepository {
  final supabase = Supabase.instance.client;

  Future<Either<String, AppBaseResponse>> signUp({
    UserProfile? userProfile,
  }) async {
    try {
      var encode = userProfile!.toJson();
      final res = await Supabase.instance.client
          .from('user_profile')
          .select()
          .eq('email',encode['email']);
      print(res);
      if(res.isNotEmpty)return Left("This user already have an account");
      Constants().setUser(encode);

       await supabase.auth.signInWithOtp(email: encode['email']);


        AppBaseResponse appBaseResponse = AppBaseResponse(status: true);
        return Right(appBaseResponse);

    } on AuthException catch (e) {
      return Left(e.message);
    }
  }

  Future<Either<String, AppBaseResponse>> forgotPassword({UserProfile? userProfile,}) async {

    try {
      var encode = userProfile!.toJson();
      print(encode['email']);
      final response = await supabase.auth.signInWithOtp(
       email:  encode['email'],
      );

      AppBaseResponse appBaseResponse = AppBaseResponse(status: true);
        return Right(appBaseResponse);

    } on AuthException catch (e) {
      return Left(e.message);
    }
  }
  Future<Either<String, AppBaseResponse>> signIn({UserProfile? userProfile,}) async {

    try {
      var encode = userProfile!.toJson();
      final response = await supabase.auth.signInWithPassword(
        email: encode['email'],
        password: encode['pass']!,
      );

      if (response.user != null) {
        print(response.user);
        SessionManager().userIdVal=response.user!.id;
        AppBaseResponse appBaseResponse = AppBaseResponse(status: true);
        return Right(appBaseResponse);
      } else {
        return Left("Invalid credentials");
      }
    } on AuthException catch (e) {
      return Left(e.message);
    }
  }

  Future<Either<String, UserProfile>> updateProfile({UserProfile? data}) async {
    try {
      print(data!.toJson());
      final res = await supabase
          .from('user_profile')
          .update(data!.toJson())
          .eq('user_id', SessionManager().userIdVal)
          .select()
          .single(); // if you expect only one row

      if (res != null) {
        UserProfile userProfile = UserProfile.fromJson(res);
        return Right(userProfile);
      } else {
        return Left("Invalid credentials");
      }
    } on AuthException catch (e) {
      return Left(e.message);
    }
  }


  Future<Either<String, UserProfile>> fetchUserProfile() async {
    try {
      final response = await supabase
          .from('user_profile')
          .select()
          .eq('user_id', SessionManager().userIdVal)
          .single();
      if (response != null) {
        UserProfile userProfile = UserProfile.fromJson(response);

        SessionManager().pointsVal=userProfile.totalPoints!;
        return Right(userProfile);
      }
    } catch (e) {

      return Left(e.toString());
    }
  }

  Future<Either<String, String>> uploadProfileImage(File imageFile) async {
    final fileName = '${basename(imageFile.path)}';

    try {

      await supabase.storage
          .from('test-avatar')
          .upload(
            '$fileName',
            imageFile,
            fileOptions: const FileOptions(upsert: true),
          );

      // Get the public URL for the image
      final publicUrl = supabase.storage
          .from('test-avatar')
          .getPublicUrl('$fileName');
      return Right(publicUrl);
    } catch (e) {
      print('❌ Upload failed: $e');
      return Left(e.toString());
    }
  }

}
