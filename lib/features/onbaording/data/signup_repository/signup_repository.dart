import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flowva/features/onbaording/data/model/user_profile.dart';

abstract class SignupRepository {
  Future<Either<String, UserProfile>> signUp({Map<String,dynamic> data});
  Future<Either<String, UserProfile>> updateProfile({UserProfile data});
  Future<Either<String, UserProfile>> fetchUserProfile();
  Future<Either<String, String>> uploadProfileImage(File imageFile);
}
