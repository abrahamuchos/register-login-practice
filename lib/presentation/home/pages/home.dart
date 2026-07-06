import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:register_login_practice/common/bloc/button/button_cubit.dart';
import 'package:register_login_practice/common/widgets/button/basic_app_button.dart';
import 'package:register_login_practice/domain/usecases/logout.dart';
import 'package:register_login_practice/presentation/auth/pages/signup.dart';
import 'package:register_login_practice/presentation/home/bloc/user_display_cubit.dart';
import 'package:register_login_practice/presentation/splash/splash.dart';
import 'package:register_login_practice/service_locator.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              MultiBlocProvider(
                providers: [
                  BlocProvider(
                    create: (context) => UserDisplayCubit()..display(),
                  ),
                  BlocProvider(create: (context) => ButtonCubit()),
                ],
                child: BlocListener<ButtonCubit, ButtonState>(
                  listener: (context, state) {
                    if (state is ButtonSuccessState) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => SplashPage()),
                      );
                    }
                  },
                  child: Center(
                    child: BlocBuilder<UserDisplayCubit, UserDisplayState>(
                      builder: (context, state) {
                        if (state is UserDisplayLoading) {
                          return CircularProgressIndicator();
                        } else if (state is UserDisplayLoaded) {
                          return _buildUserProfile(context, state);
                        } else if (state is UserDisplayFailure) {
                          return _buildFailure(context, state);
                        } else {
                          return Text('Error');
                        }
                      },
                    ),
                  ),
                ),

              ),
            ],
          ),
        ),
      ),
    );
  }

  Column _buildUserProfile(BuildContext context, UserDisplayLoaded state) {
    return Column(
      children: [
        Text(
          '${state.userEntity.name} ${state.userEntity.lastName}',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
        ),
        SizedBox(height: 16),
        Text(state.userEntity.email, style: TextStyle(fontSize: 25)),
        SizedBox(height: 30),
        _logout(context),
      ],
    );
  }

  BasicAppButton _logout(BuildContext context) {
    return BasicAppButton(
      title: 'Logout',
      type: 'secondary',
      width: 250,
      onPressed: (){
        context.read<ButtonCubit>().execute(usecase: sl<LogoutUseCase>());
      },
    );
  }

  Column _buildFailure(BuildContext context, UserDisplayFailure state) {
    return Column(
      children: [
        Text('Upps Failed'),
        SizedBox(height: 12),
        Text(state.errorMessage),
        SizedBox(height: 35),
        ElevatedButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => SignupPage()),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xff3461FD),
            minimumSize: Size(MediaQuery.of(context).size.width - 60, 60),
          ),
          child: Text(
            'SignUp',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(height: 15),
        ElevatedButton(
          onPressed: () {
            //TODO: Implementar navegación a login
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            side: BorderSide(width: 1, color: const Color(0xff3461FD)),
            minimumSize: Size(MediaQuery.of(context).size.width - 60, 60),
          ),
          child: Text(
            'Login',
            style: TextStyle(
              color: const Color(0xff3461FD),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
