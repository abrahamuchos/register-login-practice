import 'package:dartz/dartz.dart';
import 'package:register_login_practice/domain/entities/user.dart';

abstract class UserRepository{
  Future<Either<String, UserEntity>> getProfile();
}