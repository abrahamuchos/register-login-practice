import 'package:dartz/dartz.dart';
import 'package:register_login_practice/data/models/login_request_params.dart';
import 'package:register_login_practice/data/models/signup_request_params.dart';
import 'package:register_login_practice/domain/entities/auth_user.dart';

abstract class AuthRepository{

  Future<Either<Fail, AuthUserEntity>> signup(SignupRequestParams signupReq);
  Future<bool> isLoggedIn();
  Future<Either>logout();
  Future<Either<Fail, AuthUserEntity>> login(LoginRequestParms signupReq);
}