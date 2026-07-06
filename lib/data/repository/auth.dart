import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:register_login_practice/data/models/auth_model.dart';
import 'package:register_login_practice/data/models/login_request_params.dart';
import 'package:register_login_practice/data/models/signup_request_params.dart';
import 'package:register_login_practice/data/source/auth_api_service.dart';
import 'package:register_login_practice/data/source/auth_local_service.dart';
import 'package:register_login_practice/domain/entities/auth_user.dart';
import 'package:register_login_practice/domain/repository/auth.dart';
import 'package:register_login_practice/service_locator.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepositoryImpl extends AuthRepository {
  @override
  Future<Either<Fail, AuthUserEntity>> signup(
    SignupRequestParams signupReq,
  ) async {
    Either result = await sl<AuthApiService>().signup(signupReq);

    return result.fold(
      (error) {
        return Left(error);
      },
      (data) async {
        Response response = data;
        final authModel = AuthModel.fromJson(
          response.data as Map<String, dynamic>,
        );
        SharedPreferences sharedPreferences =
            await SharedPreferences.getInstance();

        //Save auth token
        await sharedPreferences.setString('token', authModel.token);

        return Right(authModel);
      },
    );
  }

  @override
  Future<bool> isLoggedIn() async {
    return await sl<AuthLocalService>().isLoggedIn();
  }

  @override
  Future<Either> logout() async {
    Either result = await sl<AuthApiService>().logout();

    return result.fold(
      (error) {
        return Left(error);
      },
      (data) async {
        SharedPreferences sharedPreferences =
            await SharedPreferences.getInstance();
        sharedPreferences.clear();

        return Right(true);
      },
    );
  }

  @override
  Future<Either<Fail, AuthUserEntity>> login(LoginRequestParms loginReq) async {
    Either result = await sl<AuthApiService>().login(loginReq);

    return result.fold(
      (error) {
        return Left(error);
      },
      (data) async {
        Response response = data;
        final authModel = AuthModel.fromJson(
          response.data as Map<String, dynamic>,
        );
        SharedPreferences sharedPreferences =
            await SharedPreferences.getInstance();

        //Save auth token
        await sharedPreferences.setString('token', authModel.token);

        return Right(authModel);
      },
    );
  }
}
