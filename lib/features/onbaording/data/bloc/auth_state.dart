part of 'auth_cubit.dart';

@immutable
sealed class AuthState extends Equatable{}

final class AuthInitial extends AuthState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class AuthLoading extends AuthState{
  @override
  // TODO: implement props
  List<Object?> get props => [];

}


class AuthSuccess extends AuthState {
  final String userId;

  AuthSuccess(this.userId);

  @override
  // TODO: implement props
  List<Object?> get props =>[userId];
}

class AuthFailure extends AuthState {
  final String error;

  AuthFailure(this.error);

  @override
  // TODO: implement props
  List<Object?> get props =>[error];
}


abstract class AuthEvent {}

class LoginRequested extends AuthEvent {
  final String email;
  final String password;

  LoginRequested(this.email, this.password);
}