import 'package:dartz/dartz.dart';
import 'package:register_login_practice/core/usecases/usecases.dart';
import 'package:register_login_practice/domain/repository/user.dart';
import 'package:register_login_practice/service_locator.dart';

class GetProfileUseCase implements UseCase<Either, dynamic> {

  @override
  Future<Either> call({dynamic param}) async {
    return sl<UserRepository>().getProfile();
  }

}