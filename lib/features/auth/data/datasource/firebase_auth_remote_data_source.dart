import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:haat_e_commerce/core/error/exception.dart';
import 'package:haat_e_commerce/core/error/firebase_auth_exception_handler.dart';
import 'package:haat_e_commerce/features/auth/data/model/user_model.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseAuthRemoteDataSource {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  final _actionCodeSettings = ActionCodeSettings(
    url: 'https://haat-e-commerce.firebaseapp.com/auth-action',
    handleCodeInApp: true,
    androidPackageName: "com.example.haat_e_commerce",
    androidInstallApp: true,
    androidMinimumVersion: '21',
  );

  Future<UserModel> emailSignUp({
    required String fullName,
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final currentUser = credential.user;

      if (currentUser == null) {
        throw Exception("User creation failed on Firebase.");
      }

      if (fullName.isNotEmpty) {
        await currentUser.updateDisplayName(fullName);
        await currentUser.reload();
      }

      await credential.user!.sendEmailVerification(_actionCodeSettings);

      if (credential.user == null) {
        throw Exception("User creation failed on Firebase.");
      }

      final user = UserModel(
        uid: credential.user!.uid,
        email: credential.user!.email ?? email,
        name: credential.user!.displayName ?? fullName,
        image: credential.user!.photoURL ?? "",
        
      );

      await firestore
          .collection("users")
          .doc(credential.user!.uid)
          .set(user.toMap());

      await _auth.signOut();

      return user;
    } on FirebaseAuthException catch (e) {
      throw AuthException(FirebaseAuthExceptionHandler.getMessage(e));
    }
  }

  Future<void> verifyEmailWithCode(String oobCode) async {
    try {
      await _auth.applyActionCode(oobCode);
    } on FirebaseAuthException catch (e) {
      throw AuthException(FirebaseAuthExceptionHandler.getMessage(e));
    }
  }

  Future<UserCredential> emailLogin({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (credential.user == null) {
        throw AuthException('Unable to sign in. Please try again.');
      }

      if (!credential.user!.emailVerified) {
        await _auth.signOut();
        throw AuthException('Please verify your email before signing in.');
      }

      final user = await firestore
          .collection("users")
          .doc(credential.user!.uid)
          .get();

      if (!user.exists) {
        await firestore.collection("users").doc(credential.user!.uid).set({
          "uid": credential.user!.uid,
          "email": credential.user!.email,
        });
      }
      return credential;
    } on FirebaseAuthException catch (e) {
      throw AuthException(FirebaseAuthExceptionHandler.getMessage(e));
    }
  }

  Future<UserModel> signInWithGoogle() async {
    try {
      final GoogleSignIn googleSignIn = GoogleSignIn(scopes: ["email"]);

      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

      if (googleUser == null) {
        throw AuthException("User Not Selected");
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final AuthCredential credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
        accessToken: googleAuth.accessToken,
      );

      final UserCredential userCredential = await _auth.signInWithCredential(
        credential,
      );

      final User? firbaseUser = userCredential.user;

      if (firbaseUser == null) {
        throw AuthException("User authentication failed.");
      }

      final authenticatedUser = UserModel(
        uid: firbaseUser.uid,
        email: firbaseUser.email ?? '',
        name: firbaseUser.displayName ?? '',
        image: firbaseUser.photoURL ?? '',
        provider: "Google",
      );

      bool isNewUser = userCredential.additionalUserInfo?.isNewUser ?? false;

      if (isNewUser) {
        await firestore
            .collection("users")
            .doc(firbaseUser.uid)
            .set(authenticatedUser.toMap());
      }

      return authenticatedUser;
    } on FirebaseAuthException catch (e) {
      throw AuthException(FirebaseAuthExceptionHandler.getMessage(e));
    } catch (e) {
      throw AuthException(e.toString());
    }
  }

  Future<void> logOut() async {
    try {
      await _auth.signOut();
      await GoogleSignIn().signOut();
    } on FirebaseAuthException catch (e) {
      throw AuthException(FirebaseAuthExceptionHandler.getMessage(e));
    }
  }
}
