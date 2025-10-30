
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flowva/features/onbaording/data/signup_repository/signup_repository.dart';
import 'package:flowva/features/onbaording/data/signup_repository/signup_repository_impl.dart';
import 'package:flowva/utility/app_injector.dart';
import 'package:flutter/material.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {

  final SignupRepository _signupRepository=sl<SignupRepository>();
  AuthCubit() : super(AuthInitial());
  void signup({String,email,String? pass})async {
   emit(AuthLoading());

   final either  = await _signupRepository.signUp(email:email, pass:pass!);
   print(either);
   either.fold(
         (failure) => emit(AuthFailure(failure.toString())),
         (userId) => emit(AuthSuccess(userId.toString())),
   );
 }
}