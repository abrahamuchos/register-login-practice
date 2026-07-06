import 'package:dartz/dartz.dart';
import 'package:register_login_practice/core/usecases/usecases.dart';
import 'package:register_login_practice/data/models/signup_request_params.dart';
import 'package:register_login_practice/domain/repository/auth.dart';
import 'package:register_login_practice/service_locator.dart';

class SignupUseCase implements UseCase<Either, SignupRequestParams> {

  @override
  Future<Either> call({SignupRequestParams ? param}) async {
    return sl<AuthRepository>().signup(param!);
  }

}
