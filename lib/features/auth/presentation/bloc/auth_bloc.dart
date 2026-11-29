import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:haat_e_commerce/core/error/exception.dart';
import 'package:haat_e_commerce/features/auth/domain/entity/user_entity.dart';
import 'package:haat_e_commerce/features/auth/domain/repositories/auth_repositories.dart';
import 'package:haat_e_commerce/features/auth/presentation/bloc/auth_event.dart';
import 'package:haat_e_commerce/features/auth/presentation/bloc/auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepositories repositories;

  AuthBloc({required this.repositories}) : super(AuthInitial()) {
    on<LoginAuthEvent>((event, emit) async {
      emit(AuthProgress());

      try {
        final data = await repositories.signInEmailRequest(
          email: event.email,
          password: event.password,
        );

        final user = data.user;

        if (user == null) {
          emit(ErrorAuthState('User not found'));
          return;
        }

        await user.reload();

        final currentUser = FirebaseAuth.instance.currentUser;

        if (currentUser == null) {
          emit(ErrorAuthState('User session expired.'));
          return;
        }

        if (!currentUser.emailVerified) {
          await FirebaseAuth.instance.signOut();

          emit(ErrorAuthState('Please verify your email before logging in.'));

          return;
        }

        emit(
          UserAuthorized(
            user: UserEntity(
              uid: currentUser.uid,
              email: currentUser.email ?? '',
              name: currentUser.displayName ?? '',
              image: currentUser.photoURL ?? '',
              provider: 'Email',
            ),
          ),
        );
      } on AuthException catch (e) {
        emit(ErrorAuthState(e.message));
      } catch (e) {
        emit(ErrorAuthState('Something went wrong. Please try again.'));
      }
    });

    on<VerifyEmailEvent>((event, emit) async {
      emit(AuthProgress());

      try {
        await repositories.verifyEmailCode(event.oobCode);

        emit(EmailVerified());
      } on AuthException catch (e) {
        emit(ErrorAuthState(e.message));
      } on FirebaseAuthException catch (e) {
        emit(ErrorAuthState(e.message ?? 'Email verification failed.'));
      } catch (e) {
        emit(ErrorAuthState('Something went wrong. Please try again.'));
      }
    });

    on<SignUpAuthEvent>((event, emit) async {
      emit(AuthProgress());

      try {
        await repositories.signUpEmailRequest(
          fullName: event.fullName,
          email: event.email,
          password: event.password,
        );

        emit(SignUpSuccess());
      } on AuthException catch (e) {
        emit(ErrorAuthState(e.message));
      } catch (e) {
        emit(ErrorAuthState("Something went wrong. Please try again."));
      }
    });

    on<GoogleSignInAuthEvent>((event, emit) async {
      emit(GoogleAuthProgress());

      try {
        final user = await repositories.signInWithGoogleRequest();

        emit(UserAuthorized(user: user));
      } on AuthException catch (e) {
        emit(ErrorAuthState(e.message));
      } catch (e) {
        
        emit(ErrorAuthState("Something went wrong. Please try again."));
      }
    });

    on<LogoutEvent>((event, emit) async {
      emit(AuthProgress());

      try {
        await repositories.logOutRequest();

        emit(LogOutSuccess());
      } on AuthException catch (e) {
        emit(ErrorAuthState(e.message));
        
      } catch (e) {
         
        emit(ErrorAuthState("Something went wrong. Please try again."));
      }
    });
  }
}
