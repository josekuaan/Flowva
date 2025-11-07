import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flowva/features/common/model/app_base_response.dart';
import 'package:flowva/features/onbaording/data/model/user_profile.dart';
import 'package:flowva/features/onbaording/data/signup_repository/signup_repository.dart';
import 'package:flowva/network/supabase_service.dart';
import 'package:path/path.dart';
import 'package:flowva/session/session_manager.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SignupRepositoryImpl extends SignupRepository {
  final supabase = Supabase.instance.client;

  Future<Either<String, UserProfile>> signUp({
    Map<String, dynamic>? data,
  }) async {
    try {
      final response = await supabase.auth.signUp(
        email: data!['email'],
        password: data['pass'],
      );
      print(response.user);
      print(data['email']);
      print(data['pass']);
      if (response.user != null) {
        // final loginRes = await supabase.auth.signInWithPassword(
        //   email: data['email'],
        //   password: data['pass'],
        // );
        data["user_id"] = response.user!.id;
        SessionManager().userIdVal = response.user!.id;
        final res = await createProfile(data);
        UserProfile userProfile = UserProfile.fromJson(res);
        return Right(userProfile);
      } else {
        return Left("Invalid credentials");
      }
    } on AuthException catch (e) {
      return Left(e.message);
    }
  }

  Future<Either<String, UserProfile>> updateProfile({UserProfile? data}) async {
    try {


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

  Future<dynamic> createProfile(Map<String, dynamic> data) async {
    try {
      final insert = {
        'name': data['name'],
        'email': data['email'],
        'goals': data['goals'],
        'tools': data['tools'],
        'interest': data['interest'],
        'profile_image': data['imageUrl'],
        'user_id': data['user_id'],
      };
      print(insert);
      final response = await supabase
          .from("user_profile")
          .insert([insert])
          .select()
          .single();

      return response;
    } catch (e) {
      print('======kk===========');
      print(e);
      print('========kkk==========');
      return null;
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
        print(response);
        return Right(userProfile);
      }
    } catch (e) {
      print('======kk===========');
      print(e);
      print('========kkk==========');
      return Left(e.toString());
    }
  }

  Future<Either<String, String>> uploadProfileImage(File imageFile) async {
    final fileName = '${basename(imageFile.path)}';

    try {
      // Upload the file to Supabase Storage
      print(fileName);
      await supabase.storage
          .from('uploads')
          .upload(
            'public/$fileName',
            imageFile,
            fileOptions: const FileOptions(upsert: true),
          );

      // Get the public URL for the image
      final publicUrl = supabase.storage
          .from('uploads')
          .getPublicUrl('public/$fileName');
      print(publicUrl);
      return Right(publicUrl);
    } catch (e) {
      print('❌ Upload failed: $e');
      return Left(e.toString());
    }
  }
}
