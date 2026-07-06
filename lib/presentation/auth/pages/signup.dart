import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:register_login_practice/common/bloc/button/button_cubit.dart';
import 'package:register_login_practice/common/widgets/button/basic_app_button.dart';
import 'package:register_login_practice/data/models/signup_request_params.dart';
import 'package:register_login_practice/domain/usecases/signup.dart';
import 'package:register_login_practice/presentation/auth/pages/login.dart';
import 'package:register_login_practice/presentation/home/pages/home.dart';
import 'package:register_login_practice/service_locator.dart';

class SignupPage extends StatelessWidget {
  SignupPage({super.key});

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _passwordConfirmation = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => ButtonCubit(),
        child: BlocListener<ButtonCubit, ButtonState>(
          listener: (context, state) {
            if (state is ButtonSuccessState) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => HomePage()),
              );
            } else if (state is ButtonFailureState) {
              var snackBar = SnackBar(content: Text(state.errorMessage));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          },
          child: SafeArea(
            minimum: const EdgeInsets.only(top: 100, right: 16, left: 16),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Sign Up',
                    style: TextStyle(
                      fontSize: 35,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueAccent,
                    ),
                  ),
                  const SizedBox(height: 30),
                  Padding(
                    padding: const EdgeInsets.only(right: 8, left: 8),
                    child: Column(
                      children: [
                        _firstNameField(),
                        const SizedBox(height: 16),
                        _lastNameField(),
                        const SizedBox(height: 16),
                        _emailField(),
                        const SizedBox(height: 16),
                        _passwordField(),
                        const SizedBox(height: 16),
                        _passwordConfirmationField(),
                        const SizedBox(height: 50),
                      ],
                    ),
                  ),
                  _buildActions(context),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Column _buildActions(BuildContext context) {
    return Column(
      children: [
        Builder(
          builder: (context) {
            return BasicAppButton(
              title: 'Create Account',
              onPressed: () {
                context.read<ButtonCubit>().execute(
                  usecase: sl<SignupUseCase>(),
                  params: SignupRequestParams(
                    email: _emailController.text,
                    firstName: _firstNameController.text,
                    lastName: _lastNameController.text,
                    password: _passwordController.text,
                    passwordConfirmation: _passwordConfirmation.text,
                  ),
                );
              },
            );
          },
        ),
        const SizedBox(height: 20),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: 'Do you have account?',
                style: TextStyle(
                  color: Color(0xff3B4054),
                  fontWeight: FontWeight.w500,
                ),
              ),
              TextSpan(
                text: ' Login',
                style: const TextStyle(
                  color: Color(0xff3461FD),
                  fontWeight: FontWeight.w500,
                ),
                recognizer:
                    TapGestureRecognizer()
                      ..onTap = () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => LoginPage()),
                        );
                      },
              ),
            ],
          ),
        ),
      ],
    );
  }

  TextField _emailField() {
    return TextField(
      controller: _emailController,
      decoration: InputDecoration(hintText: 'Email'),
    );
  }

  TextField _firstNameField() {
    return TextField(
      controller: _firstNameController,
      decoration: InputDecoration(hintText: 'First name'),
    );
  }

  TextField _lastNameField() {
    return TextField(
      controller: _lastNameController,
      decoration: InputDecoration(hintText: 'Last name'),
    );
  }

  TextField _passwordField() {
    return TextField(
      controller: _passwordController,
      decoration: InputDecoration(hintText: 'Password'),
    );
  }

  TextField _passwordConfirmationField() {
    return TextField(
      controller: _passwordConfirmation,
      decoration: InputDecoration(hintText: 'Confirm Password'),
    );
  }
}
