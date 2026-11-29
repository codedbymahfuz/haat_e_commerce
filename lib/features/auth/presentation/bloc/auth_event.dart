abstract class AuthEvent {}

class LoginAuthEvent extends AuthEvent {
  final String email;
  final String password;

  LoginAuthEvent({required this.email, required this.password});
}

class SignUpAuthEvent extends AuthEvent {
  final String fullName;
  final String phoneNumber;
  final String email;
  final String password;

  SignUpAuthEvent({
    required this.fullName,
    required this.phoneNumber,
    required this.email,
    required this.password,
  });
}

class VerifyEmailEvent extends AuthEvent {
  final String oobCode;
  VerifyEmailEvent(this.oobCode);
}

class GoogleSignInAuthEvent extends AuthEvent {}

class LogoutEvent extends AuthEvent {}
