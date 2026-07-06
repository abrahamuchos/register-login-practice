import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:register_login_practice/data/models/user_model.dart';
import 'package:register_login_practice/data/source/user_api_service.dart';
import 'package:register_login_practice/domain/entities/user.dart';
import 'package:register_login_practice/domain/repository/user.dart';
import 'package:register_login_practice/service_locator.dart';

class UserRepositoryImpl extends UserRepository {
  @override
  Future<Either<String, UserEntity>> getProfile() async {
    Either result = await sl<UserApiService>().getProfile();

    return result.fold(
      (error) {
        return Left(error);
      },
      (data) {
        Response response = data;
        final userModel = UserModel.fromJson(
          response.data as Map<String, dynamic>,
        );

        return Right(userModel);
      },
    );
  }
}
