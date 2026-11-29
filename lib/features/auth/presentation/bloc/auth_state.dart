import 'package:equatable/equatable.dart';
import 'package:haat_e_commerce/features/auth/domain/entity/user_entity.dart';

 abstract class AuthState extends Equatable {}

 class AuthInitial extends AuthState {
  @override
  List<Object> get props => [];
}

 class AuthProgress extends AuthState {
  @override
  List<Object> get props => [];
}

 class GoogleAuthProgress extends AuthState {
  @override
  List<Object> get props => [];
}

 class UserAuthorized extends AuthState {
  final UserEntity user;

  UserAuthorized({required this.user});

  @override
  List<Object?> get props => [user];
}

 class GoogleUserAuthorized extends AuthState {
  final UserEntity user;

 GoogleUserAuthorized({required this.user});

  @override
  List<Object?> get props => [user];
}

 class UserUnAuthorized extends AuthState {
  @override
  List<Object?> get props => throw UnimplementedError();
}

 class SignUpSuccess extends AuthState {
  @override
  List<Object?> get props => [];
}

 class EmailVerified extends AuthState {
  @override
  List<Object?> get props => [];
}

 class LogOutSuccess extends AuthState {
  @override
  List<Object?> get props => [];
}
 
 class ErrorAuthState extends AuthState {
  final String errorMessage;

  ErrorAuthState(this.errorMessage);

  @override
  List<Object?> get props => [errorMessage];
}
