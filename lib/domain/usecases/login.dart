import 'package:dartz/dartz.dart';
import 'package:register_login_practice/data/models/login_request_params.dart';
import 'package:register_login_practice/domain/repository/auth.dart';
import 'package:register_login_practice/service_locator.dart';

import '../../core/usecases/usecases.dart';

class LoginUseCase implements UseCase<Either, LoginRequestParms> {
  @override
  Future<Either> call({LoginRequestParms?  param}) {
    return sl<AuthRepository>().login(param!);
  }


}