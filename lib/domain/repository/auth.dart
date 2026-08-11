import 'package:dartz/dartz.dart';
import 'package:register_login_practice/data/models/login_request_params.dart';
import 'package:register_login_practice/data/models/signup_request_params.dart';
import 'package:register_login_practice/domain/entities/auth_user.dart';

abstract class AuthRepository{
  // TODO: Aqui hay una mala practica de usar el modelo en el dominio. Esto rompe con clean architecture
  // El debe ser es que aqui se llama a la entidad AuthEntity y que en la implementacion del repo se haga
  // La transformacion entity -> model. Ver uso de DTO.
  Future<Either<Fail, AuthUserEntity>> signup(SignupRequestParams signupReq);
  Future<bool> isLoggedIn();
  Future<Either>logout();
  Future<Either<Fail, AuthUserEntity>> login(LoginRequestParms signupReq);
}
