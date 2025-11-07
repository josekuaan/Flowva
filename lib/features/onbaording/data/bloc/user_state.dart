part of 'user_cubit.dart';

@immutable
sealed class UserState extends Equatable{}

final class UserInitial extends UserState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class UserLoading extends UserState{
  @override
  // TODO: implement props
  List<Object?> get props => [];

}
class UploadLoading extends UserState{
  @override
  // TODO: implement props
  List<Object?> get props => [];

}
class Updating extends UserState{
  @override
  // TODO: implement props
  List<Object?> get props => [];

}

class UserSuccess extends UserState {
   UserProfile? userProfile;

  UserSuccess({this.userProfile});
  copyWith({
    UserProfile? userProfile,
  }){

    return UserSuccess()..userProfile = userProfile ?? this.userProfile;

  }
  @override
  // TODO: implement props
  List<Object?> get props =>[userProfile];
}

class UploadSuccess extends UserState {
  final String imageUrl;

  UploadSuccess(this.imageUrl);

  @override
  // TODO: implement props
  List<Object?> get props =>[imageUrl];
}

class UserFailure extends UserState {
  final String error;

  UserFailure(this.error);

  @override
  // TODO: implement props
  List<Object?> get props =>[error];
}


abstract class UserEvent {}

class LoginRequested extends UserEvent {
  final String email;
  final String password;

  LoginRequested(this.email, this.password);
}

class UserProfileSuccess {
  UserProfile? userProfile;

  UserProfileSuccess({this.userProfile});
  copyWith({
    UserProfile? userProfile,
  }){

    return UserProfileSuccess()..userProfile = userProfile ?? this.userProfile;

  }

}