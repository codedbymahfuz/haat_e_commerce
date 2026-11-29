import 'package:firebase_auth/firebase_auth.dart';
import 'package:haat_e_commerce/features/auth/domain/entity/user_entity.dart';

abstract class AuthRepositories {
  Future<UserCredential> signInEmailRequest({
    required String email,
    required String password,
  });

  Future<void> signUpEmailRequest({
    required String fullName,
    required String email,
    required String password,
  });

  Future<UserEntity> signInWithGoogleRequest();

  Future<void> verifyEmailCode (String oobCode);

  Future<void> logOutRequest();
}
