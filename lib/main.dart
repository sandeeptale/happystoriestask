import 'package:flutter/material.dart';
import 'theme.dart';
import 'screens/splash_screen.dart';
import 'screens/language_screen.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/home_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/auth/auth_bloc.dart';
import 'data/auth_repository.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final repo = AuthRepository();
  runApp(RepositoryProvider.value(
    value: repo,
    child: BlocProvider(
      create: (_) => AuthBloc(repo),
      child: const ClipCutsApp(),
    ),
  ));
}

class ClipCutsApp extends StatelessWidget {
  const ClipCutsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ClipCuts',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/language': (context) => const LanguageScreen(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignUpScreen(),
        '/home': (context) => const HomeScreen(),
      },
    );
  }
}
