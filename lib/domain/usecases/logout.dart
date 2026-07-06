import 'package:dartz/dartz.dart';
import 'package:register_login_practice/core/usecases/usecases.dart';
import 'package:register_login_practice/domain/repository/auth.dart';
import 'package:register_login_practice/service_locator.dart';


class LogoutUseCase implements UseCase<Either, dynamic>{
  @override
  Future<Either> call({param}) {
   return sl<AuthRepository>().logout();
  }


}