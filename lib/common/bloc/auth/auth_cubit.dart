import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:register_login_practice/domain/usecases/is_logged_in.dart';
import 'package:register_login_practice/service_locator.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AppInitialState());

  void appStated() async{
    var isLoggedIn = await sl<IsLoggedInUseCase>().call();

    if(isLoggedIn){
      emit(AuthenticatedState());
    }else{
      emit(UnauthenticatedState());
    }
  }
}
