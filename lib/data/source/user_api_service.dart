import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:register_login_practice/core/constants/api_urls.dart';
import 'package:register_login_practice/core/network/dio_client.dart';
import 'package:register_login_practice/service_locator.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class UserApiService {
  Future<Either<String, Response>> getProfile();
}

class UserApiServiceImpl extends UserApiService {
  @override
  Future<Either<String, Response>> getProfile() async {
    try {
      SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
      var token = sharedPreferences.getString('token');
      var response = await sl<DioClient>().get(
        ApiUrls.getProfile,
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      return Right(response);
    } on DioException catch (e) {
      //TODO: Dar formato al error de Laravel
      final int statusCode = e.response?.statusCode ?? 0;
      final String statusMessage = e.response?.statusMessage ?? 'No connect';
      final String exception = "$statusCode $statusMessage";

      return Left(exception);
    }
  }
}
