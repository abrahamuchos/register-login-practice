import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:register_login_practice/common/bloc/auth/auth_cubit.dart';
import 'package:register_login_practice/presentation/auth/pages/signup.dart';
import 'package:register_login_practice/presentation/home/pages/home.dart';
import 'package:register_login_practice/presentation/splash/splash.dart';
import 'package:register_login_practice/service_locator.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setUpServiceLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit()..appStated(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Register and Login – Flutter Practice',
        home: BlocBuilder<AuthCubit, AuthState>(
          builder: (context, state) {
            if (state is AuthenticatedState) {
              return HomePage();
            } else if (state is UnauthenticatedState) {
              return SplashPage();
            } else {
              return SignupPage();
            }
          },
        ),
      ),
    );
  }
}
