import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:haat_e_commerce/app/navigation/cubit/main_navigation_cubit.dart';
import 'package:haat_e_commerce/features/auth/data/datasource/firebase_auth_remote_data_source.dart';
import 'package:haat_e_commerce/features/auth/data/repo/auth_repo_impl.dart';
import 'package:haat_e_commerce/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:haat_e_commerce/firebase_options.dart';
import 'package:haat_e_commerce/my_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);


  final repo = AuthRepoImpl(firebaseAuthService: FirebaseAuthRemoteDataSource());
  
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => MainNavigationCubit()),
        BlocProvider(create: (_)=> AuthBloc(repositories: repo))
        ],
      child: const MyApp(),
    ),
  );
}
