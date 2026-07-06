import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:register_login_practice/core/constants/api_urls.dart';
import 'package:register_login_practice/core/network/dio_client.dart';
import 'package:register_login_practice/data/models/login_request_params.dart';
import 'package:register_login_practice/data/models/signup_request_params.dart';
import 'package:register_login_practice/service_locator.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class AuthApiService {
  Future<Either<String, Response>> signup(SignupRequestParams signupReq);

  Future<Either> logout();

  Future<Either> login(LoginRequestParms loginReq);
}

class AuthApiServiceImpl extends AuthApiService {
  @override
  Future<Either<String,Response>> signup(SignupRequestParams signupReq) async {
    try {
      var response = await sl<DioClient>().post(
        ApiUrls.register,
        data: signupReq.toMap(),
      );

      return Right(response);
    } on DioException catch (e) {
      //TODO: Dar formato al error de Laravel
      var exception = "${e.response!.statusCode}  ${e.response!.statusMessage}";

      return Left(exception);
    }
  }

  @override
  Future<Either> logout() async{
    try{
      SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
      var token = sharedPreferences.getString('token');
      var response = sl<DioClient>().get(
        ApiUrls.logout,
        options: Options(headers: {'Authorization': 'Bearer $token'})
      );

      return Right(response);

    }on DioException catch(e){
      final int statusCode = e.response?.statusCode ?? 0;
      final String statusMessage = e.response?.statusMessage ?? 'No connect';
      final String exception = "$statusCode $statusMessage";

      return Left(exception);
    }
  }

  @override
  Future<Either> login(LoginRequestParms loginReq) async{
    try{
      var response = await sl<DioClient>().post(
        ApiUrls.login,
        data: loginReq.toMap(),
      );

      return Right(response);

    }on DioException catch(e){
      final int statusCode = e.response?.statusCode ?? 0;
      final String statusMessage = e.response?.statusMessage ?? 'No connect';
      final String exception = "$statusCode $statusMessage";

      return Left(exception);
    }
  }



}
