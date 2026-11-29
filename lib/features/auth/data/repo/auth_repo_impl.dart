import 'package:firebase_auth/firebase_auth.dart';
import 'package:haat_e_commerce/features/auth/data/datasource/firebase_auth_remote_data_source.dart';
import 'package:haat_e_commerce/features/auth/domain/entity/user_entity.dart';

import 'package:haat_e_commerce/features/auth/domain/repositories/auth_repositories.dart';

class AuthRepoImpl implements AuthRepositories {
  final FirebaseAuthRemoteDataSource firebaseAuthService;

  AuthRepoImpl({required this.firebaseAuthService});

  @override
  Future<UserCredential> signInEmailRequest({
    required String email,
    required String password,
  }) async {
    return await firebaseAuthService.emailLogin(
      email: email,
      password: password,
    );
  }

  @override
  Future<UserEntity> signUpEmailRequest({
    required String fullName,
    required String email,
    required String password,
  }) async {
    return await firebaseAuthService.emailSignUp(
      fullName: fullName,
      email: email,
      password: password,
    );
  }

  @override
  Future<void> verifyEmailCode(String oobCode) async {
    return await firebaseAuthService.verifyEmailWithCode(oobCode);
  }
   
  @override
  Future<UserEntity> signInWithGoogleRequest() async {
    return await firebaseAuthService.signInWithGoogle();
  }

  @override
  Future<void> logOutRequest() async{
    return await firebaseAuthService.logOut();
  }

  

}
